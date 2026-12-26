import 'package:boyuzatma_app/gokyuzu/depo.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/ayar.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/ayar_sifirla.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/basarim.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/basarim_levha.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/bildirim.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/bildirim_duzenle.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/bildirim_gok.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/bildirim_saat.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/cevaplar.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/okuma.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/olc.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/paywall.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/profil_duzenle.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/saglik.dart';
import 'package:boyuzatma_app/gokyuzu/eylem.dart';
import 'package:boyuzatma_app/gokyuzu/parcalar.dart';
import 'package:boyuzatma_app/gokyuzu/yollar.dart';
import 'package:boyuzatma_app/models/user_profile.dart';
import 'package:boyuzatma_app/providers/app_provider.dart';
import 'package:boyuzatma_app/screens/main_screen.dart';
import 'package:boyuzatma_app/gokyuzu/baslangic/akis.dart';
import 'package:boyuzatma_app/utils/units.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:package_info_plus/package_info_plus.dart';

import 'cekim.dart';

const dar360 = (Size(360, 720), EdgeInsets.only(top: 24, bottom: 0));

Future<Cekim> ben(
  WidgetTester t, {
  (Size, EdgeInsets) cihaz = iphone,
  bool pro = true,
  bool dolu = true,
  Locale dil = const Locale('tr'),
  Future<void> Function(AppProvider p)? hazirla,
  bool bildirim = true,
}) async {
  final c = await Cekim.kur(
    t,
    cihaz: cihaz,
    pro: pro,
    dolu: dolu,
    dil: dil,
    hazirla: hazirla,
  );
  bildirimAcik.value = bildirim;
  sekme.value = 3;
  addTearDown(() => sekme.value = 0);
  await c.bekle();
  return c;
}

Future<void> bosHesap(
  AppProvider p, {
  String cins = 'male',
  int yas = 14,
}) async {
  final n = DateTime.now();
  p.setProfile(
    UserProfile(
      name: 'User',
      gender: cins,
      birthDate: gunAnahtari(DateTime(n.year - yas, n.month - 2, 9)),
      currentHeight: cins == 'male' ? 158 : 161,
      weight: 47,
      fatherHeight: 176,
      motherHeight: 163,
      fatherHeightUnknown: true,
    ),
  );
}

/// Görünmüyorsa oraya kaydırıp basar.
extension on Cekim {
  /// Ekran klavyesi açıkmış gibi alttan yer kaplar.
  Future<void> klavye(bool acik) async {
    t.view.viewInsets = FakeViewPadding(bottom: acik ? 600 : 0);
    await bekle(kez: 3);
  }

  Future<void> git(Finder f) async {
    for (var i = 0; i < 24 && f.evaluate().isEmpty; i++) {
      await kaydir(300, icinde: find.byType(Scrollable).hitTestable().first);
    }
    await Scrollable.ensureVisible(t.element(f.first), alignment: .5);
    await bekle(kez: 3);
  }
}

void main() {
  setUpAll(() async {
    await cekimHazirla();
    PackageInfo.setMockInitialValues(
      appName: 'BeTaller',
      packageName: 'x',
      version: '1.8.0',
      buildNumber: '150',
      buildSignature: '',
    );
  });

  group('ben', () {
    testWidgets('dolu', (t) async {
      final c = await ben(t);
      await c.cek('ben-1');
      expect(find.text('Kerem'), findsWidgets);
      // anne +1
      final once = c.p.profile!.motherHeight;
      await c.bas(find.bySemanticsLabel('Artır').first);
      await c.bekle();
      expect(c.p.profile!.motherHeight, isNot(once));
      for (var i = 2; i <= 5; i++) {
        await c.kaydir(560);
        await c.cek('ben-$i');
      }
      await c.bitir();
    });

    testWidgets('aile yaprakları', (t) async {
      final c = await ben(t);
      await c.kaydir(120);
      await c.bas(find.text('Baban').last);
      await c.cek('ben-baba');
      await t.enterText(find.byType(TextField).first, '400');
      await c.bas(find.text('Kaydet'));
      await c.cek('ben-baba-hata');
      await c.klavye(true);
      await c.cek('ben-baba-hata-klavye');
      await c.klavye(false);
      expect(c.p.profile!.fatherHeight, 179);
      await c.bas(find.text('Bilmiyorum'));
      expect(c.p.profile!.fatherHeightUnknown, isTrue);
      await c.cek('ben-baba-yok');
      final n = Depo.i.kardesler.length;
      await c.git(find.text('Kardeş ekle'));
      await c.bas(find.text('Kardeş ekle'));
      await t.enterText(find.byType(TextField).at(0), 'Defne');
      await t.enterText(find.byType(TextField).at(1), '128,5');
      await c.bekle(kez: 2);
      await c.cek('ben-kardes');
      await c.klavye(true);
      await c.cek('ben-kardes-klavye');
      await c.klavye(false);
      await c.bas(find.text('Kaydet'));
      expect(Depo.i.kardesler.length, n + 1);
      expect(Depo.i.kardesler.last['boy'], 128.5);
      await c.kaydir(-900);
      await c.cek('ben-kardesli');
      await c.git(find.textContaining('Defne').last);
      await c.bas(find.textContaining('Defne').last);
      await c.bas(find.text('Kardeşi çıkar'));
      await c.cek('ben-kardes-sil');
      await c.bas(find.text('Çıkar'));
      expect(Depo.i.kardesler.length, n);
      await c.bitir();
    });

    testWidgets('boş ücretsiz a06', (t) async {
      final c = await ben(
        t,
        cihaz: a06,
        dolu: false,
        pro: false,
        hazirla: bosHesap,
        bildirim: false,
      );
      await c.cek('ben-bos-1');
      for (var i = 2; i <= 4; i++) {
        await c.kaydir(620);
        await c.cek('ben-bos-$i');
      }
      await c.bitir();
    });

    testWidgets('kız, inç, İngilizce', (t) async {
      final c = await ben(
        t,
        dil: const Locale('en'),
        hazirla: (p) async {
          p.setUseImperial(true);
          p.updateProfile(
            p.profile!.copyWith(name: 'Alexandria', gender: 'female'),
          );
        },
      );
      await c.cek('ben-en-1');
      for (var i = 2; i <= 4; i++) {
        await c.kaydir(620);
        await c.cek('ben-en-$i');
      }
      await c.bitir();
    });

    testWidgets('21+ dar, büyük yazı', (t) async {
      t.platformDispatcher.textScaleFactorTestValue = 1.3;
      addTearDown(t.platformDispatcher.clearTextScaleFactorTestValue);
      final c = await ben(
        t,
        cihaz: dar360,
        hazirla: (p) async {
          p.updateProfile(p.profile!.copyWith(birthDate: '1998-03-04'));
        },
      );
      await c.cek('ben-21-1');
      for (var i = 2; i <= 6; i++) {
        await c.kaydir(480);
        await c.cek('ben-21-$i');
      }
      await c.bitir();
    });

    testWidgets('kapılar', (t) async {
      final c = await ben(t);
      // ölçüm saati yerinde: beş dakika ileri
      final kart = find.ancestor(
        of: find.text('Ölçüm saatin'),
        matching: find.byType(Kart),
      );
      await c.git(kart);
      final once = hatirlatici(c.p, 'measurement')!;
      await c.bas(
        find.descendant(of: kart, matching: find.bySemanticsLabel('Artır')),
      );
      await c.bekle();
      final sonra = hatirlatici(c.p, 'measurement')!;
      expect(sonra.hour * 60 + sonra.minute, once.hour * 60 + once.minute + 5);
      await c.bas(find.descendant(of: kart, matching: find.byType(Anahtar)));
      expect(hatirlatici(c.p, 'measurement')!.enabled, isFalse);
      await c.git(find.text('Hepsi'));
      for (final (ad, tip) in [
        ('Sağlık takibi', SaglikEkrani),
        ('Yazılar', OkumaEkrani),
        ('Cevapların', CevaplarEkrani),
        ('Bilgilerin', ProfilDuzenleEkrani),
        ('Hatırlatmalar', BildirimEkrani),
        ('Hepsi', BasarimEkrani),
      ]) {
        await c.git(find.text(ad));
        await c.bas(find.text(ad));
        expect(find.byType(tip), findsOneWidget, reason: ad);
        await c.bas(find.bySemanticsLabel('Geri').last);
        expect(find.byType(tip), findsNothing);
      }
      await c.bitir();
    });
  });

  group('rozet', () {
    testWidgets('dolu', (t) async {
      final c = await Cekim.kur(t, ilk: const BasarimEkrani());
      await c.cek('rozet-1');
      await c.kaydir(620);
      await c.cek('rozet-2');
      await c.kaydir(-1200);
      final l = rozetleriOku(c.p);
      expect(l.length, 16);
      expect(l.where((r) => r.kazanildi).length, c.p.earnedAchievementCount);
      final k = find.byWidgetPredicate(
        (w) => w is RozetLevha && w.r.kazanildi && w.r.tur == RozetTuru.olcum,
      );
      await c.git(k.first);
      await c.bas(k.first);
      await c.cek('rozet-buyuk');
      await c.bas(find.bySemanticsLabel('Kapat').first);
      final z = find.byWidgetPredicate(
        (w) => w is RozetLevha && !w.r.kazanildi,
      );
      await c.git(z.last);
      await c.bas(z.last);
      await c.cek('rozet-kalan');
      await c.bitir();
    });
    testWidgets('boş a06 en', (t) async {
      final c = await Cekim.kur(
        t,
        ilk: const BasarimEkrani(),
        cihaz: a06,
        dolu: false,
        dil: const Locale('en'),
        hazirla: (p) async {
          await bosHesap(p);
          p.setUseImperial(true);
        },
      );
      await c.cek('rozet-bos');
      await c.kaydir(620);
      await c.cek('rozet-bos-2');
      await c.bitir();
    });
  });

  group('hatırlatma', () {
    testWidgets('dolu', (t) async {
      final c = await Cekim.kur(t, ilk: const BildirimEkrani());
      bildirimAcik.value = true;
      await c.bekle();
      await c.cek('hatirlat-1');
      await c.kaydir(520);
      await c.cek('hatirlat-2');
      // kapat
      final su = find.descendant(
        of: find.byWidgetPredicate(
          (w) => w is HatirlatmaSatiri && w.r.category == 'water',
        ),
        matching: find.byType(Anahtar),
      );
      await c.git(su);
      await c.bas(su);
      expect(hatirlatici(c.p, 'water')!.enabled, isFalse);
      // saat
      final an = find.byWidgetPredicate(
        (w) => w is HatirlatmaSatiri && w.r.category == 'measurement',
      );
      await c.git(an);
      await c.bas(find.descendant(of: an, matching: find.byType(Text)).first);
      await c.cek('hatirlat-saat');
      final once = hatirlatici(c.p, 'measurement')!;
      await t.drag(find.byType(SaatSecici), const Offset(-150, 40));
      await c.bekle();
      await c.bas(
        find.descendant(of: find.byType(GunSecici), matching: find.text('Ça')),
      );
      await c.bas(find.text('Kaydet'));
      final sonra = hatirlatici(c.p, 'measurement')!;
      expect(sonra.timeLabel, isNot(once.timeLabel));
      expect(sonra.weekdays.contains(3), isTrue);
      await c.cek('hatirlat-saat-sonra');
      // ekle
      await c.git(find.text('Hatırlatma ekle'));
      await c.bas(find.text('Hatırlatma ekle'));
      await t.enterText(find.byType(TextField), 'D vitamini');
      await c.bekle(kez: 2);
      await c.cek('hatirlat-ekle');
      await c.klavye(true);
      await c.cek('hatirlat-ekle-klavye');
      await c.klavye(false);
      await c.bas(find.text('Kaydet'));
      final k = c.p.reminders.where((r) => r.isCustom).toList();
      expect(k.any((r) => r.label == 'D vitamini'), isTrue);
      await c.kaydir(600);
      await c.cek('hatirlat-kendi');
      // kaydırıp sil
      await t.drag(find.text('D vitamini').last, const Offset(-340, 0));
      await c.bekle();
      await c.cek('hatirlat-sil');
      await c.bas(find.text('Sil').last);
      expect(c.p.reminders.any((r) => r.label == 'D vitamini'), isFalse);
      await c.bitir();
    });

    testWidgets('kapalı ve ücretsiz', (t) async {
      final c = await Cekim.kur(
        t,
        ilk: const BildirimEkrani(),
        cihaz: a06,
        pro: false,
      );
      bildirimAcik.value = false;
      await c.bekle();
      await c.cek('hatirlat-kapali');
      await c.bas(find.text('Bildirimleri aç'));
      await c.cek('hatirlat-ac-sonra');
      await c.kaydir(700);
      await c.cek('hatirlat-ucretsiz');
      final kac = c.p.reminders.length;
      await c.git(find.text('Hatırlatma ekle'));
      await c.bas(find.text('Hatırlatma ekle'));
      expect(find.byType(ProEkrani), findsOneWidget);
      expect(c.p.reminders.length, kac);
      await c.bitir();
    });

    testWidgets('gündüz göğü', (t) async {
      addTearDown(() => GokCizgisi.simdi = DateTime.now);
      for (final (ad, saat) in [('ogle', 13), ('ikindi', 17), ('sabah', 8)]) {
        GokCizgisi.simdi = () => DateTime(2026, 12, 25, saat, 20);
        final c = await Cekim.kur(t, ilk: const BildirimEkrani());
        bildirimAcik.value = true;
        await c.bekle();
        await c.cek('hatirlat-$ad');
        await c.bitir();
      }
    });

    testWidgets('en 360', (t) async {
      t.platformDispatcher.textScaleFactorTestValue = 1.3;
      addTearDown(t.platformDispatcher.clearTextScaleFactorTestValue);
      final c = await Cekim.kur(
        t,
        ilk: const BildirimEkrani(),
        cihaz: dar360,
        dil: const Locale('en'),
      );
      bildirimAcik.value = true;
      await c.bekle();
      await c.cek('hatirlat-en');
      await c.kaydir(420);
      await c.cek('hatirlat-en-2');
      await c.bitir();
    });
  });

  group('cevap', () {
    testWidgets('dolu', (t) async {
      final c = await Cekim.kur(t, ilk: const CevaplarEkrani());
      await c.cek('cevap-1');
      // su kapalıyken cevap değişince kapalı kalmalı
      c.p.updateReminder(
        hatirlatici(
          c.p,
          'water',
        )!.copyWith(enabled: false, hour: 11, minute: 5),
      );
      await c.bas(find.text('6+'));
      expect(c.p.weeklyWorkout, '6+');
      expect(hatirlatici(c.p, 'water')!.enabled, isFalse);
      expect(hatirlatici(c.p, 'water')!.timeLabel, '11:05');
      await c.cek('cevap-6');
      await c.bas(find.text('Salonda'));
      expect(c.p.trainPlace, 'gym');
      await c.cek('cevap-salon');
      await c.kaydir(640);
      await c.cek('cevap-2');
      await c.git(find.text('Yatış'));
      await c.bas(find.text('Yatış'));
      await c.cek('cevap-yatis');
      await t.drag(find.byType(SaatSecici), const Offset(76, 40));
      await c.bekle();
      await c.bas(find.text('Kaydet'));
      expect(c.p.profile!.bedtime, isNot('22:30'));
      expect(hatirlatici(c.p, 'water')!.timeLabel, '11:05');
      await c.bas(find.bySemanticsLabel('Artır').first);
      expect(c.p.profile!.mealTimes.length, 5);
      await c.cek('cevap-3');
      for (var i = 0; i < 5; i++) {
        await c.bas(find.bySemanticsLabel('Azalt').first);
      }
      expect(c.p.profile!.mealTimes.length, 2);
      await c.git(
        find.textContaining('365').evaluate().isEmpty
            ? find.byType(Secenek).at(3)
            : find.textContaining('365'),
      );
      await c.bas(find.byType(Secenek).at(3));
      expect('${c.p.onboardingAnswers['goalDays']}', '365');
      await c.bitir();
    });
    testWidgets('en 360 boş', (t) async {
      final c = await Cekim.kur(
        t,
        ilk: const CevaplarEkrani(),
        cihaz: dar360,
        dolu: false,
        dil: const Locale('en'),
        hazirla: bosHesap,
      );
      await c.cek('cevap-en-1');
      await c.kaydir(560);
      await c.cek('cevap-en-2');
      await c.kaydir(560);
      await c.cek('cevap-en-3');
      await c.bitir();
    });
  });

  group('bilgi', () {
    testWidgets('dolu', (t) async {
      final c = await Cekim.kur(t, ilk: const _Kapi(ProfilDuzenleEkrani()));
      await c.bas(find.text('aç'));
      await c.cek('bilgi-1');
      final n = c.p.heightRecords.length;
      await c.bas(find.text('Boyun').first);
      await c.cek('bilgi-boy');
      await t.enterText(find.byType(TextField).last, '172,1');
      await c.bas(find.text('Tamam'));
      await c.cek('bilgi-degisti');
      // çıkışta sorar
      await c.bas(find.bySemanticsLabel('Geri').last);
      await c.cek('bilgi-cikis');
      await t.tapAt(const Offset(200, 90));
      await c.bekle(kez: 4);
      expect(find.byType(ProfilDuzenleEkrani), findsOneWidget);
      expect(find.text('Kaydetmeden çık'), findsNothing);
      await c.bas(find.bySemanticsLabel('Geri').last);
      await c.bas(find.text('Kaydet').last);
      await c.cek('bilgi-emin');
      await c.bas(find.text('Doğru, kaydet'));
      expect(c.p.latestHeight, closeTo(172.1, .01));
      expect(c.p.profile!.currentHeight, closeTo(172.1, .01));
      expect(c.p.heightRecords.length, greaterThanOrEqualTo(n));
      expect(find.byType(ProfilDuzenleEkrani), findsNothing);
      await c.bas(find.text('aç'));
      await c.git(find.text('Doğum günün'));
      await c.bas(find.text('Doğum günün'));
      await c.cek('bilgi-tarih');
      await t.drag(find.byType(ListWheelScrollView).last, const Offset(0, 200));
      await c.bekle();
      await c.bas(find.text('Tamam'));
      await c.git(find.text('Annenin boyu'));
      await c.bas(find.text('Annenin boyu'));
      await c.cek('bilgi-anne');
      await c.klavye(true);
      await c.cek('bilgi-anne-klavye');
      await c.klavye(false);
      await c.bas(find.text('Bilmiyorum'));
      await c.cek('bilgi-2');
      await c.bas(find.text('Kaydet'));
      expect(c.p.profile!.motherHeightUnknown, isTrue);
      await c.bitir();
    });
    testWidgets('en inç a06', (t) async {
      final c = await Cekim.kur(
        t,
        ilk: const _Kapi(ProfilDuzenleEkrani()),
        cihaz: a06,
        dolu: false,
        dil: const Locale('en'),
        hazirla: (p) async {
          await bosHesap(p, cins: 'female');
          p.setUseImperial(true);
          p.setWeightUnit(WeightUnit.stLb);
        },
      );
      await c.bas(find.text('aç'));
      await c.cek('bilgi-en');
      await c.bas(find.text('Height'));
      await c.cek('bilgi-en-boy');
      await c.bitir();
    });
  });

  group('ayar', () {
    testWidgets('dolu', (t) async {
      final c = await Cekim.kur(t, ilk: const AyarEkrani());
      await c.cek('ayar-1');
      await c.bas(find.text('ft, in'));
      expect(c.p.units.imperialHeight, isTrue);
      await c.bas(find.text('st'));
      await c.bas(find.text('fl oz'));
      await c.cek('ayar-birim');
      await c.kaydir(520);
      await c.cek('ayar-2');
      await c.kaydir(620);
      await c.cek('ayar-3');
      await c.kaydir(620);
      await c.cek('ayar-4');
      await c.bitir();
    });
    testWidgets('dil', (t) async {
      final c = await Cekim.kur(t, ilk: const AyarEkrani());
      await c.git(find.text('Türkçe'));
      await c.bas(find.text('Türkçe'));
      await c.cek('ayar-dil');
      await t.enterText(find.byType(TextField), 'ıngı');
      await c.bekle(kez: 2);
      await c.cek('ayar-dil-ara');
      await c.klavye(true);
      await c.cek('ayar-dil-ara-klavye');
      await c.klavye(false);
      await c.bas(find.text('English').last);
      expect(c.p.effectiveLocale.languageCode, 'en');
      await c.cek('ayar-en');
      await c.bitir();
    });
    testWidgets('sıfırla', (t) async {
      final c = await Cekim.kur(
        t,
        ilk: const AyarEkrani(),
        pro: false,
        cihaz: a06,
      );
      await c.kaydir(520);
      await c.cek('ayar-ucretsiz');
      await c.git(find.text('Verilerimi sil'));
      await c.bas(find.text('Verilerimi sil'));
      await c.cek('ayar-sil-1');
      await c.bas(find.text('Devam et'));
      // kısa basış silmez
      final g0 = await t.startGesture(t.getCenter(find.byType(BasiliTut)));
      await t.pump(const Duration(milliseconds: 60));
      await t.pump(const Duration(milliseconds: 700));
      await c.cek('ayar-sil-2');
      await g0.up();
      await c.bekle(kez: 2);
      expect(c.p.profile, isNotNull);
      final g = await t.startGesture(t.getCenter(find.byType(BasiliTut)));
      await c.bekle();
      await g.up();
      await c.bekle();
      expect(c.p.profile, isNull);
      expect(find.byType(BaslangicEkrani), findsOneWidget);
      await c.cek('ayar-sil-3');
      await c.bitir();
    });
    testWidgets('deneme bölümü', (t) async {
      final c = await ben(t);
      await c.bas(find.bySemanticsLabel('Ayarlar').first);
      expect(find.byType(AyarEkrani), findsOneWidget);
      await c.git(find.text('Boş hesapla aç'));
      await c.bas(
        find
            .descendant(
              of:
                  find
                      .widgetWithText(Satir, 'Kapalı, ücretsiz hâli gör')
                      .evaluate()
                      .isEmpty
                  ? find.widgetWithText(Satir, 'Pro')
                  : find.widgetWithText(Satir, 'Pro'),
              matching: find.byType(Anahtar),
            )
            .last,
      );
      expect(c.p.isPremium, isFalse);
      await c.cek('ayar-deneme');
      await c.bas(find.text('Boş hesapla aç'));
      await c.bas(find.text('Sil ve aç'));
      await c.bekle(kez: 10);
      expect(c.p.profile!.name, 'User');
      await c.cek('ayar-bos-hesap');
      await c.bitir();
    });
    testWidgets('örnek hesap ve başlangıç soruları', (t) async {
      final c = await Cekim.kur(
        t,
        ilk: const AyarEkrani(),
        dolu: false,
        hazirla: bosHesap,
      );
      await c.git(find.text('Örnek hesabı yükle'));
      await c.bas(find.text('Örnek hesabı yükle'));
      // Örnek hesap diske yazılıp geri okunur; yüklü makinede uzun sürebilir.
      for (var i = 0; i < 10 && c.p.heightRecords.length != 7; i++) {
        await c.bekle(kez: 10);
      }
      expect(c.p.profile!.name, 'Kerem');
      expect(c.p.heightRecords.length, 7);
      await c.git(find.text('Girişten başlat'));
      await c.bas(find.text('Girişten başlat'));
      await c.bas(find.text('Sil ve başlat'));
      await c.bekle();
      expect(c.p.profile, isNull);
      expect(find.byType(BaslangicEkrani), findsOneWidget);
      await c.bitir();
    });
    testWidgets('Ben sekmesinden girişten başlat', (t) async {
      final c = await ben(t, cihaz: a06);
      await c.cek('ben-giris');
      expect(t.getRect(find.text('Girişten başlat')).bottom, lessThan(700));
      await c.bas(find.text('Girişten başlat'));
      await c.cek('ben-giris-onay');
      await c.bas(find.text('Sil ve başlat'));
      await c.bekle();
      expect(c.p.profile, isNull);
      expect(find.byType(BaslangicEkrani), findsOneWidget);
      await c.bitir();
    });
    testWidgets('tur ve eski tasarım', (t) async {
      final c = await ben(t);
      await c.bas(find.bySemanticsLabel('Ayarlar').first);
      await c.git(find.text('Eski tasarım'));
      await c.bas(find.text('Eski tasarım'));
      expect(find.byType(MainScreen), findsOneWidget);
      Navigator.of(t.element(find.byType(MainScreen))).pop();
      await c.bekle();
      await c.git(find.text('Zorunlu ölçüm sayfası'));
      await c.bas(find.text('Zorunlu ölçüm sayfası'));
      expect(find.byType(OlcEkrani), findsOneWidget);
      Navigator.of(t.element(find.byType(OlcEkrani))).pop();
      await c.bekle();
      await c.git(find.text('Tur'));
      await c.bas(find.text('Tur'));
      await c.bekle();
      expect(sekme.value, 0);
      await c.cek('ayar-tur');
      await c.bitir();
    });
  });
}

class _Kapi extends StatelessWidget {
  final Widget w;
  const _Kapi(this.w);
  @override
  Widget build(BuildContext context) => Scaffold(
    body: Center(
      child: TextButton(
        onPressed: () => sayfaAc(context, w),
        child: const Text('aç'),
      ),
    ),
  );
}
