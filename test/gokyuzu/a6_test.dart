import 'package:boyuzatma_app/data/recipes.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/beslenme.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/beslenme_parca.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/hareket.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/okuma.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/okuma_depo.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/paywall.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/paywall_acik.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/paywall_satis.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/tarif.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/tarif_ayrinti.dart';
import 'package:boyuzatma_app/gokyuzu/parcalar.dart';
import 'package:boyuzatma_app/models/user_profile.dart';
import 'package:boyuzatma_app/services/purchase_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'cekim.dart';

/// Pro sayfasını gerçek bir yolun üstünde açar; kapanınca dönen değer burada.
bool? donen;
bool dondu = false;

class _Ac extends StatelessWidget {
  final Widget sayfa;
  const _Ac(this.sayfa);
  @override
  Widget build(BuildContext context) => Center(
    child: GestureDetector(
      onTap: () async {
        donen = await Navigator.of(
          context,
        ).push<bool>(SahneYolu(yap: (_) => sayfa));
        dondu = true;
      },
      child: const Text('AÇ'),
    ),
  );
}

Future<Cekim> pro(
  WidgetTester t, {
  String? neden,
  Duration gecikme = Duration.zero,
  bool pro = false,
  bool dolu = true,
  (Size, EdgeInsets) cihaz = iphone,
  Locale dil = const Locale('tr'),
  Future<void> Function(dynamic p)? hazirla,
}) async {
  donen = null;
  dondu = false;
  ProEkrani.cikisSoruldu = null;
  Satis.taklitSonuc = PurchaseOutcome.success;
  final c = await Cekim.kur(
    t,
    ilk: _Ac(ProEkrani(neden: neden, kapatGecikme: gecikme)),
    pro: pro,
    dolu: dolu,
    cihaz: cihaz,
    dil: dil,
    hazirla: hazirla == null ? null : (p) => hazirla(p),
  );
  await t.tap(find.text('AÇ'));
  await c.bekle();
  return c;
}

UserProfile kisi({
  String ad = 'User',
  String cins = 'female',
  int yas = 14,
  double boy = 158.2,
}) => UserProfile(
  name: ad,
  gender: cins,
  birthDate: '${DateTime.now().year - yas}-02-10',
  currentHeight: boy,
  weight: 49,
  fatherHeight: 176,
  motherHeight: 163,
);

/// Açık sayfanın dikey kaydırıcısı.
Finder dikey(WidgetTester t) => find
    .byWidgetPredicate(
      (w) => w is Scrollable && w.axisDirection == AxisDirection.down,
    )
    .last;

void main() {
  final acilan = <String>[];
  final giden = <Object?>[];

  setUpAll(() async {
    await cekimHazirla();
    final m = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    m.setMockMethodCallHandler(
      const MethodChannel('dev.fluttercommunity.plus/share'),
      (c) async {
        giden.add(c.arguments);
        return 'ok';
      },
    );
    m.setMockMethodCallHandler(
      const MethodChannel('plugins.flutter.io/url_launcher'),
      (c) async {
        if (c.method == 'launch') acilan.add('${(c.arguments as Map)['url']}');
        return true;
      },
    );
  });
  setUp(() => Okunan.i.sifirla());

  group('pro', () {
    testWidgets('pro sayfası', (t) async {
      final c = await pro(t, neden: 'Duruş kontrolü Pro\'da.');
      await c.cek('pro-1');
      for (var i = 2; i <= 5; i++) {
        await c.kaydir(560, icinde: dikey(t));
        await c.cek('pro-$i');
      }
      // paket seçimi düğmeyi ve cümleyi değiştirir
      await c.bas(find.text('Ömür boyu').last);
      expect(find.textContaining('Bir kez'), findsOneWidget);
      await c.cek('pro-omur');
      await c.bas(find.text('Haftalık').last);
      expect(find.textContaining('Haftada ₺109,99'), findsOneWidget);
      await c.bas(find.text('Aylık').last);
      expect(find.textContaining('3 gün ücretsiz, sonra ayda'), findsOneWidget);
      await c.bitir();
    });

    testWidgets('onay sayfa açıkken gelince başarı ekranı açılır', (t) async {
      final c = await pro(t);
      await t.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 1300)),
      );
      Satis.taklitSonuc = PurchaseOutcome.pending;
      await t.tap(find.byType(AnaDugme));
      await c.bekle(kez: 10);
      expect(find.byType(ProBasari), findsNothing);
      c.p.setPremium(true);
      await c.bekle(kez: 10);
      expect(find.byType(ProBasari), findsOneWidget);
      expect(find.textContaining('İlk ödeme'), findsOneWidget);
      Satis.taklitSonuc = PurchaseOutcome.success;
      await c.bitir();
    });

    testWidgets('geri yükleme: yok ile ulaşılamadı ayrı söylenir', (t) async {
      final c = await pro(t);
      final dugme = find.text('Satın alımı geri yükle');
      await t.ensureVisible(dugme);
      await c.bekle();
      for (final (sonuc, yazi) in [
        (RestoreOutcome.failed, 'Mağazaya ulaşılamadı'),
        (RestoreOutcome.none, 'bulunamadı'),
      ]) {
        Satis.taklitGeri = sonuc;
        await t.tap(dugme);
        await t.pump(const Duration(milliseconds: 700));
        expect(find.textContaining(yazi), findsOneWidget);
        await c.bekle(kez: 8);
      }
      Satis.taklitGeri = null;
      await c.bitir();
    });

    testWidgets('pro al', (t) async {
      final c = await pro(t);
      await t.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 1300)),
      );
      // iptal: sessiz
      Satis.taklitSonuc = PurchaseOutcome.cancelled;
      await t.tap(find.byType(AnaDugme));
      await t.pump(const Duration(milliseconds: 400));
      await c.cek('pro-suruyor');
      await c.bekle();
      expect(c.p.isPremium, isFalse);
      // hata: haber
      Satis.taklitSonuc = PurchaseOutcome.failed;
      await t.tap(find.byType(AnaDugme));
      await t.pump(const Duration(milliseconds: 1200));
      await t.pump(const Duration(milliseconds: 600));
      expect(find.textContaining('tamamlanamadı'), findsOneWidget);
      await c.cek('pro-hata');
      await c.bekle(kez: 8);
      // ebeveyn onayı: hata değil, bekleme
      Satis.taklitSonuc = PurchaseOutcome.pending;
      await t.tap(find.byType(AnaDugme));
      await t.pump(const Duration(milliseconds: 1200));
      await t.pump(const Duration(milliseconds: 600));
      expect(find.textContaining('Onay bekleniyor'), findsOneWidget);
      expect(c.p.isPremium, isFalse);
      await c.cek('pro-onay');
      await c.bekle(kez: 8);
      // başarı
      Satis.taklitSonuc = PurchaseOutcome.success;
      await t.tap(find.byType(AnaDugme));
      await c.bekle(kez: 10);
      expect(c.p.isPremium, isTrue);
      await c.cek('pro-basari');
      expect(dondu, isFalse);
      await c.bas(find.text('Devam et'));
      expect(donen, isTrue);
      await c.bitir();
    });

    testWidgets('pro kapat', (t) async {
      final c = await pro(t, gecikme: const Duration(seconds: 9));
      await c.cek('pro-gecikme');
      await t.pump(const Duration(seconds: 9));
      await c.bekle();
      final x = find.byType(YuvarlakDugme);
      await c.bas(x);
      await c.cek('pro-cikis');
      await c.bas(find.text('Planımı göster'));
      expect(dondu, isFalse);
      await c.bas(x); // ikinci kez sormaz
      expect(dondu, isTrue);
      expect(donen, isFalse);
      await c.bitir();
    });

    testWidgets('pro paylaş', (t) async {
      final c = await pro(t);
      await c.bas(find.text('Annene ya da babana göster'));
      await c.cek('pro-paylas');
      await t.runAsync(() async {
        await t.tap(find.text('Gönder'));
        await Future<void>.delayed(const Duration(seconds: 2));
      });
      await c.bekle();
      expect(giden, isNotEmpty);
      await c.bitir();
    });

    testWidgets('pro yasal', (t) async {
      Satis.iosSay = true;
      final c = await pro(t);
      await c.bas(find.textContaining('Paketler'));
      await c.cek('pro-paketlere');
      await c.kaydir(900, icinde: dikey(t));
      await c.bas(find.text('Gizlilik Politikası'));
      await c.bas(find.text('Kullanım Şartları'));
      await c.bas(find.text('Satın alımı geri yükle'));
      expect(find.textContaining('Mağazaya ulaşılamadı'), findsOneWidget);
      await c.cek('pro-yasal');
      Satis.iosSay = null;
      expect(acilan.where((a) => a.contains('privacy')), isNotEmpty);
      expect(acilan.where((a) => a.contains('stdeula')), isNotEmpty);
      await c.bitir();
    });

    testWidgets('pro açık', (t) async {
      final c = await pro(t, pro: true);
      await c.cek('pro-acik');
      await c.kaydir(500, icinde: dikey(t));
      await c.cek('pro-acik-2');
      await c.bas(find.textContaining('satış sayfasını'));
      expect(c.p.isPremium, isFalse);
      await c.bitir();
    });

    testWidgets('pro inç a06', (t) async {
      final c = await pro(
        t,
        cihaz: a06,
        dil: const Locale('en'),
        hazirla: (p) async => p.setUseImperial(true),
      );
      await c.cek('pro-en-1');
      for (var i = 2; i <= 4; i++) {
        await c.kaydir(620, icinde: dikey(t));
        await c.cek('pro-en-$i');
      }
      await c.bitir();
    });

    testWidgets('pro yeni kız 360', (t) async {
      final c = await pro(
        t,
        dolu: false,
        cihaz: (
          const Size(360, 740),
          const EdgeInsets.only(top: 24, bottom: 0),
        ),
        hazirla: (p) async => p.setProfile(kisi()),
      );
      await c.cek('pro-yeni-1');
      await c.kaydir(700, icinde: dikey(t));
      await c.cek('pro-yeni-2');
      await c.kaydir(600, icinde: dikey(t));
      await c.cek('pro-yeni-3');
      await c.bitir();
    });

    testWidgets('pro 23 yaş', (t) async {
      final c = await pro(
        t,
        dolu: false,
        hazirla: (p) async =>
            p.setProfile(kisi(ad: 'Deniz', cins: 'male', yas: 23, boy: 176)),
      );
      await c.cek('pro-23');
      await c.bitir();
    });
  });

  group('beslenme', () {
    testWidgets('beslenme öğünler', (t) async {
      final c = await Cekim.kur(t, ilk: const BeslenmeEkrani());
      await c.cek('bes-1');
      final once = c.p.todayNutritionChecks.length;
      final tik = find.byType(Tik);
      expect(tik, findsWidgets);
      await c.kaydir(420, icinde: dikey(t));
      await c.bas(tik.at(2));
      expect(c.p.todayNutritionChecks.length, isNot(once));
      await c.cek('bes-2');
      await c.kaydir(700, icinde: dikey(t));
      await c.cek('bes-3');
      await c.kaydir(-1500, icinde: dikey(t));
      // yarın
      final yarin = DateTime.now().add(const Duration(days: 1));
      await c.bas(find.text('${yarin.day}').first);
      expect(find.byType(Tik), findsNothing);
      await c.cek('bes-yarin');
      await c.bitir();
    });

    testWidgets('beslenme ihtiyaç', (t) async {
      final c = await Cekim.kur(t, ilk: const BeslenmeEkrani(bolum: 1));
      await c.cek('oge-1');
      await c.kaydir(560, icinde: dikey(t));
      await c.cek('oge-2');
      await c.kaydir(-900, icinde: dikey(t));
      await t.ensureVisible(find.text('Demir'));
      await c.bas(find.text('Demir'));
      await c.cek('oge-3');
      await c.kaydir(700, icinde: dikey(t));
      expect(find.text('Yaşa göre'), findsOneWidget);
      await c.cek('oge-4');
      await c.bitir();
    });

    testWidgets('beslenme besinler', (t) async {
      final c = await Cekim.kur(t, ilk: const BeslenmeEkrani(bolum: 2));
      await c.cek('besin-1');
      await c.bas(find.text('Porsiyon'));
      expect(find.text('Kabak Çekirdeği'), findsOneWidget);
      await c.bas(find.text('Kalsiyum').first);
      await c.cek('besin-2');
      await t.enterText(find.byType(EditableText), 'YUMURTA');
      await c.bekle();
      expect(find.text('Bütün Yumurta'), findsOneWidget);
      await c.bas(find.text('Bütün Yumurta'));
      await c.cek('besin-yaprak');
      await t.tapAt(const Offset(200, 60));
      await c.bekle();
      await t.enterText(find.byType(EditableText), 'pizza');
      await c.bekle();
      expect(find.text('Tabloda yok'), findsOneWidget);
      await c.cek('besin-bos');
      await c.bas(find.text('Hepsini göster'));
      expect(find.text('Tabloda yok'), findsNothing);
      await c.bitir();
    });

    testWidgets('beslenme takviye', (t) async {
      final c = await Cekim.kur(t, ilk: const BeslenmeEkrani(bolum: 3));
      await c.cek('tak-1');
      await c.kaydir(600, icinde: dikey(t));
      await c.cek('tak-2');
      await c.bitir();
    });

    testWidgets('beslenme ücretsiz a06', (t) async {
      final c = await Cekim.kur(
        t,
        ilk: const BeslenmeEkrani(),
        pro: false,
        cihaz: a06,
      );
      await c.cek('bes-u1');
      await c.kaydir(500, icinde: dikey(t));
      await c.cek('bes-u2');
      await c.kaydir(-900, icinde: dikey(t));
      await c.bas(find.text('İhtiyaç'));
      await t.ensureVisible(find.text('Çinko'));
      await c.bas(find.text('Çinko'));
      await c.cek('oge-u');
      await c.bas(find.text('Takviye'));
      await c.kaydir(400, icinde: dikey(t));
      await c.cek('tak-u');
      await c.bas(find.text('Diğer dördünü aç'));
      expect(find.byType(ProEkrani), findsOneWidget);
      await c.bitir();
    });

    testWidgets('beslenme inç 360', (t) async {
      final c = await Cekim.kur(
        t,
        ilk: const BeslenmeEkrani(),
        dil: const Locale('en'),
        dolu: false,
        cihaz: (const Size(360, 740), const EdgeInsets.only(top: 24)),
        hazirla: (p) async {
          p.setProfile(kisi());
          p.setUseImperial(true);
        },
      );
      await c.cek('bes-en');
      await c.bas(find.text('Needs'));
      await c.cek('oge-en');
      await c.bas(find.text('Foods'));
      await c.cek('besin-en');
      await c.bas(find.text('Extras'));
      await c.cek('tak-en');
      await c.bitir();
    });
  });

  group('tarif', () {
    testWidgets('tarif liste ve ayrıntı', (t) async {
      final c = await Cekim.kur(t, ilk: const TarifEkrani());
      await c.cek('tar-1');
      await c.kaydir(620, icinde: dikey(t));
      await c.cek('tar-2');
      await c.kaydir(-900, icinde: dikey(t));
      await c.bas(find.byType(YuvarlakDugme).last);
      await c.cek('tar-bilgi');
      await c.bas(find.text('Tamam'));
      await c.bas(find.text('Atıştırmalık'));
      expect(find.text('8 tarif'), findsOneWidget);
      await c.bas(find.text('Besin ögesi'));
      await c.cek('tar-oge');
      await c.bas(find.text('Omega-3'));
      expect(find.text('1 tarif'), findsOneWidget);
      await c.cek('tar-suz');
      await c.bas(find.text('Öğle'));
      await c.bas(find.textContaining('ve altı'));
      await c.bas(find.text('Omega-3').first);
      await c.bas(find.text('Çinko'));
      expect(find.text('Böyle bir tarif yok'), findsOneWidget);
      await c.cek('tar-bos');
      await c.bas(find.text('Süzgeçleri kaldır'));
      expect(find.text('32 tarif'), findsOneWidget);
      await c.bas(find.text('Kahvaltı'));
      await c.kaydir(300, icinde: dikey(t));
      await c.bas(find.text('Menemen'));
      await c.cek('tar-d1');
      await c.kaydir(420, icinde: dikey(t));
      await c.bas(find.text('3 yumurta'));
      await c.bas(find.text('2 domates'));
      expect(find.text('3 tane kaldı.'), findsOneWidget);
      await c.bas(find.text('1. adım bitti'));
      await c.kaydir(500, icinde: dikey(t));
      await c.cek('tar-d2');
      await c.bas(find.text('Son adım da bitti'));
      await c.kaydir(500, icinde: dikey(t));
      expect(find.textContaining('afiyet olsun'), findsOneWidget);
      await c.cek('tar-d3');
      await c.bitir();
    });

    testWidgets('tarif ücretsiz en a06', (t) async {
      final c = await Cekim.kur(
        t,
        ilk: const TarifEkrani(),
        pro: false,
        cihaz: a06,
        dil: const Locale('en'),
      );
      await c.cek('tar-en');
      await c.bas(find.text('See the recipe'));
      expect(find.byType(ProEkrani), findsOneWidget);
      await c.bitir();
    });
  });

  group('okuma', () {
    testWidgets('okuma liste ve yazı', (t) async {
      Okunan.i.sifirla({'article_hgh': 1, 'article_growth_plates': .4});
      final c = await Cekim.kur(t, ilk: const OkumaEkrani());
      await c.cek('oku-1');
      await c.kaydir(560, icinde: dikey(t));
      await c.cek('oku-2');
      expect(find.text('Okudun'), findsOneWidget);
      await c.kaydir(2000, icinde: dikey(t));
      expect(find.textContaining('1 tanesini'), findsOneWidget);
      await c.kaydir(-3000, icinde: dikey(t));
      await t.dragUntilVisible(
        find.text('Mitler'),
        find.byType(YanaSira),
        const Offset(-120, 0),
      );
      await c.bas(find.text('Mitler'));
      await c.cek('oku-mit');
      await c.kaydir(300, icinde: dikey(t));
      await c.bas(find.textContaining('Mitler ve'));
      await c.cek('yazi-1');
      await c.kaydir(420, icinde: dikey(t));
      await c.cek('yazi-2');
      await c.kaydir(700, icinde: dikey(t));
      await c.cek('yazi-3');
      await c.kaydir(4000, icinde: dikey(t));
      expect(Okunan.i.bitti('article_myths'), isTrue);
      await c.cek('yazi-4');
      await c.kaydir(-150, icinde: dikey(t));
      await c.bas(find.text('Kaynaklar'));
      await c.cek('yazi-5');
      await c.bas(find.textContaining('Silventoinen'));
      expect(acilan.where((a) => a.contains('scholar.google')), isNotEmpty);
      await c.bas(find.text('Protein Alımı'));
      expect(find.byType(BeslenmeEkrani), findsOneWidget);
      await c.bas(find.byType(YuvarlakDugme).last);
      await c.bas(find.text('Sabah Esneme'));
      expect(find.byType(HareketEkrani), findsOneWidget);
      await t.binding.handlePopRoute();
      await c.bekle();
      expect(find.byType(HareketEkrani), findsNothing);
      await c.kaydir(3000, icinde: dikey(t));
      await c.bas(find.textContaining('Sonraki yazı'));
      expect(find.textContaining('Pencerenizi'), findsWidgets);
      await c.cek('yazi-sonraki');
      // içindekiler ikinci bölüme götürür
      await c.kaydir(200, icinde: dikey(t));
      await c.bas(find.text('Ergenlik Zamanlaması Çok Önemli').first);
      await c.bekle();
      await c.cek('yazi-git');
      await c.bitir();
    });

    testWidgets('okuma yarım', (t) async {
      Okunan.i.sifirla({'article_hgh': .5});
      final c = await Cekim.kur(t, ilk: const OkumaEkrani());
      await c.bas(find.text('Kaldığın yerden oku'));
      await c.cek('yazi-yarim');
      await c.kaydir(300, icinde: dikey(t));
      await c.cek('yazi-liste');
      await c.bitir();
    });

    testWidgets('okuma ücretsiz en a06', (t) async {
      final c = await Cekim.kur(
        t,
        ilk: const OkumaEkrani(),
        pro: false,
        cihaz: a06,
        dil: const Locale('en'),
      );
      await c.cek('oku-en');
      await c.bas(find.textContaining('Read, '));
      expect(find.byType(ProEkrani), findsOneWidget);
      await c.bitir();
    });
  });

  testWidgets('büyük yazı 360', (t) async {
    t.platformDispatcher.textScaleFactorTestValue = 1.3;
    addTearDown(t.platformDispatcher.clearTextScaleFactorTestValue);
    const dar360 = (Size(360, 740), EdgeInsets.only(top: 24));
    for (final (ad, w, pro) in <(String, Widget, bool)>[
      ('b0', const BeslenmeEkrani(), true),
      ('b1', const BeslenmeEkrani(bolum: 1), true),
      ('b2', const BeslenmeEkrani(bolum: 2), true),
      ('b3', const BeslenmeEkrani(bolum: 3), true),
      ('t', const TarifEkrani(), true),
      ('td', TarifAyrinti(tarif: kRecipes[4]), true),
      ('o', const OkumaEkrani(), false),
      ('p', const ProEkrani(), false),
      ('pa', const ProEkrani(), true),
    ]) {
      final c = await Cekim.kur(t, ilk: w, pro: pro, cihaz: dar360);
      await c.cek('buyuk-$ad');
      for (var i = 0; i < 4; i++) {
        await c.kaydir(500, icinde: dikey(t));
        if (i == 1) await c.cek('buyuk-$ad-2');
      }
      expect(t.takeException(), isNull, reason: ad);
      await c.bitir();
    }
  });
}
