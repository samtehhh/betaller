// Pro sayfasının güven parçaları: deneme bitmeden haber, mağaza yorumları,
// anne babaya söz, mağaza puanı.
import 'dart:convert';

import 'package:boyuzatma_app/gokyuzu/baslangic/akis.dart';
import 'package:boyuzatma_app/gokyuzu/baslangic/durum.dart';
import 'package:boyuzatma_app/gokyuzu/depo.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/ayar.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/ayar_sifirla.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/paywall.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/paywall_guven.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/paywall_parca.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/paywall_satis.dart';
import 'package:boyuzatma_app/gokyuzu/eylem.dart';
import 'package:boyuzatma_app/gokyuzu/parcalar.dart';
import 'package:boyuzatma_app/gokyuzu/puan.dart';
import 'package:boyuzatma_app/l10n/app_localizations.dart';
import 'package:boyuzatma_app/models/user_profile.dart';
import 'package:boyuzatma_app/providers/app_provider.dart';
import 'package:boyuzatma_app/services/notification_service.dart';
import 'package:boyuzatma_app/services/purchase_service.dart';
import 'package:boyuzatma_app/utils/daily_targets.dart' show planKindLabel;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:purchases_flutter/purchases_flutter.dart'
    show CustomerInfo, EntitlementInfo, EntitlementInfos;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timezone/data/latest_all.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

import 'cekim.dart';

const se = (Size(375, 667), EdgeInsets.only(top: 20));
const dar360 = (Size(360, 740), EdgeInsets.only(top: 24));

/// Sistemin izin sorusuna verilen cevap ve kurulu bildirimler.
bool izin = true;
int soruldu = 0;
final kurulu = <int, Map<Object?, Object?>>{};

UserProfile kisi(int yas) => UserProfile(
  name: 'Deniz',
  gender: 'male',
  birthDate: '${DateTime.now().year - yas}-01-01',
  currentHeight: 171,
  weight: 58,
  fatherHeight: 178,
  motherHeight: 164,
);

Future<Cekim> pro(
  WidgetTester t, {
  (Size, EdgeInsets) cihaz = iphone,
  Locale dil = const Locale('tr'),
  int? yas,
  int deneme = 3,
  Future<void> Function(AppProvider p)? hazirla,
}) async {
  ProEkrani.cikisSoruldu = null;
  Satis.taklitSonuc = PurchaseOutcome.success;
  Satis.taklitDeneme = deneme;
  addTearDown(() => Satis.taklitDeneme = 3);
  bildirimAcik.value = false;
  bildirimRed.value = false;
  return Cekim.kur(
    t,
    ilk: const ProEkrani(),
    pro: false,
    cihaz: cihaz,
    dil: dil,
    hazirla:
        hazirla ?? (yas == null ? null : (p) async => p.setProfile(kisi(yas))),
  );
}

/// Mağazanın süren deneme için söylediği.
CustomerInfo musteri({required bool yenilenir}) {
  final e = EntitlementInfo(
    PurchaseService.entitlementId,
    true,
    yenilenir,
    '2026-12-26T10:00:00Z',
    '2026-12-26T10:00:00Z',
    PurchaseService.monthlyProductId,
    false,
  );
  return CustomerInfo(
    EntitlementInfos({e.identifier: e}, {e.identifier: e}),
    const {},
    const [],
    const [],
    const [],
    '2026-12-26T10:00:00Z',
    'kisi',
    const {},
    '2026-12-26T10:00:00Z',
  );
}

void buyuk(WidgetTester t) {
  t.platformDispatcher.textScaleFactorTestValue = 1.3;
  addTearDown(t.platformDispatcher.clearTextScaleFactorTestValue);
}

/// [f] ekranın [y] noktasına gelsin.
Future<void> getir(Cekim c, Finder f, {double y = 130}) async {
  final k = c.t
      .state<ScrollableState>(
        find
            .descendant(
              of: find.byType(ProEkrani),
              matching: find.byWidgetPredicate(
                (w) => w is Scrollable && w.axisDirection == AxisDirection.down,
              ),
            )
            .first,
      )
      .position;
  k.jumpTo((k.pixels + c.t.getTopLeft(f).dy - y).clamp(0.0, k.maxScrollExtent));
  await c.bekle(kez: 3);
}

Future<void> satinAl(Cekim c) async {
  // İlk saniyedeki dokunuş yok sayılır; gerçek saat ister.
  await c.t.runAsync(
    () => Future<void>.delayed(const Duration(milliseconds: 1300)),
  );
  await c.t.tap(find.byType(AnaDugme));
  await c.bekle(kez: 10);
}

final anahtar = find.byType(Anahtar);

void main() {
  setUpAll(() async {
    await cekimHazirla();
    tz_data.initializeTimeZones();
    tz.setLocalLocation(tz.getLocation('Europe/Istanbul'));
    AndroidFlutterLocalNotificationsPlugin.registerWith();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('dexterous.com/flutter/local_notifications'),
          (c) async {
            switch (c.method) {
              case 'requestNotificationsPermission':
              case 'requestPermissions':
                soruldu++;
                return izin;
              case 'zonedSchedule':
                final a = c.arguments as Map;
                kurulu[a['id'] as int] = a;
              case 'cancel':
                final a = c.arguments;
                kurulu.remove(a is Map ? a['id'] : a);
              case 'cancelAll':
                kurulu.clear();
              case 'pendingNotificationRequests':
                return <Map<Object?, Object?>>[];
            }
            return null;
          },
        );
  });
  setUp(() {
    izin = true;
    soruldu = 0;
    kurulu.clear();
  });

  group('haber günü', () {
    test('iki günlük denemede bir, ötekilerde iki gün önce', () {
      expect(
        denemeHaberGunu(DateTime(2027, 1, 2, 9, 40), 7),
        DateTime(2026, 12, 31, 18),
      );
      expect(
        denemeHaberGunu(DateTime(2027, 1, 2, 9, 40), 4),
        DateTime(2026, 12, 31, 18),
      );
      expect(
        denemeHaberGunu(DateTime(2027, 1, 2, 9, 40), 3),
        DateTime(2026, 12, 31, 18),
      );
      expect(
        denemeHaberGunu(DateTime(2027, 1, 1, 9, 40), 2),
        DateTime(2026, 12, 31, 18),
      );
      expect(denemeHaberGunu(DateTime(2027, 1, 1), 1), isNull);
    });

    testWidgets('ay ekleri', (t) async {
      final tr = lookupAppLocalizations(const Locale('tr'));
      final en = lookupAppLocalizations(const Locale('en'));
      final beklenen = [
        "5 Ocak'ta", "5 Şubat'ta", "5 Mart'ta", "5 Nisan'da", //
        "5 Mayıs'ta", "5 Haziran'da", "5 Temmuz'da", "5 Ağustos'ta",
        "5 Eylül'de", "5 Ekim'de", "5 Kasım'da", "5 Aralık'ta",
      ];
      for (var a = 1; a <= 12; a++) {
        expect(gundeYaz(tr, DateTime(2026, a, 5)), beklenen[a - 1]);
      }
      expect(gundeYaz(en, DateTime(2026, 12, 31)), 'December 31');
    });
  });

  group('anahtar', () {
    testWidgets('açılır kapanır', (t) async {
      final c = await pro(t);
      await getir(c, find.byType(Paketler));
      expect(t.widget<Anahtar>(anahtar).acik, isTrue);
      final son = DateTime.now().add(const Duration(days: 3));
      final g = denemeHaberGunu(son, 3)!;
      final yazan = find.text(
        '${gundeYaz(lookupAppLocalizations(const Locale('tr')), g).split("'").first}, haber veririz',
      );
      expect(yazan, findsOneWidget);
      await c.cek('haber-acik');
      await t.tap(anahtar);
      await t.pump();
      await t.pump(const Duration(milliseconds: 120));
      await c.cek('haber-arada');
      await c.bekle(kez: 3);
      expect(Depo.i.denemeHaberi, isFalse);
      expect(t.widget<HaberSatiri>(find.byType(HaberSatiri)).v, 0);
      await c.cek('haber-kapali');
      // Yazıya dokunmak da açar.
      await c.bas(find.text('Deneme bitmeden bana haber ver'));
      expect(Depo.i.denemeHaberi, isTrue);
      expect(bildirimAcik.value, isTrue);
      expect(soruldu, 1);
      expect(t.widget<HaberSatiri>(find.byType(HaberSatiri)).v, 1);
      // Satın alma yokken haber de yok.
      expect(kurulu[7003], isNull);
      await c.bitir();
    });

    testWidgets('izin reddi kapalı döndürür', (t) async {
      final c = await pro(t);
      await getir(c, find.byType(Paketler));
      await c.bas(anahtar);
      izin = false;
      await t.tap(anahtar);
      await t.pump(const Duration(milliseconds: 100));
      await t.pump(const Duration(milliseconds: 700));
      await c.cek('haber-red');
      expect(Depo.i.denemeHaberi, isFalse);
      expect(find.textContaining('Bildirim izni kapalı'), findsOneWidget);
      await c.bekle(kez: 10);
      expect(t.widget<Anahtar>(anahtar).acik, isFalse);
      await c.bitir();
    });

    testWidgets('yedi günlük denemede de iki gün önce', (t) async {
      final c = await pro(t, deneme: 7);
      await getir(c, find.byType(Paketler));
      final son = DateTime.now().add(const Duration(days: 7));
      final g = DateTime(son.year, son.month, son.day - 2, 18);
      expect(t.widget<HaberSatiri>(find.byType(HaberSatiri)).gun, g);
      await c.cek('haber-7-gun');
      await satinAl(c);
      expect(
        '${kurulu[7003]!['scheduledDateTime']}',
        startsWith(g.toIso8601String().substring(0, 16)),
      );
      await c.bitir();
    });

    testWidgets('denemesiz pakette yok', (t) async {
      final c = await pro(t);
      await getir(c, find.byType(Paketler));
      await c.bas(find.text('Ömür boyu').last);
      expect(anahtar, findsNothing);
      await c.bitir();
    });
  });

  group('başarı', () {
    testWidgets('izin verilir, söz ekranda durur', (t) async {
      final c = await pro(t);
      await satinAl(c);
      final l = lookupAppLocalizations(const Locale('tr'));
      final son = DateTime.now().add(const Duration(days: 3));
      final g = denemeHaberGunu(son, 3)!;
      expect(c.p.isPremium, isTrue);
      expect(soruldu, 1);
      expect(find.text('${gundeYaz(l, g)} haber veririz'), findsOneWidget);
      final b = kurulu[7003]!;
      expect(b['title'], 'Denemen ${gundeYaz(l, son)} bitiyor');
      expect(
        b['body'],
        "Devam edersen ayda ₺279,99. İstemezsen App Store'dan bir dakikada iptal edersin.",
      );
      // Ertesi günün planı da yerinde.
      expect(kurulu[7001], isNotNull);
      await c.cek('basari');
      // İki tarih alt alta.
      expect(
        t.getTopLeft(find.textContaining('haber veririz')).dy,
        greaterThanOrEqualTo(
          t.getBottomLeft(find.textContaining('İlk ödeme')).dy - 1,
        ),
      );

      // Bildirimler kapanıp açılınca haber geri gelir.
      final x = t.element(find.byType(ProEkrani));
      await t.runAsync(() => bildirimleriAc(x, false));
      expect(kurulu, isEmpty);
      await t.runAsync(() => bildirimleriAc(x, true));
      expect(kurulu[7003], isNotNull);
      // Süresi geçmişse gelmez.
      Depo.i.denemeYaz({
        ...Depo.i.deneme,
        'son': DateTime(2026, 1, 9).toIso8601String(),
        'haber': DateTime(2026, 1, 7, 18).toIso8601String(),
      });
      await t.runAsync(() => bildirimleriAc(x, false));
      await t.runAsync(() => bildirimleriAc(x, true));
      expect(kurulu[7003], isNull);
      await c.bitir();
    });

    testWidgets('izin verilmezse söz yok', (t) async {
      izin = false;
      final c = await pro(t);
      await satinAl(c);
      expect(c.p.isPremium, isTrue);
      expect(find.text('Pro açıldı'), findsOneWidget);
      expect(find.textContaining('İlk ödeme'), findsOneWidget);
      expect(find.textContaining('haber veririz'), findsNothing);
      expect(kurulu[7003], isNull);
      expect(find.textContaining('Bildirimlerin kapalı'), findsOneWidget);
      await c.cek('basari-izinsiz');
      // Sonradan açarsa söz tutulur.
      izin = true;
      final x = t.element(find.byType(ProEkrani));
      await t.runAsync(() => bildirimleriAc(x, true));
      expect(kurulu[7003], isNotNull);
      await c.bitir();
    });

    testWidgets('mağazadan iptal edince haber geri gelmez', (t) async {
      final c = await pro(t);
      await satinAl(c);
      expect(kurulu[7003], isNotNull);
      final l = lookupAppLocalizations(const Locale('tr'));
      Future<void> magaza({required bool yenilenir}) async {
        c.p.applyCustomerInfo(musteri(yenilenir: yenilenir));
        await t.runAsync(() => denemeYenilemeIsle(c.p.subscriptionRenews, l));
      }

      await magaza(yenilenir: true);
      expect(kurulu[7003], isNotNull);
      await magaza(yenilenir: false);
      expect(kurulu[7003], isNull);
      final x = t.element(find.byType(ProEkrani));
      await t.runAsync(() => bildirimleriAc(x, true));
      expect(kurulu[7003], isNull);
      // Yenilemeyi geri açtı.
      await magaza(yenilenir: true);
      expect(kurulu[7003], isNotNull);
      await c.bitir();
    });

    testWidgets('kabuk mağazanın yenileme haberini işler', (t) async {
      final c = await Cekim.kur(t);
      await t.runAsync(() async {
        await NotificationService().setEnabled(
          true,
          lookupAppLocalizations(const Locale('tr')),
        );
        final son = DateTime.now().add(const Duration(days: 3));
        Depo.i.denemeYaz({
          'son': son.toIso8601String(),
          'fiyat': '₺279,99',
          'paket': 'monthly',
          'haber': denemeHaberGunu(son, 3)!.toIso8601String(),
        });
      });
      c.p.applyCustomerInfo(musteri(yenilenir: false));
      await c.bekle();
      expect(Depo.i.deneme['iptal'], isTrue);
      c.p.applyCustomerInfo(musteri(yenilenir: true));
      await c.bekle();
      expect(Depo.i.deneme['iptal'], isFalse);
      expect(kurulu[7003], isNotNull);
      await c.bitir();
    });

    testWidgets('bildirimleri kapatmış kişide yalnız deneme haberi kurulur', (
      t,
    ) async {
      final c = await pro(t);
      final x = t.element(find.byType(ProEkrani));
      await t.runAsync(() => bildirimleriAc(x, true));
      await t.runAsync(() => bildirimleriAc(x, false));
      await satinAl(c);
      expect(kurulu.keys, [7003]);
      expect(
        await t.runAsync(() => NotificationService().isEnabled()),
        isFalse,
      );
      expect(bildirimAcik.value, isFalse);
      expect(find.textContaining('haber veririz'), findsOneWidget);
      await c.bitir();
    });

    testWidgets('her şeyi silende yalnız deneme haberi kalır', (t) async {
      final c = await pro(t);
      final x = t.element(find.byType(ProEkrani));
      await satinAl(c);
      expect(kurulu[7003], isNotNull);
      await t.runAsync(() => hesabiSil(x, sorular: false));
      expect(kurulu.keys, [7003]);
      expect(c.p.profile, isNull);
      await c.bitir();
    });

    test('seçili pakete dokunmak seçimi sabitler', () async {
      final once = Satis.taklitDeneme;
      Satis.taklitDeneme = 0;
      final s = Satis()..sec(Paket.aylik);
      await s.yukle();
      expect(s.secili, Paket.aylik);
      s.dispose();
      Satis.taklitDeneme = once;
    });

    testWidgets('izni önceden reddetmiş kişiye söz verilmez', (t) async {
      izin = false;
      final c = await pro(
        t,
        hazirla: (p) => NotificationService().requestPermission(),
      );
      await getir(c, find.byType(Paketler));
      expect(t.widget<Anahtar>(anahtar).acik, isFalse);
      expect(t.widget<HaberSatiri>(find.byType(HaberSatiri)).v, 0);
      soruldu = 0;
      await satinAl(c);
      expect(soruldu, 0);
      expect(kurulu[7003], isNull);
      expect(find.textContaining('haber'), findsNothing);
      await c.bitir();
    });

    testWidgets('anahtar kapalıyken izin sorulmaz', (t) async {
      final c = await pro(t);
      await getir(c, find.byType(Paketler));
      await c.bas(anahtar);
      await satinAl(c);
      expect(c.p.isPremium, isTrue);
      expect(soruldu, 0);
      expect(find.textContaining('haber veririz'), findsNothing);
      expect(kurulu[7003], isNull);
      await c.bitir();
    });

    testWidgets('kısa ekran: iki tarih alt alta, dikiş yok', (t) async {
      final c = await pro(t, cihaz: se);
      await satinAl(c);
      await c.cek('basari-se');
      expect(
        t.getTopLeft(find.textContaining('haber veririz')).dy,
        greaterThan(t.getTopLeft(find.textContaining('İlk ödeme')).dy + 10),
      );
      // Çizgi yalnız iki kat yoğun ekranda (iPhone SE) belirir.
      expect(await c.enAcikDikis(.4, .7, 2), lessThan(2));
      await c.bitir();
    });

    testWidgets('İngilizce, büyük yazı', (t) async {
      final l = lookupAppLocalizations(const Locale('en'));
      final c = await pro(t, dil: const Locale('en'), cihaz: dar360);
      buyuk(t);
      await c.bekle(kez: 2);
      await satinAl(c);
      final son = DateTime.now().add(const Duration(days: 3));
      expect(kurulu[7003]!['title'], 'Your trial ends on ${gundeYaz(l, son)}');
      expect(
        find.text(
          'We\'ll let you know on ${gundeYaz(l, denemeHaberGunu(son, 3)!)}',
        ),
        findsOneWidget,
      );
      await c.cek('basari-en-buyuk');
      await c.bitir();
    });
  });

  testWidgets('iPhone App Store der', (t) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    IOSFlutterLocalNotificationsPlugin.registerWith();
    try {
      final c = await pro(t, yas: 16);
      await getir(c, find.byType(AnneBaba), y: 330);
      expect(find.textContaining('Ödeme App Store'), findsOneWidget);
      await c.cek('aile-ios');
      await satinAl(c);
      expect(kurulu[7003]!['body'], contains("App Store'dan bir dakikada"));
      await c.bitir();
    } finally {
      debugDefaultTargetPlatformOverride = null;
      AndroidFlutterLocalNotificationsPlugin.registerWith();
    }
  });

  group('yorumlar', () {
    testWidgets('yorumlar aynen, sıra yerinde', (t) async {
      final c = await pro(t);
      for (final y in [
        'boy konusunda cok özgüvensizdim bu uygulama sayesinde bambaska biri oldum tesekkür ederim',
        'Verilen plana harfiyen uyduğunuzda değişimi kesinlikle göreceksiniz',
        'Boyuma etki etti diyebilirim geççekten',
        'Uygulama gerçekten çok hoşuma gitti teşekkürşer',
        'Boyunuz konusunda sorun yaşıyorsanız eğer indirin',
      ]) {
        expect(find.text(y), findsOneWidget);
      }
      expect(find.text('Translated from Turkish'), findsNothing);
      final y = t.getTopLeft(find.byType(MagazaYorumlari)).dy;
      expect(y, greaterThan(t.getTopLeft(find.byType(Karsilastirma)).dy));
      expect(y, lessThan(t.getTopLeft(find.text('Paketini seç')).dy));
      await getir(c, find.byType(MagazaYorumlari), y: 200);
      await c.cek('yorum-tr');
      final ikinci = t.getTopLeft(find.text(kYorumlar[1].$1));
      expect(ikinci.dx, lessThan(393 - 24));
      final serit = find.descendant(
        of: find.byType(MagazaYorumlari),
        matching: find.byType(SingleChildScrollView),
      );
      await t.drag(serit, const Offset(-330, 0));
      await c.bekle(kez: 3);
      await c.cek('yorum-tr-2');
      await t.drag(serit, const Offset(-900, 0));
      await c.bekle(kez: 3);
      await c.cek('yorum-tr-3');
      await c.bitir();
    });
  });

  group('anne baba', () {
    testWidgets('17 yaşında var, paketlerden sonra', (t) async {
      final c = await pro(t, yas: 17);
      expect(find.text('Annen ve baban için'), findsOneWidget);
      final y = t.getTopLeft(find.byType(AnneBaba)).dy;
      expect(y, greaterThan(t.getTopLeft(find.byType(DenemeCetveli)).dy));
      expect(
        y,
        lessThan(t.getTopLeft(find.textContaining('Haftalık ve aylık')).dy),
      );
      await getir(c, find.byType(DenemeCetveli));
      await c.cek('aile-17');
      await t.ensureVisible(find.text('Sonucumu onlara göster'));
      await c.bas(find.text('Sonucumu onlara göster'));
      expect(find.text('Bu kart gider.'), findsOneWidget);
      await c.bitir();
    });

    testWidgets('18 yaşında yok', (t) async {
      final c = await pro(t, yas: 18);
      expect(find.byType(AnneBaba), findsNothing);
      await getir(c, find.byType(DenemeCetveli));
      await c.cek('aile-18');
      await c.bitir();
    });
  });

  /// Üç yeni bölümün karesi; taşma varsa test kendisi düşer.
  Future<void> uc(
    WidgetTester t,
    String on, {
    required (Size, EdgeInsets) cihaz,
    Locale dil = const Locale('tr'),
  }) async {
    final c = await pro(t, cihaz: cihaz, dil: dil, yas: 15);
    await getir(c, find.byType(MagazaYorumlari), y: 90);
    await c.cek('$on-1-yorum');
    await getir(c, find.byType(Paketler), y: 110);
    await c.cek('$on-2-haber');
    await getir(c, find.byType(AnneBaba), y: 110);
    await c.cek('$on-3-aile');
    await c.bitir();
  }

  group('kare', () {
    testWidgets('tr iphone', (t) => uc(t, 'pro-tr', cihaz: iphone));
    testWidgets('tr a06', (t) => uc(t, 'pro-a06', cihaz: a06));
    testWidgets(
      'en',
      (t) => uc(t, 'pro-en', cihaz: iphone, dil: const Locale('en')),
    );
    testWidgets('360 büyük yazı', (t) async {
      buyuk(t);
      await uc(t, 'pro-360b', cihaz: dar360);
    });
    testWidgets('360 büyük yazı en', (t) async {
      buyuk(t);
      await uc(t, 'pro-360b-en', cihaz: dar360, dil: const Locale('en'));
    });
    testWidgets(
      'ar',
      (t) => uc(t, 'pro-ar', cihaz: a06, dil: const Locale('ar')),
    );
  });

  group('puan', () {
    Future<void> puan(
      WidgetTester t,
      String ad,
      (Size, EdgeInsets) cihaz, {
      Locale dil = const Locale('tr'),
      bool durgun = false,
    }) async {
      addTearDown(t.platformDispatcher.clearAccessibilityFeaturesTestValue);
      final c = await Cekim.kur(
        t,
        dolu: false,
        pro: false,
        cihaz: cihaz,
        dil: dil,
      );
      final d = t.widget<SoruCetveli>(find.byType(SoruCetveli)).d;
      t.platformDispatcher.accessibilityFeaturesTestValue =
          const FakeAccessibilityFeatures(disableAnimations: true);
      await t.pump();
      while (d.soru.index < Soru.rate.index - 1) {
        d.ileri();
        await t.pump();
      }
      if (!durgun) t.platformDispatcher.clearAccessibilityFeaturesTestValue();
      await t.pump();
      d.ileri();
      for (var i = 0; i < 4; i++) {
        await t.pump(const Duration(milliseconds: 60));
      }
      final sonHal = puanYaz();
      if (durgun) {
        expect(find.text(sonHal), findsNWidgets(2));
      } else {
        // Görünmez yer tutucu tek başına: sayı daha yolda.
        expect(find.text(sonHal), findsOneWidget);
        for (var i = 0; i < 5; i++) {
          await t.pump(const Duration(milliseconds: 60));
        }
        await c.cek('$ad-arada');
      }
      await t.pump(const Duration(milliseconds: 4200));
      await c.bekle(kez: 3);
      expect(find.text(sonHal), findsNWidgets(2));
      await c.cek(ad);
      await c.bitir();
    }

    testWidgets('iphone', (t) => puan(t, 'puan-iphone', iphone));
    testWidgets('375x667', (t) => puan(t, 'puan-se', se));
    testWidgets('durgun', (t) => puan(t, 'puan-durgun', se, durgun: true));
    testWidgets(
      'en',
      (t) => puan(t, 'puan-en', iphone, dil: const Locale('en')),
    );
    testWidgets('ar', (t) => puan(t, 'puan-ar', a06, dil: const Locale('ar')));
    testWidgets('büyük yazı', (t) async {
      buyuk(t);
      await puan(t, 'puan-buyuk', se);
    });

    testWidgets('ayarlarda', (t) async {
      final c = await Cekim.kur(t, ilk: const AyarEkrani());
      await Scrollable.ensureVisible(
        t.element(find.text("App Store'da 4,8")),
        alignment: .5,
      );
      await c.bekle(kez: 2);
      await c.cek('ayar-puan');
      await c.bitir();
    });

    testWidgets('Arapçada Arapça cümle', (t) async {
      final c = await Cekim.kur(
        t,
        ilk: const AyarEkrani(),
        dil: const Locale('ar'),
      );
      final f = find.textContaining('على App Store');
      await Scrollable.ensureVisible(t.element(f), alignment: .5);
      await c.bekle(kez: 2);
      await c.cek('ayar-puan-ar');
      await c.bitir();
    });
  });

  testWidgets('sayfadaki antrenman, alınca açılanla aynı', (t) async {
    // Haftalık takvim ile programın günü çoğu gün ayrıdır.
    for (final gun in [0, 1, 2, 3, 4, 5, 6]) {
      late AppProvider p;
      final c = await pro(
        t,
        hazirla: (a) async {
          p = a;
          final d = await SharedPreferences.getInstance();
          final j = jsonDecode(d.getString('glowup_app_data')!) as Map;
          j['completedProgramDays'] = [for (var i = 0; i < gun; i++) i];
          j['completedRoutineIds'] = <String>[];
          j['isPremium'] = false;
          await d.setString('glowup_app_data', jsonEncode(j));
          await a.loadData();
        },
      );
      expect(p.currentProgramDay, gun);
      final once = BugunAntrenman.proda(p);
      final l = AppLocalizations.of(t.element(find.byType(ProEkrani)))!;
      expect(
        find.text(
          "Pro'da bugün: ${planKindLabel(l, once.gun.kind)}",
          skipOffstage: false,
        ),
        once.hareketler.isEmpty ? findsNothing : findsOneWidget,
      );
      p.setPremium(true);
      final sonra = BugunAntrenman.oku(p);
      expect(sonra.gun.kind, once.gun.kind);
      expect(
        [for (final m in sonra.hareketler) (m.routineId, m.minutes)],
        [for (final m in once.hareketler) (m.routineId, m.minutes)],
      );
      if (gun == 0) await c.cek('pro-bugun');
      await c.bitir();
    }
  });
}
