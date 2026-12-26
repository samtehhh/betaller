// İlk günün deneyi: saat hesabı, kart, Ölç'ün akşam ve sabah hâli, bildirim.
import 'dart:math' as math;

import 'package:boyuzatma_app/gokyuzu/depo.dart';
import 'package:boyuzatma_app/gokyuzu/dil/ceviri.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/antrenman.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/bugun.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/bugun_alt.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/ilk_gun.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/olc.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/paywall.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/tur.dart';
import 'package:boyuzatma_app/gokyuzu/eylem.dart';
import 'package:boyuzatma_app/gokyuzu/ilk_gun_veri.dart';
import 'package:boyuzatma_app/gokyuzu/kabuk.dart';
import 'package:boyuzatma_app/gokyuzu/tema.dart';
import 'package:boyuzatma_app/gokyuzu/yollar.dart';
import 'package:boyuzatma_app/models/height_record.dart';
import 'package:boyuzatma_app/models/user_profile.dart';
import 'package:boyuzatma_app/providers/app_provider.dart';
import 'package:boyuzatma_app/services/analytics.dart';
import 'package:boyuzatma_app/services/notification_service.dart';
import 'package:boyuzatma_app/utils/units.dart';
import 'package:boyuzatma_app/utils/daily_targets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'cekim.dart';

const _en = Locale('en');
const _dar = (Size(360, 740), EdgeInsets.only(top: 24));

/// 23:00 yatan, 07:00 kalkan kişi.
const _y = 23 * 60, _k = 7 * 60;
DateTime _t(int gun, int saat, [int dk = 0]) =>
    DateTime(2027, 1, gun, saat, dk);

IlkGun? _oku(Map<String, dynamic> k, DateTime n, {int y = _y, int u = _k}) =>
    IlkGun.oku(k, simdi: n, yatis: y, kalkis: u);

/// Testin gerçek günü; [gun] kadar sonrası, verilen saatte.
DateTime _bugun(int saat, [int dk = 0, int gun = 0]) {
  final n = DateTime.now();
  return DateTime(n.year, n.month, n.day + gun, saat, dk);
}

/// 22:00 yatan 16 yaşında (kalkış 06:30) ya da [yas] yaşında yeni hesap.
Future<void> _yeniHesap(
  AppProvider p, {
  int yas = 16,
  double boy = 169.4,
  String yatis = '22:00',
}) async {
  final n = DateTime.now();
  p.setProfile(
    UserProfile(
      name: 'Deniz',
      gender: 'male',
      birthDate: gunAnahtari(DateTime(n.year - yas, n.month - 2, 9)),
      currentHeight: boy,
      weight: 58,
      fatherHeight: 178,
      motherHeight: 164,
      createdAt: n,
      bedtime: yatis,
      workoutTime: '17:00',
      mealTimes: const ['08:00', '13:00', '19:00'],
      dailyProtein: 60,
      dailyCalories: 2200,
    ),
  );
  if (p.heightRecords.isEmpty) {
    p.addHeightRecord(HeightRecord(date: gunAnahtari(n), height: boy));
  }
  p.completeJourneyStep(0);
  p.markV3TourSeen();
  p.completeTour();
  p.clearAchievementNotices();
}

/// Bugünün ilk hareketini tikler.
void _ilkHareket(AppProvider p) =>
    bagliTik(p, BugunAntrenman.oku(p).hareketler.first.routineId);

Map<String, dynamic> _aksamli(double cm, DateTime an, {DateTime? bas}) =>
    IlkGun.aksamYaz(IlkGun.basla(bas ?? an), cm, an);

/// Ölç'ün kayıt canlandırması.
Future<void> _sahne(Cekim c) async {
  for (var i = 0; i < 24; i++) {
    await c.t.pump(const Duration(milliseconds: 100));
  }
  await c.bekle(kez: 2);
}

Future<void> _boyYaz(Cekim c, String s, {String tamam = 'Tamam'}) async {
  await c.bas(find.text(tamam == 'Tamam' ? 'Elle yaz' : 'Type it'));
  await c.t.enterText(find.byType(EditableText).first, s);
  await c.bas(find.text(tamam));
}

/// Sekmelerin üstüne inen rozet levhasını kapatır.
Future<void> _levhaKapa(Cekim c) async {
  await c.t.pump(const Duration(seconds: 1));
  await c.bekle(kez: 2);
  for (var i = 0; i < 6; i++) {
    final n = c.t.state<NavigatorState>(find.byType(Navigator).first);
    if (!n.canPop()) return;
    n.pop();
    await c.bekle(kez: 3);
  }
}

/// Telefon kilitlenip açılır.
void _don(WidgetTester t) {
  t.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
  t.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
}

Future<void> _karta(Cekim c) async {
  await c.t.scrollUntilVisible(
    find.byType(IlkGunKarti),
    240,
    scrollable: find.byType(Scrollable).first,
  );
  await c.bekle(kez: 2);
  await Scrollable.ensureVisible(
    c.t.element(find.byType(IlkGunKarti)),
    alignment: .4,
  );
  await c.bekle(kez: 2);
}

/// Yazının bindiği zeminle en düşük karşıtlığı. Açık yazının altındaki
/// zemin, küçük karelerin koyu yarısıdır; harfler zemini örtmez.
Future<double> _karsitlik(Cekim c, Rect r, Color yazi) async {
  final (px, en) = await c.pikseller();
  var enAz = 99.0;
  for (var x = r.left; x < r.right - 6; x += 12) {
    for (var y = r.top; y < r.bottom - 6; y += 12) {
      final l = <double>[];
      for (var i = x.floor(); i < math.min(x + 12, r.right); i++) {
        for (var j = y.floor(); j < math.min(y + 12, r.bottom); j++) {
          final o = (j * en + i) * 4;
          l.add(
            Color.fromARGB(
              255,
              px.getUint8(o),
              px.getUint8(o + 1),
              px.getUint8(o + 2),
            ).computeLuminance(),
          );
        }
      }
      l.sort();
      final zemin = l[(l.length * .15).floor()];
      enAz = math.min(enAz, (yazi.computeLuminance() + .05) / (zemin + .05));
    }
  }
  return enAz;
}

void main() {
  setUpAll(cekimHazirla);

  test('ekran kaydı tuvale yazılan boyu da gizler', () {
    final k = Analytics.config().sessionReplayConfig;
    expect(k.maskAllTexts, isTrue);
    expect(k.maskAllImages, isTrue);
    expect(k.maskCustomPaint, isTrue);
  });

  final olaylar = <String>[];
  setUp(() {
    olaylar.clear();
    Analytics.onTrack = (ad, a) => olaylar.add('$ad ${a ?? {}}');
    bildirimAcik.value = false;
  });
  tearDown(() {
    Kabuk.saat = DateTime.now;
    Analytics.onTrack = null;
    NotificationService.tappedPayload.value = null;
    sekme.value = 0;
  });

  group('saat', () {
    test('sabah kurulum: ölçüm bu akşam, sonra yarın sabah', () {
      final d = _oku(IlkGun.basla(_t(4, 9)), _t(4, 9))!;
      expect(d.adim, DeneyAdimi.aksam);
      expect(d.simdi, isFalse);
      expect(d.aksamAn, _t(4, 22, 30));
      expect(d.sabahAn, _t(5, 7));
      expect(d.kacan, isNull);
      expect(d.bildirimler(_t(4, 9)), (_t(4, 22, 30), null));
      expect(_oku(IlkGun.basla(_t(4, 9)), _t(4, 20))!.simdi, isTrue);
    });

    test('yatışa 10 dk kala, yatıştan sonra, gece yarısından sonra', () {
      for (final n in [_t(4, 22, 50), _t(4, 23, 40), _t(5, 0, 40)]) {
        final d = _oku(IlkGun.basla(n), n)!;
        expect(d.adim, DeneyAdimi.aksam, reason: '$n');
        expect(d.simdi, isTrue, reason: '$n');
        expect(d.sabahAn, _t(5, 7), reason: '$n');
        // Saati geçen akşam için bildirim kurulmaz.
        expect(d.bildirimler(n), (null, null), reason: '$n');
      }
      // Sabaha karşı kuran kişi o günün gecesini bekler.
      final d = _oku(IlkGun.basla(_t(5, 5)), _t(5, 5))!;
      expect(d.simdi, isFalse);
      expect(d.sabahAn, _t(6, 7));
    });

    test('gece yarısını geçen yatış saati', () {
      IlkGun? o(Map<String, dynamic> k, DateTime n) =>
          _oku(k, n, y: 30, u: 8 * 60 + 30);
      var d = o(IlkGun.basla(_t(4, 14)), _t(4, 14))!;
      expect(d.aksamAn, _t(5, 0));
      expect(d.sabahAn, _t(5, 8, 30));
      d = o(IlkGun.basla(_t(4, 23, 50)), _t(4, 23, 50))!;
      expect(d.simdi, isTrue);
      expect(d.sabahAn, _t(5, 8, 30));
      d = o(IlkGun.basla(_t(5, 0, 20)), _t(5, 0, 20))!;
      expect(d.simdi, isTrue);
      expect(d.sabahAn, _t(5, 8, 30));
      final k = _aksamli(170, _t(5, 0, 20));
      expect(o(k, _t(5, 1))!.simdi, isFalse);
      expect(o(k, _t(5, 8, 30))!.simdi, isTrue);
      expect(o(k, _t(5, 8, 30))!.adim, DeneyAdimi.sabah);
    });

    test('akşam atlanırsa ertesi akşama kayar, üç gecede biter', () {
      final k = IlkGun.basla(_t(4, 9));
      final iki = _oku(k, _t(5, 9))!;
      expect(iki.aksamAn, _t(5, 22, 30));
      expect(iki.kacan, DeneyKacan.aksam);
      expect(_oku(k, _t(6, 22)), isNotNull);
      expect(_oku(k, _t(7, 3)), isNotNull);
      expect(_oku(k, _t(7, 4)), isNull);
      expect(_oku(k, _t(30, 12)), isNull);
    });

    test('sabah: erken kalkan ölçer, öğleden sonra akşama kurulur', () {
      final k = _aksamli(169.2, _t(4, 22, 30), bas: _t(4, 9));
      var d = _oku(k, _t(4, 23))!;
      expect(d.adim, DeneyAdimi.sabah);
      expect(d.simdi, isFalse);
      expect(d.bildirimler(_t(4, 23)), (null, _t(5, 7)));
      expect(_oku(k, _t(5, 5))!.simdi, isTrue);
      expect(_oku(k, _t(5, 11, 59))!.adim, DeneyAdimi.sabah);
      d = _oku(k, _t(5, 13))!;
      expect(d.adim, DeneyAdimi.aksam);
      expect(d.kacan, DeneyKacan.sabah);
      expect(d.aksam, isNull);
      expect(d.aksamAn, _t(5, 22, 30));
      expect(_oku(k, _t(6, 13))!.kacan, DeneyKacan.aksam);
      expect(_oku(k, _t(7, 13)), isNull);
      // Üçüncü gecede ölçen, sabahını da görür.
      final son = _aksamli(169.2, _t(6, 22), bas: _t(4, 9));
      expect(_oku(son, _t(7, 8))!.adim, DeneyAdimi.sabah);
      expect(_oku(son, _t(7, 13)), isNull);
      // Kapanışa yakın ölçen hemen "sabah" olmaz.
      final gec = _aksamli(169.2, _t(5, 3, 50));
      expect(_oku(gec, _t(5, 4, 10))!.simdi, isFalse);
      expect(_oku(gec, _t(5, 7))!.simdi, isTrue);
    });

    test('sonuç o gün durur, gece yarısı kalkar', () {
      final k = IlkGun.sabahYaz(
        _aksamli(169.2, _t(4, 22, 30)),
        170.1,
        _t(5, 7, 5),
      );
      final d = _oku(k, _t(5, 23, 59))!;
      expect(d.sonuc, isTrue);
      expect(d.adim, isNull);
      expect(d.bildirimler(_t(5, 8)), (null, null));
      expect(_oku(k, _t(6, 0, 1)), isNull);
    });

    test('yaz saati ve saat dilimi: duvar saati esas alınır', () {
      // Kayıtta dilim yazmaz; başka dilime geçen kişi yine 07:00'de ölçer.
      final k = _aksamli(169.2, _t(4, 22, 30));
      expect(k['aksamAn'], isNot(contains('Z')));
      expect(_oku(k, _t(4, 20))!.adim, DeneyAdimi.sabah);
      expect(_oku(k, _t(4, 20))!.simdi, isFalse);
      // Saatin ileri ya da geri alındığı geceler.
      for (final g in [DateTime(2027, 3, 27), DateTime(2027, 10, 30)]) {
        final n = DateTime(g.year, g.month, g.day, 21);
        final d = _oku(IlkGun.basla(n), n)!;
        expect((d.aksamAn.hour, d.aksamAn.minute), (22, 30));
        expect((d.sabahAn.day, d.sabahAn.hour), (g.day + 1, 7));
      }
    });

    test('boş ya da bozuk kayıt', () {
      expect(_oku({}, _t(4, 9)), isNull);
      expect(_oku({'gun': 'x'}, _t(4, 9)), isNull);
    });

    test('inç: üç sayı birbirini tutar', () {
      const inc = UnitPrefs(HeightUnit.ftIn, WeightUnit.lb, VolumeUnit.flOz);
      expect(boyInce(inc, 169.2), "5'6.6\"");
      expect(boyInce(inc, 170.2), "5'7.0\"");
      expect(ondaYaz(inc, geceOnda(inc, 169.2, 170.2)), '+0.4 in');
      expect(geceOnda(UnitPrefs.metric, 169.2, 170.1), 9);
      for (var a = 150.0; a < 190; a += .1) {
        final s = a + .7;
        expect(geceOnda(inc, a, s), boyOnda(inc, s) - boyOnda(inc, a));
      }
    });
  });

  group('kart', () {
    testWidgets('üç hâl', (t) async {
      for (final (ad, cihaz) in [('iphone', iphone), ('a06', a06)]) {
        Kabuk.saat = () => _bugun(16, 20);
        final c = await Cekim.kur(
          t,
          dolu: false,
          cihaz: cihaz,
          hazirla: _yeniHesap,
        );
        expect(olaylar, contains('first_day {step: start}'));
        expect(find.text('Başlangıç'), findsNothing);
        expect(find.byType(SiradakiOlcum), findsNothing);
        await _karta(c);
        await c.cek('kart-hareket-$ad');
        expect(find.text('Şimdi yap'), findsOneWidget);
        expect(find.text('Şimdi ölç'), findsNothing);
        expect(
          find.textContaining('Bu akşam 21:30').evaluate().length +
              find.textContaining('Bu gece 21:30').evaluate().length,
          1,
        );

        // Hareket bitti, akşam bekleniyor.
        await t.runAsync(() async => _ilkHareket(c.p));
        await _levhaKapa(c);
        await _karta(c);
        await c.bekle(kez: 3);
        expect(olaylar, contains('first_day {step: move}'));
        await c.cek('kart-akşamı-bekler-$ad');
        expect(find.text('Bana hatırlat'), findsOneWidget);
        bildirimAcik.value = true;
        await c.bekle(kez: 2);
        expect(find.text('Bana hatırlat'), findsNothing);
        expect(find.textContaining('haber veririz'), findsOneWidget);
        await c.cek('kart-akşamı-bekler-açık-$ad');

        // Akşam saati geldi.
        Kabuk.saat = () => _bugun(21, 35);
        await t.pump(const Duration(minutes: 1));
        await c.bekle(kez: 2);
        expect(find.text('Şimdi ölç'), findsOneWidget);
        await c.cek('kart-akşam-$ad');

        // Ölçtü, sabahı bekliyor; sonra sabah.
        await t.runAsync(
          () async => Depo.i.ilkGunYaz(
            IlkGun.aksamYaz(Depo.i.ilkGun, 169.2, _bugun(21, 40)),
          ),
        );
        await c.bekle(kez: 2);
        await c.cek('kart-sabahı-bekler-$ad');
        Kabuk.saat = () => _bugun(6, 40, 1);
        await t.pump(const Duration(minutes: 1));
        await c.bekle(kez: 2);
        expect(find.text('Şimdi ölç'), findsOneWidget);
        await c.cek('kart-sabah-$ad');
        for (final (n, cm) in [
          ('artı', 170.1),
          ('sıfır', 169.2),
          ('eksi', 168.9),
        ]) {
          await t.runAsync(
            () async => Depo.i.ilkGunYaz(
              IlkGun.sabahYaz(Depo.i.ilkGun, cm, _bugun(6, 45, 1)),
            ),
          );
          await c.bekle(kez: 2);
          await c.cek('kart-sonuç-$n-$ad');
        }
        expect(find.byType(SiradakiOlcum), findsOneWidget);
        // Ertesi gün kart kalkar.
        Kabuk.saat = () => _bugun(0, 1, 2);
        await t.pump(const Duration(minutes: 1));
        await c.bekle(kez: 2);
        expect(
          find.byType(IlkGunKarti).evaluate().isEmpty ||
              t.getSize(find.byType(IlkGunKarti)).height == 0,
          isTrue,
        );
        bildirimAcik.value = false;
        await c.bitir();
        olaylar.clear();
      }
    });

    testWidgets('360, büyük yazı, İngilizce, inç', (t) async {
      t.platformDispatcher.textScaleFactorTestValue = 1.3;
      addTearDown(t.platformDispatcher.clearTextScaleFactorTestValue);
      for (final dil in [_en, const Locale('tr')]) {
        final d = dil.languageCode;
        Kabuk.saat = () => _bugun(16, 20);
        final c = await Cekim.kur(
          t,
          dolu: false,
          cihaz: _dar,
          dil: dil,
          hazirla: (p) async {
            await _yeniHesap(p, yas: 23);
            p.setUseImperial(d == 'en');
          },
        );
        await _karta(c);
        await c.cek('dar-hareket-$d');
        _ilkHareket(c.p);
        await _levhaKapa(c);
        await _karta(c);
        await c.bekle(kez: 3);
        await c.cek('dar-bekler-$d');
        Depo.i.ilkGunYaz(IlkGun.aksamYaz(Depo.i.ilkGun, 169.2, _bugun(21, 40)));
        Kabuk.saat = () => _bugun(6, 40, 1);
        await t.pump(const Duration(minutes: 1));
        await c.bekle(kez: 2);
        await c.cek('dar-sabah-$d');
        Depo.i.ilkGunYaz(
          IlkGun.sabahYaz(Depo.i.ilkGun, 170.2, _bugun(6, 45, 1)),
        );
        await c.bekle(kez: 2);
        if (d == 'en') expect(find.text('+0.4 in'), findsOneWidget);
        await c.cek('dar-sonuç-$d');
        Depo.i.ilkGunYaz(
          IlkGun.sabahYaz(Depo.i.ilkGun, 168.2, _bugun(6, 45, 1)),
        );
        await c.bekle(kez: 2);
        await c.cek('dar-sonuç-eksi-$d');
        await c.bitir();
      }
    });

    testWidgets('gök şeridindeki yazılar okunur', (t) async {
      addTearDown(t.platformDispatcher.clearTextScaleFactorTestValue);
      for (final (cihaz, dil, olcek) in [
        (iphone, const Locale('tr'), 1.0),
        (_dar, _en, 1.3),
      ]) {
        t.platformDispatcher.textScaleFactorTestValue = olcek;
        Kabuk.saat = () => _bugun(16, 20);
        final c = await Cekim.kur(
          t,
          dolu: false,
          cihaz: cihaz,
          dil: dil,
          hazirla: _yeniHesap,
        );
        final tr = dil.languageCode == 'tr';
        final cetvel = find.descendant(
          of: find.byType(IlkGunKarti),
          matching: find.byWidgetPredicate(
            (w) =>
                w is CustomPaint && '${w.painter.runtimeType}' == '_GunCetveli',
          ),
        );
        Future<void> bak(String ad, Finder f, Color renk) async {
          final k = await _karsitlik(c, t.getRect(f), renk);
          expect(k, greaterThan(4.5), reason: '$ad, $dil');
        }

        await _karta(c);
        await bak(
          'başlık',
          find.text(tr ? 'İlk 24 saatin' : 'Your first 24 hours'),
          Renk.kemik,
        );
        await bak(
          'açıklama',
          find.textContaining(tr ? 'Yatmadan ve kalkınca' : 'Measure at bed'),
          Renk.kemik,
        );
        await bak('cetvel', cetvel, Renk.kemik);
        Depo.i.ilkGunYaz(
          IlkGun.sabahYaz(
            _aksamli(169.2, _bugun(21, 45)),
            170.1,
            _bugun(6, 45, 1),
          ),
        );
        Kabuk.saat = () => _bugun(6, 50, 1);
        await c.bekle(kez: 3);
        await _karta(c);
        await bak(
          'sonuç',
          find.textContaining(tr ? 'uykunda geri geldi' : 'came back in'),
          Renk.kemik,
        );
        await bak('sonuç cetveli', cetvel, Renk.kemik);
        await c.cek('okunur-${dil.languageCode}');
        await c.bitir();
      }
    });

    testWidgets('su hedefi ilk hareket sayılmaz', (t) async {
      Kabuk.saat = () => _bugun(12);
      final c = await Cekim.kur(t, dolu: false, hazirla: _yeniHesap);
      final k = t.element(find.byType(BugunSayfa));
      for (var i = 0; i < 30 && !c.p.journeyComplete; i++) {
        suEkle(k, .5);
      }
      await _levhaKapa(c);
      await _karta(c);
      expect(c.p.journeyComplete, isTrue);
      expect(Depo.i.ilkGun['hareket'], isNull);
      expect(olaylar, isNot(contains('first_day {step: move}')));
      expect(find.text('Şimdi yap'), findsOneWidget);
      _ilkHareket(c.p);
      await _levhaKapa(c);
      await _karta(c);
      expect(olaylar, contains('first_day {step: move}'));
      expect(find.text('Şimdi yap'), findsNothing);
      await c.bitir();
    });

    testWidgets('deney biterse yarım kalan başlangıç geri gelir', (t) async {
      Kabuk.saat = () => _bugun(12);
      final c = await Cekim.kur(
        t,
        dolu: false,
        hazirla: (p) async {
          await _yeniHesap(p);
          Depo.i.ilkGunYaz(IlkGun.basla(_bugun(9, 0, -5)));
        },
      );
      expect(c.p.journeyProgress, 2);
      await _karta(c);
      expect(find.text('Başlangıç'), findsOneWidget);
      expect(find.text('İlk işini tikle'), findsOneWidget);
      await c.cek('başlangıç-geri');
      _ilkHareket(c.p);
      await _levhaKapa(c);
      expect(find.text('Başlangıç', skipOffstage: false), findsNothing);
      await c.bitir();
    });

    testWidgets('durak adı kelime ortasından bölünmez', (t) async {
      t.platformDispatcher.textScaleFactorTestValue = 1.3;
      addTearDown(t.platformDispatcher.clearTextScaleFactorTestValue);
      Kabuk.saat = () => _bugun(12);
      final c = await Cekim.kur(
        t,
        dolu: false,
        cihaz: _dar,
        dil: _en,
        hazirla: (p) => _yeniHesap(p, yatis: '20:00'),
      );
      await _karta(c);
      for (final ad in ['Measure yourself', 'Measure again']) {
        // İki kelime en çok iki satır; harf bölünürse üçe çıkar.
        final p = t.renderObject<RenderParagraph>(
          find.descendant(of: find.text(ad), matching: find.byType(RichText)),
        );
        expect(p.size.width, greaterThanOrEqualTo(p.getMinIntrinsicWidth(99)));
        expect(p.size.height, lessThan(16.5 * 1.3 * 1.22 * 2.2));
      }
      await c.cek('dar-erken-en');
      await c.bitir();
    });

    testWidgets('Arapçada sayı ve cümle düz okunur', (t) async {
      String ar(String en) => veriCevir('ar', en);
      Kabuk.saat = () => _bugun(21, 50);
      final c = await Cekim.kur(
        t,
        dolu: false,
        cihaz: a06,
        dil: const Locale('ar'),
        hazirla: (p) async {
          await _yeniHesap(p);
          Depo.i.ilkGunYaz(_aksamli(169.2, _bugun(21, 45)));
        },
      );
      await _karta(c);
      await c.cek('ar-bekler');
      Kabuk.saat = () => _bugun(6, 35, 1);
      olcAc(t.element(find.byType(BugunSayfa)));
      await c.bekle();
      for (var i = 0; i < 9; i++) {
        await t.tap(
          find.bySemanticsLabel(RegExp(RegExp.escape(ar('0.1 more')))),
        );
        await t.pump(const Duration(milliseconds: 60));
      }
      await c.bekle(kez: 2);
      await t.tap(find.textContaining(ar('Save my morning height')));
      await _sahne(c);
      await c.cek('ar-ölç');
      Navigator.of(t.element(find.byType(OlcEkrani))).pop();
      await _levhaKapa(c);
      await _karta(c);
      await c.cek('ar-sonuç');
      final sayi = find.text('+0.9 cm');
      expect(t.widget<Text>(sayi).textDirection, TextDirection.ltr);
      // Alttaki cümle gibi sağa yaslı.
      expect(t.getRect(sayi).right, closeTo(384 - 20 - 18, 3));
      await c.bitir();
    });

    testWidgets('bütün Bugün içinde', (t) async {
      Kabuk.saat = () => _bugun(16, 20);
      final c = await Cekim.kur(
        t,
        dolu: false,
        cihaz: const (Size(393, 2500), EdgeInsets.only(top: 59, bottom: 34)),
        hazirla: _yeniHesap,
      );
      await c.cek('bütün-bugün');
      expect(
        t.getTopLeft(find.byType(IlkGunKarti)).dy,
        lessThan(t.getTopLeft(find.byType(GeceSahnesi)).dy),
      );
      await c.bitir();
    });

    testWidgets('eski kullanıcıda çıkmaz, eksik başlangıç kartı durur', (
      t,
    ) async {
      final c = await Cekim.kur(t);
      expect(Depo.i.ilkGun, isEmpty);
      expect(find.byType(IlkGunKarti, skipOffstage: false), findsNothing);
      await c.bitir();
    });

    testWidgets('tur bitince başlar, tur açıkken bildirim Ölç açmaz', (
      t,
    ) async {
      Kabuk.saat = () => _bugun(20);
      // Turu görmemiş yeni hesap.
      final d = await Cekim.kur(
        t,
        dolu: false,
        hazirla: (p) async {
          final n = DateTime.now();
          p.setProfile(
            UserProfile(
              name: 'Deniz',
              gender: 'female',
              birthDate: '${n.year - 14}-01-09',
              currentHeight: 158,
              weight: 48,
              fatherHeight: 178,
              motherHeight: 164,
              createdAt: n,
              bedtime: '22:00',
            ),
          );
          p.completeJourneyStep(0);
        },
      );
      await d.bekle();
      expect(find.byType(TurKatmani), findsOneWidget);
      expect(Depo.i.ilkGun, isEmpty);
      NotificationService.tappedPayload.value = 'measure';
      await d.bekle(kez: 2);
      expect(find.byType(OlcEkrani), findsNothing);
      await t.binding.handlePopRoute();
      await d.bekle(kez: 3);
      expect(d.p.journeyProgress, 2);
      expect(Depo.i.ilkGun['gun'], isNotNull);
      expect(olaylar.where((o) => o == 'first_day {step: start}').length, 1);
      await d.bitir();
    });

    testWidgets('ilk hareket yolculuğu kapatır, ücretsiz hakkı harcamaz', (
      t,
    ) async {
      Kabuk.saat = () => _bugun(12);
      final c = await Cekim.kur(
        t,
        dolu: false,
        pro: false,
        hazirla: _yeniHesap,
      );
      await t.pump(const Duration(seconds: 3));
      while (find.byType(ProEkrani).evaluate().isNotEmpty) {
        Navigator.of(t.element(find.byType(ProEkrani))).pop();
        await c.bekle();
      }
      expect(Depo.i.haftalikAntrenmanDurur, isTrue);
      await _karta(c);
      await c.bas(find.text('Şimdi yap'));
      final m = t
          .state<AntrenmanEkraniState>(find.byType(AntrenmanEkrani))
          .motor;
      expect(m.hareketler.length, 1);
      for (var i = 0; i < 40 && m.yapilanSet < m.setSayisi; i++) {
        m
          ..hemenBasla()
          ..isiBitir();
      }
      await c.bekle();
      expect(c.p.journeyComplete, isTrue);
      expect(Depo.i.haftalikAntrenmanDurur, isTrue);
      await c.cek('hareket-bitti');
      expect(find.textContaining('ücretsiz antrenmanı buydu'), findsNothing);
      expect(find.textContaining('hareketin hepsi'), findsNothing);
      expect(find.textContaining('1 hareket, '), findsOneWidget);
      await c.bas(find.text('Tamam'));
      await _levhaKapa(c);
      expect(olaylar, contains('first_day {step: move}'));
      expect(find.byType(IlkGunKarti), findsOneWidget);
      await c.bitir();
    });

    testWidgets('kapanıp açılınca kaldığı yerden sürer', (t) async {
      Kabuk.saat = () => _bugun(21, 45);
      final c = await Cekim.kur(t, dolu: false, hazirla: _yeniHesap);
      Depo.i.ilkGunYaz(IlkGun.aksamYaz(Depo.i.ilkGun, 169.2, _bugun(21, 45)));
      await c.bekle(kez: 2);
      await t.runAsync(() async {
        final s = await SharedPreferences.getInstance();
        final kayit = s.getString('gokyuzu_depo')!;
        await Depo.i.sifirla();
        await s.setString('gokyuzu_depo', kayit);
        await Depo.i.yukle();
      });
      Kabuk.saat = () => _bugun(6, 40, 1);
      expect(ilkGunOku(c.p)!.adim, DeneyAdimi.sabah);
      expect(ilkGunOku(c.p)!.aksam, 169.2);
      await c.bitir();
    });

    test('veri silinince süren denemenin haberi korunur', () async {
      SharedPreferences.setMockInitialValues({});
      Depo.i
        ..denemeHaberiYaz(false)
        ..denemeYaz({'son': '2026-12-30T10:00:00.000', 'paket': 'monthly'})
        ..ilkGunYaz({'gun': '2026-12-27'});
      await Depo.i.sifirla(denemeKalsin: true);
      expect(Depo.i.ilkGun, isEmpty);
      expect(Depo.i.deneme['paket'], 'monthly');
      expect(Depo.i.denemeHaberi, isFalse);
      await Depo.i.sifirla();
      expect(Depo.i.deneme, isEmpty);
      expect(Depo.i.denemeHaberi, isTrue);
    });

    testWidgets('haftalık ölçüm günü deneyin önüne geçmez', (t) async {
      Kabuk.saat = () => _bugun(12);
      Future<void> eskiOlcum(AppProvider p) async {
        await _yeniHesap(p);
        for (final r in [...p.heightRecords]) {
          p.deleteHeightRecord(r.date);
        }
        p.addHeightRecord(
          HeightRecord(date: gunAnahtari(_bugun(9, 0, -12)), height: 169.4),
        );
        p.clearAchievementNotices();
      }

      final c = await Cekim.kur(t, dolu: false, hazirla: eskiOlcum);
      await c.bekle();
      expect(c.p.measureGateDue, isTrue);
      expect(find.byType(OlcEkrani), findsNothing);
      expect(find.byType(SiradakiOlcum), findsNothing);
      await c.bitir();
      // Deney bitince haftalık ölçüm yeniden açılır.
      final d = await Cekim.kur(
        t,
        dolu: false,
        hazirla: (p) async {
          await eskiOlcum(p);
          Depo.i.ilkGunYaz(IlkGun.basla(_bugun(9, 0, -8)));
        },
      );
      await d.bekle();
      expect(find.byType(OlcEkrani), findsOneWidget);
      await d.bitir();
    });
  });

  group('ölç', () {
    testWidgets('akşam yalnız deneye, sabah ikisine de yazar', (t) async {
      for (final (ad, cihaz) in [('iphone', iphone), ('a06', a06)]) {
        Kabuk.saat = () => _bugun(21, 35);
        final c = await Cekim.kur(
          t,
          dolu: false,
          cihaz: cihaz,
          hazirla: _yeniHesap,
        );
        final kayit = [for (final r in c.p.heightRecords) (r.date, r.height)];
        NotificationService.tappedPayload.value = 'measure';
        await c.bekle();
        expect(find.byType(OlcEkrani), findsOneWidget);
        expect(find.text('Akşam boyun'), findsOneWidget);
        expect(find.textContaining('yerine kaydet'), findsNothing);
        await c.cek('ölç-akşam-$ad');

        // 3 cm sorusu son kayda bakar.
        await _boyYaz(c, '175');
        await t.tap(find.text('Akşam boyumu kaydet'));
        await c.bekle(kez: 3);
        expect(find.textContaining('günü 169,4 cm ölçmüştün'), findsOneWidget);
        await c.bas(find.text('Tekrar bakayım'));
        await _boyYaz(c, '169,2');
        await t.tap(find.text('Akşam boyumu kaydet'));
        await _sahne(c);
        await c.cek('ölç-akşam-sonuç-$ad');
        expect([for (final r in c.p.heightRecords) (r.date, r.height)], kayit);
        expect(c.p.latestHeight, 169.4);
        expect(Depo.i.ilkGun['aksam'], 169.2);
        expect(find.text('Sabah hatırlat'), findsOneWidget);
        await c.bas(find.text('Bitti'));
        expect(find.byType(OlcEkrani), findsNothing);

        // Sabah: hangi düğmeden açılırsa açılsın deneyin sabahıdır.
        Kabuk.saat = () => _bugun(6, 35, 1);
        olcAc(t.element(find.byType(BugunSayfa)));
        await c.bekle();
        expect(find.text('Sabah boyun'), findsOneWidget);
        await c.cek('ölç-sabah-$ad');
        await _boyYaz(c, '173,5');
        await t.tap(find.text('Sabah boyumu kaydet'));
        await c.bekle(kez: 3);
        expect(
          find.textContaining('Dün gece 169,2 cm ölçmüştün'),
          findsOneWidget,
        );
        await c.cek('ölç-sabah-soru-$ad');
        await c.bas(find.text('Tekrar bakayım'));
        await _boyYaz(c, '170,1');
        await t.tap(find.text('Sabah boyumu kaydet'));
        await _sahne(c);
        expect(find.text('+0,9 cm'), findsWidgets);
        await c.cek('ölç-sabah-artı-$ad');
        final son = c.p.heightRecords.last;
        expect((son.date, son.height), (gunAnahtari(_bugun(6, 0, 1)), 170.1));
        expect(Depo.i.olcumSaati(son.date), 6 * 60 + 35);
        await c.bas(find.text('Bitti'));
        await _levhaKapa(c);
        await _karta(c);
        expect(find.text('+0,9 cm'), findsOneWidget);
        await c.cek('bugün-sonuç-$ad');
        expect(olaylar.where((o) => o.startsWith('first_day')).toList(), [
          'first_day {step: start}',
          'first_day {step: evening}',
          'first_day {step: morning}',
        ]);
        await c.bitir();
        olaylar.clear();
      }
    });

    testWidgets('fark çıkmazsa söz ve ne yapacağı', (t) async {
      for (final (ad, s) in [('sıfır', '169,2'), ('eksi', '168,9')]) {
        Kabuk.saat = () => _bugun(6, 35, 1);
        final c = await Cekim.kur(
          t,
          dolu: false,
          hazirla: (p) async {
            await _yeniHesap(p, yas: 24);
            Depo.i.ilkGunYaz(_aksamli(169.2, _bugun(21, 45)));
          },
        );
        olcAc(t.element(find.byType(BugunSayfa)));
        await c.bekle();
        await _boyYaz(c, s);
        await t.tap(find.text('Sabah boyumu kaydet'));
        await _sahne(c);
        expect(find.textContaining('ilk 10 dakika'), findsOneWidget);
        expect(find.textContaining('Sıradaki ölçümün'), findsOneWidget);
        await c.cek('ölç-sabah-$ad');
        await c.bitir();
      }
    });

    testWidgets('360, büyük yazı, İngilizce, inç', (t) async {
      t.platformDispatcher.textScaleFactorTestValue = 1.3;
      addTearDown(t.platformDispatcher.clearTextScaleFactorTestValue);
      for (final (ad, cm) in [('artı', 170.2), ('eksi', 168.9)]) {
        Kabuk.saat = () => _bugun(21, 35);
        final c = await Cekim.kur(
          t,
          dolu: false,
          cihaz: _dar,
          dil: _en,
          hazirla: (p) async {
            await _yeniHesap(p, yas: 24);
            p.setUseImperial(true);
          },
        );
        final k = t.element(find.byType(BugunSayfa));
        olcAc(k);
        await c.bekle();
        await c.cek('dar-ölç-akşam');
        await t.tap(find.text('Save my bedtime height'));
        await _sahne(c);
        await c.cek('dar-ölç-akşam-sonuç');
        await c.bas(find.text('Done'));
        Depo.i.ilkGunYaz(_aksamli(169.2, _bugun(21, 45)));
        Kabuk.saat = () => _bugun(6, 35, 1);
        olcAc(k);
        await c.bekle();
        await c.cek('dar-ölç-sabah');
        final fark = geceOnda(c.p.units, 169.2, cm);
        for (var i = 0; i < fark.abs(); i++) {
          await c.t.tap(
            find.bySemanticsLabel(fark > 0 ? '0.1 more' : '0.1 less'),
          );
          await t.pump(const Duration(milliseconds: 60));
        }
        await c.bekle(kez: 2);
        await t.tap(find.text('Save my morning height'));
        await _sahne(c);
        await c.cek('dar-ölç-sabah-$ad');
        if (fark > 0) expect(find.text('+0.4 in'), findsWidgets);
        await c.bitir();
      }
    });

    testWidgets('geç basılan bildirim Bugün\'ü açar, teklif gelmez', (t) async {
      Kabuk.saat = () => _bugun(14, 0, 1);
      final c = await Cekim.kur(
        t,
        dolu: false,
        pro: false,
        hazirla: (p) async {
          await _yeniHesap(p);
          Depo.i.ilkGunYaz(_aksamli(169.2, _bugun(21, 45)));
          NotificationService.tappedPayload.value = 'measure';
        },
      );
      await t.pump(const Duration(seconds: 3));
      await c.bekle(kez: 2);
      expect(find.byType(OlcEkrani), findsNothing);
      expect(find.byType(ProEkrani), findsNothing);
      await _karta(c);
      expect(find.textContaining('Bu sabahı kaçırdın'), findsOneWidget);
      await c.cek('kart-sabah-kaçtı');
      await c.bitir();
    });

    testWidgets('sonradan düşen ölçüm bildiriminde de teklif gelmez', (
      t,
    ) async {
      Kabuk.saat = () => _bugun(14, 0, 1);
      final c = await Cekim.kur(
        t,
        dolu: false,
        pro: false,
        ilk: const SizedBox(),
        hazirla: (p) async {
          await _yeniHesap(p);
          Depo.i.ilkGunYaz(_aksamli(169.2, _bugun(21, 45)));
        },
      );
      // Bildirim servisi soğuk açılışta ilk kareden sonra kurulur.
      Navigator.of(t.element(find.byType(SizedBox).last)).pushAndRemoveUntil(
        PageRouteBuilder<void>(
          pageBuilder: (_, _, _) => const Kabuk(),
          transitionDuration: Duration.zero,
        ),
        (_) => false,
      );
      await t.pump();
      await t.pump(const Duration(milliseconds: 300));
      NotificationService.tappedPayload.value = 'measure';
      await t.pump(const Duration(seconds: 2));
      await c.bekle(kez: 3);
      expect(find.byType(ProEkrani), findsNothing);
      expect(find.byType(OlcEkrani), findsNothing);
      await c.bitir();
    });

    testWidgets('akşamdan açık kalan sonuç sabah bildirimine yer verir', (
      t,
    ) async {
      Kabuk.saat = () => _bugun(21, 32);
      final c = await Cekim.kur(
        t,
        dolu: false,
        hazirla: (p) async {
          await _yeniHesap(p);
          Depo.i.ilkGunYaz(IlkGun.basla(_bugun(12)));
          NotificationService.tappedPayload.value = 'measure';
        },
      );
      await t.pump(const Duration(seconds: 3));
      await c.bekle(kez: 2);
      await c.bas(find.text('Akşam boyumu kaydet'));
      await _sahne(c);
      Kabuk.saat = () => _bugun(6, 35, 1);
      _don(t);
      for (var i = 0; i < 2; i++) {
        // İkinci basış açık ölçümü baştan başlatmaz.
        NotificationService.tappedPayload.value = 'measure';
        await c.bekle();
        expect(find.byType(OlcEkrani), findsOneWidget);
        expect(find.text('Sabah boyumu kaydet'), findsOneWidget);
        if (i == 0) await _boyYaz(c, '170,1');
      }
      await t.tap(find.text('Sabah boyumu kaydet'));
      await _sahne(c);
      expect(find.text('+0,9 cm'), findsNothing); // akşam 169,4 yazıldı
      expect(find.text('+0,7 cm'), findsOneWidget);
      await c.bitir();
    });

    testWidgets('kaydedilmeden sabaha kalan ekran akşama yazmaz', (t) async {
      Kabuk.saat = () => _bugun(21, 32);
      final c = await Cekim.kur(
        t,
        dolu: false,
        hazirla: (p) async {
          await _yeniHesap(p);
          Depo.i.ilkGunYaz(IlkGun.basla(_bugun(12)));
          NotificationService.tappedPayload.value = 'measure';
        },
      );
      await t.pump(const Duration(seconds: 3));
      await c.bekle(kez: 2);
      expect(find.text('Akşam boyumu kaydet'), findsOneWidget);
      Kabuk.saat = () => _bugun(6, 35, 1);
      _don(t);
      await c.bekle(kez: 2);
      expect(find.text('Akşam boyumu kaydet'), findsNothing);
      await _boyYaz(c, '170');
      await t.tap(find.text('Kaydet'));
      await _sahne(c);
      expect(Depo.i.ilkGun['aksam'], isNull);
      expect(c.p.heightRecords.last.date, gunAnahtari(_bugun(6, 0, 1)));
      expect(c.p.heightRecords.last.height, 170);
      await c.bitir();
    });

    testWidgets('gece başka düğmeden açılan Ölç akşamı düzeltir', (t) async {
      Kabuk.saat = () => _bugun(21, 50);
      final c = await Cekim.kur(
        t,
        dolu: false,
        hazirla: (p) async {
          await _yeniHesap(p);
          Depo.i.ilkGunYaz(_aksamli(168.6, _bugun(21, 45)));
        },
      );
      olcAc(t.element(find.byType(BugunSayfa)));
      await c.bekle();
      expect(find.textContaining('yerine kaydet'), findsNothing);
      await _boyYaz(c, '168,8');
      await t.tap(find.text('Akşam boyumu kaydet'));
      await _sahne(c);
      expect(c.p.heightRecords.last.height, 169.4);
      expect(Depo.i.ilkGun['aksam'], 168.8);
      expect(Depo.i.ilkGun['aksamAn'], _bugun(21, 45).toIso8601String());
      expect(olaylar, isNot(contains('first_day {step: evening}')));
      expect(ilkGunOku(c.p)!.adim, DeneyAdimi.sabah);
      await c.bitir();
    });

    testWidgets('fotoğrafın dibinde açık çizgi kalmaz', (t) async {
      t.platformDispatcher.textScaleFactorTestValue = 1.3;
      addTearDown(t.platformDispatcher.clearTextScaleFactorTestValue);
      Kabuk.saat = () => _bugun(6, 35, 1);
      final c = await Cekim.kur(
        t,
        dolu: false,
        cihaz: _dar,
        hazirla: (p) async {
          await _yeniHesap(p);
          Depo.i.ilkGunYaz(_aksamli(169.2, _bugun(21, 45)));
        },
      );
      olcAc(t.element(find.byType(BugunSayfa)));
      await c.bekle();
      await _boyYaz(c, '170,1');
      await t.tap(find.text('Sabah boyumu kaydet'));
      await _sahne(c);
      await c.cek('dar-ölç-dikiş');
      expect(await c.enAcikDikis(.45, .85), lessThan(2));
      await c.bitir();
    });

    testWidgets('bildirimden açılan Ölç\'ün üstüne teklif binmez', (t) async {
      Kabuk.saat = () => _bugun(21, 32);
      final c = await Cekim.kur(
        t,
        dolu: false,
        pro: false,
        hazirla: (p) async {
          await _yeniHesap(p);
          Depo.i.ilkGunYaz(IlkGun.basla(_bugun(12)));
          NotificationService.tappedPayload.value = 'measure';
        },
      );
      await t.pump(const Duration(seconds: 3));
      await c.bekle(kez: 2);
      expect(find.byType(OlcEkrani), findsOneWidget);
      expect(find.byType(ProEkrani), findsNothing);
      await c.bitir();
    });
  });

  testWidgets('bildirimler: akşam kurulur, ölçülünce sabaha döner', (t) async {
    final kurulan = <int, Map>{};
    AndroidFlutterLocalNotificationsPlugin.registerWith();
    final m = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    const kanal = MethodChannel('dexterous.com/flutter/local_notifications');
    m.setMockMethodCallHandler(kanal, (c) async {
      final a = c.arguments;
      if (c.method == 'zonedSchedule') kurulan[(a as Map)['id'] as int] = a;
      if (c.method == 'cancel') kurulan.remove((a as Map)['id']);
      return switch (c.method) {
        'pendingNotificationRequests' => <Object?>[],
        'initialize' ||
        'requestNotificationsPermission' ||
        'areNotificationsEnabled' => true,
        _ => null,
      };
    });
    addTearDown(() => m.setMockMethodCallHandler(kanal, (_) async => null));
    // Servis yalnız gerçekten ileride olan saati kurar: yarının akşamı.
    Kabuk.saat = () => _bugun(12, 0, 1);
    final c = await Cekim.kur(
      t,
      dolu: false,
      hazirla: (p) async {
        await NotificationService().init();
        await _yeniHesap(p);
      },
    );
    await _karta(c);
    expect(kurulan.keys, isNot(contains(7004)));
    await t.runAsync(() => ilkGunHatirlat(t.element(find.byType(IlkGunKarti))));
    await c.bekle();
    expect(bildirimAcik.value, isTrue);
    expect(olaylar, contains('first_day {step: remind}'));
    expect(kurulan[7004]!['title'], 'Yatmadan boyunu ölç');
    expect('${kurulan[7004]!['scheduledDateTime']}', contains('T21:30'));
    expect(kurulan[7004]!['payload'], 'measure');
    expect(kurulan.keys, isNot(contains(7005)));

    Kabuk.saat = () => _bugun(21, 40, 1);
    Depo.i.ilkGunYaz(IlkGun.aksamYaz(Depo.i.ilkGun, 169.2, _bugun(21, 40, 1)));
    await c.bekle();
    expect(kurulan.keys, isNot(contains(7004)));
    expect(
      kurulan[7005]!['body'],
      'Dün gece 169,2 cm ölçmüştün. Bakalım gece ne kadar geldi.',
    );
    expect('${kurulan[7005]!['scheduledDateTime']}', contains('T06:30'));

    // Sabah ölçülmeden öğlen olursa yeniden akşama kurulur.
    Kabuk.saat = () => _bugun(13, 0, 2);
    t.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    t.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await c.bekle();
    expect(kurulan.keys, contains(7004));
    expect(kurulan.keys, isNot(contains(7005)));
    expect(olaylar.join(), isNot(contains('169')));
    await c.bitir();
  });

  testWidgets('ilk hareket haftanın her günü kısa', (t) async {
    final c = await Cekim.kur(t, pro: false);
    for (final g in c.p.weeklyPlan.days) {
      if (g.kind == PlanDayKind.rest) continue;
      final l = g.movesAt(currentProgramLevel(const {}));
      if (l.isEmpty) continue;
      final kisa = l.map((m) => m.minutes).reduce((a, b) => a < b ? a : b);
      expect(kisa, lessThanOrEqualTo(8), reason: '${g.kind}');
    }
    final m = ilkHareket(c.p);
    final hepsi = BugunAntrenman.oku(c.p).hareketler;
    if (hepsi.any((h) => h.minutes <= 5)) {
      expect(m!.minutes, lessThanOrEqualTo(5));
    }
    await c.bitir();
  });
}
