// Başlangıç soruları: akış uçtan uca, giriş sayfalarının kareleri.
import 'package:boyuzatma_app/gokyuzu/baslangic/akis.dart';
import 'package:boyuzatma_app/gokyuzu/baslangic/durum.dart';
import 'package:boyuzatma_app/gokyuzu/baslangic/gok.dart';
import 'package:boyuzatma_app/gokyuzu/baslangic/ortak.dart';
import 'package:boyuzatma_app/gokyuzu/baslangic/sonuc.dart';
import 'package:boyuzatma_app/gokyuzu/kabuk.dart';
import 'package:boyuzatma_app/gokyuzu/parcalar.dart';
import 'package:boyuzatma_app/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'cekim.dart';

const se = (Size(375, 667), EdgeInsets.only(top: 20));
const kucuk = (Size(360, 800), EdgeInsets.only(top: 24, bottom: 24));
const tablet = (Size(820, 1180), EdgeInsets.only(top: 24, bottom: 20));

AppLocalizations metinler(WidgetTester t) =>
    AppLocalizations.of(t.element(find.byType(BaslangicEkrani)))!;

/// Ekrandaki sorunun dizini: cetvel ve düğmeyle aynı kaynaktan.
Soru soru(WidgetTester t) {
  final p = t.widget<PageView>(find.byType(PageView));
  return Soru.values[p.controller!.page!.round()];
}

extension on Cekim {
  Finder get devam => find.byKey(const ValueKey('baslangic-devam'));
  Future<void> ileri() => bas(devam);

  Future<void> yaziyaBas(String s) async {
    final f = find.text(s).last;
    await t.ensureVisible(f);
    await t.pump();
    await bas(f);
  }

  bool get devamAcik => t.widget<AnaDugme>(devam).dokun != null;
}

void main() {
  setUpAll(cekimHazirla);

  testWidgets('akış baştan sona', (t) async {
    final c = await Cekim.kur(t, dolu: false, pro: false);
    expect(find.byType(BaslangicEkrani), findsOneWidget);
    expect(c.p.profile, isNull);
    final l = metinler(t);

    expect(soru(t), Soru.intro);
    await c.yaziyaBas(l.letsStart);
    expect(soru(t), Soru.painHook);
    await c.ileri();
    // Gizli bütçe sayfası atlanır.
    expect(soru(t), Soru.gender);
    await c.bas(find.text(l.female));
    // Üst üste iki basış tek sayfa ilerletir.
    await t.tap(c.devam);
    await t.pump(const Duration(milliseconds: 60));
    await t.tap(c.devam);
    await c.bekle();
    expect(soru(t), Soru.name);

    // Geri: önce cinsiyet (seçim durur), sonra gerçekler; bütçe görünmez.
    await c.bas(find.bySemanticsLabel(RegExp('^(Geri|Back)')).first);
    expect(soru(t), Soru.gender);
    await c.bas(find.bySemanticsLabel(RegExp('^(Geri|Back)')).first);
    expect(soru(t), Soru.painHook);
    await c.ileri();
    await c.ileri();
    expect(soru(t), Soru.name);

    await t.enterText(find.byType(TextField), 'Elif');
    await c.bekle(kez: 2);
    expect(find.text(l.obNameNotif('Elif')), findsOneWidget);
    await t.testTextInput.receiveAction(TextInputAction.next);
    await c.bekle();
    expect(soru(t), Soru.birthDate);
    // Yıl çarkı iki, ay çarkı üç satır döner.
    await t.drag(
      find.byKey(const ValueKey('dogum-yil')),
      const Offset(0, -2 * Cark.satir),
    );
    await c.bekle();
    await t.drag(
      find.byKey(const ValueKey('dogum-ay')),
      const Offset(0, -3 * Cark.satir),
    );
    await c.bekle();
    // Geçişin ortası: iki sayfa yan yana, gök değişiyor.
    await t.tap(c.devam);
    await t.pump();
    await t.pump(const Duration(milliseconds: 110));
    await c.cek('baslangic-gecis');
    await c.bekle();

    expect(soru(t), Soru.whyTaller);
    expect(c.devamAcik, isFalse);
    await c.ileri();
    expect(soru(t), Soru.whyTaller);
    await c.yaziyaBas(l.obWhySports);
    await c.yaziyaBas(l.obWhyConfidence);
    expect(find.text(l.obReplyWhyConfidence), findsOneWidget);
    expect(c.devamAcik, isTrue);
    await c.cek('baslangic-secenek');
    await c.ileri();
    await c.yaziyaBas(l.obTriedStopped);
    await c.ileri();
    expect(soru(t), Soru.heightWeight);
    await c.cek('baslangic-cetvel');
    await c.ileri();
    expect(soru(t), Soru.parents);
    await c.ileri();
    await c.yaziyaBas(l.whiteCaucasian);
    await c.ileri();
    expect(soru(t), Soru.footSize);
    await c.ileri();
    expect(soru(t), Soru.pastHeights);
    await c.yaziyaBas(l.obSkipAll);
    expect(soru(t), Soru.dreamHeight);
    await c.ileri();
    await c.yaziyaBas(l.obGoalYear);
    await c.ileri();
    await c.yaziyaBas(l.obBlockForget);
    await c.yaziyaBas(l.obBlockMeals);
    await c.ileri();
    await c.yaziyaBas('3-5');
    await c.ileri();
    expect(soru(t), Soru.sleep);
    await c.ileri();
    expect(soru(t), Soru.bedtime);
    await c.ileri();
    expect(soru(t), Soru.dayPreview);
    await t.pump(const Duration(milliseconds: 1500));
    await c.ileri();
    expect(soru(t), Soru.rate);
    await t.pump(const Duration(milliseconds: 4200));
    await c.bekle();
    await c.yaziyaBas(l.obRateLater);
    for (final s in [
      Soru.workoutTime,
      Soru.meals,
      Soru.protein,
      Soru.calories,
    ]) {
      expect(soru(t), s);
      await c.ileri();
    }
    await c.yaziyaBas(l.obFirstWardrobe);
    await c.ileri();
    expect(soru(t), Soru.builtForYou);
    await c.cek('baslangic-aksam');
    await t.pump(const Duration(milliseconds: 1600));
    await c.ileri();
    expect(soru(t), Soru.notifications);
    await c.bas(find.byKey(const ValueKey('bildirim-devam')));

    expect(c.p.profile, isNull);
    for (var i = 0; i < 24; i++) {
      await t.pump(const Duration(milliseconds: 400));
    }
    await c.bekle();
    expect(find.byType(SonucEkrani), findsOneWidget);

    // Cevaplar.
    final yil = DateTime.now().year;
    final p = c.p, pr = p.profile!;
    expect(pr.name, 'Elif');
    expect(pr.gender, 'female');
    expect(pr.birthDate, '${yil - 15}-04-15');
    expect(pr.currentHeight, 170);
    expect(pr.weight, 65);
    expect(pr.fatherHeight, 175);
    expect(pr.motherHeight, 162);
    expect(pr.ethnicity, 'white');
    expect(pr.bedtime, '23:00');
    expect(pr.workoutTime, '18:00');
    expect(pr.mealTimes, ['08:00', '13:00', '19:00']);
    expect(p.whyTaller, ['sports', 'confidence']);
    expect(p.triedApps, 'stopped');
    expect(p.blockers, ['forget', 'meals']);
    expect(p.firstWhenTaller, 'wardrobe');
    expect(p.weeklyWorkout, '3-5');
    expect(p.dreamHeight, 183);
    expect(p.journeyProgress, 1);

    // Sonuçtan sonra Pro sayfası açılır, kapatınca uygulama gelir.
    await c.cek('baslangic-sonuc-gecici');
    await c.yaziyaBas(l.journeyContinue);
    await t.pump(const Duration(milliseconds: 3400));
    await c.bekle();
    await c.cek('baslangic-pro');
    final kapat = find.byWidgetPredicate(
      (w) => w is Simge && w.cizim == Cizim.kapat,
    );
    expect(kapat, findsWidgets);
    await c.bas(kapat.first);
    // İlk kapatışta Pro sayfasının çıkış sorusu gelir.
    await c.yaziyaBas(l.ftNotNow);
    await c.bekle(kez: 8);
    expect(find.byType(Kabuk), findsOneWidget);
    expect(find.byType(SonucEkrani), findsNothing);
    await c.bitir();
  });

  testWidgets('bilmiyorum yolları, geçmiş boylar, izin, Pro', (t) async {
    final c = await Cekim.kur(
      t,
      dolu: false,
      hazirla: (p) async => p.setUseImperial(true),
    );
    final l = metinler(t);
    for (var i = 0; i < 5; i++) {
      await c.ileri();
    }
    expect(soru(t), Soru.whyTaller);
    await c.yaziyaBas(l.obWhyPotential);
    await c.ileri();
    await c.yaziyaBas(l.obTriedFirst);
    await c.ileri();
    await c.ileri();
    expect(soru(t), Soru.parents);
    for (final k in ['baba', 'anne']) {
      await c.bas(find.byKey(ValueKey('ebeveyn-bilinmiyor-$k')));
    }
    await c.ileri();
    await c.yaziyaBas(l.asian);
    await c.ileri();
    await c.ileri();
    expect(soru(t), Soru.pastHeights);
    // Yakından uzağa her yaşı onaylar; sonuncudan sonra soru değişir.
    for (var a = 16; a >= 10; a--) {
      expect(soru(t), Soru.pastHeights);
      expect(find.textContaining('$a'), findsWidgets);
      await c.bas(find.byKey(const ValueKey('gecmis-ileri')));
    }
    expect(soru(t), Soru.dreamHeight);
    await c.ileri();
    await c.yaziyaBas(l.obGoalOpen);
    await c.ileri();
    await c.yaziyaBas(l.obBlockTime);
    await c.ileri();
    await c.yaziyaBas('0-2');
    await c.ileri();
    await c.ileri();
    expect(soru(t), Soru.bedtime);
    await c.yaziyaBas(l.obBedtimeUnknown);
    await c.ileri();
    await c.ileri();
    expect(soru(t), Soru.rate);
    await t.pump(const Duration(milliseconds: 4200));
    await c.bekle();
    await c.yaziyaBas(l.obRateCta);
    await t.pump(const Duration(milliseconds: 1300));
    await c.bekle();
    expect(soru(t), Soru.workoutTime);
    await c.yaziyaBas(l.obWorkoutTimeUnknown);
    await c.ileri();
    await c.yaziyaBas(l.obMealsUnknown);
    await c.ileri();
    await c.yaziyaBas(l.obNotSure);
    await c.ileri();
    await c.yaziyaBas(l.obNotSure);
    await c.ileri();
    await c.yaziyaBas(l.obFirstFeelGood);
    await c.ileri();
    await t.pump(const Duration(milliseconds: 1600));
    await c.ileri();
    expect(soru(t), Soru.notifications);
    await c.bas(find.byKey(const ValueKey('bildirim-devam')));
    for (var i = 0; i < 24; i++) {
      await t.pump(const Duration(milliseconds: 400));
    }
    await c.bekle();
    expect(find.byType(SonucEkrani), findsOneWidget);
    final p = c.p, pr = p.profile!;
    expect(pr.name, 'User');
    expect(pr.fatherHeightUnknown, isTrue);
    expect(pr.motherHeightUnknown, isTrue);
    expect(pr.fatherHeight, isNot(175));
    expect(pr.bedtime, isNot('23:00'));
    expect(pr.workoutTime, '18:00');
    expect(pr.dailyProtein, 0);
    expect(pr.dailyCalories, 0);
    expect(p.pastHeights.keys, containsAll([for (var a = 10; a < 17; a++) a]));
    expect(p.useImperial, isTrue);
    expect(p.firstWhenTaller, 'feelGood');
    // Pro'da satış sayfası açılmaz, doğrudan uygulamaya geçilir.
    await c.yaziyaBas(l.journeyContinue);
    await c.bekle();
    expect(find.byType(Kabuk), findsOneWidget);
    await c.bitir();
  });

  /// Beş giriş sayfasını gezip kare alır.
  Future<void> gez(
    WidgetTester t,
    String on, {
    required (Size, EdgeInsets) cihaz,
    Locale dil = const Locale('tr'),
    bool inc = false,
    bool cok = false,
  }) async {
    final c = await Cekim.kur(
      t,
      dolu: false,
      cihaz: cihaz,
      dil: dil,
      hazirla: (p) async => p.setUseImperial(inc),
    );
    await c.cek('$on-1-acilis');
    await c.ileri();
    await c.cek('$on-2-gercekler');
    if (cok) {
      final kay = find.byType(SingleChildScrollView).last;
      await c.kaydir(560, icinde: kay);
      await c.cek('$on-2-gercekler-b');
      await c.kaydir(900, icinde: kay);
      await c.cek('$on-2-gercekler-c');
    }
    await c.ileri();
    await c.cek('$on-3-cinsiyet');
    if (cok) {
      await c.bas(find.text(metinler(t).female));
      await c.cek('$on-3-cinsiyet-b');
    }
    await c.ileri();
    await c.cek('$on-4-ad');
    if (cok) {
      await t.enterText(find.byType(TextField), 'Kerem');
      await c.bekle(kez: 2);
      await c.cek('$on-4-ad-b');
    }
    await c.ileri();
    await c.cek('$on-5-dogum');
    if (cok) {
      await t.drag(
        find.byKey(const ValueKey('dogum-yil')),
        const Offset(0, 8 * Cark.satir),
      );
      await c.bekle();
      await c.cek('$on-5-dogum-b');
    }
    await c.bitir();
  }

  testWidgets(
    'kare iphone',
    (t) => gez(t, 'giris-iphone', cihaz: iphone, cok: true),
  );
  testWidgets('kare a06', (t) => gez(t, 'giris-a06', cihaz: a06));
  testWidgets('kare se', (t) => gez(t, 'giris-se', cihaz: se, cok: true));
  testWidgets(
    'kare de',
    (t) => gez(t, 'giris-de', cihaz: kucuk, dil: const Locale('de')),
  );
  testWidgets(
    'kare en',
    (t) => gez(
      t,
      'giris-en',
      cihaz: iphone,
      dil: const Locale('en'),
      inc: true,
      cok: true,
    ),
  );
  testWidgets(
    'kare ar',
    (t) => gez(t, 'giris-ar', cihaz: a06, dil: const Locale('ar')),
  );
  testWidgets('kare tablet', (t) => gez(t, 'giris-tablet', cihaz: tablet));

  testWidgets('büyük yazı ve klavye taşmaz', (t) async {
    t.platformDispatcher.textScaleFactorTestValue = 1.3;
    addTearDown(t.platformDispatcher.clearTextScaleFactorTestValue);
    await gez(t, 'giris-buyuk', cihaz: kucuk);
    final c = await Cekim.kur(t, dolu: false, cihaz: se);
    await c.ileri();
    await c.ileri();
    await c.ileri();
    expect(soru(t), Soru.name);
    t.view.viewInsets = const FakeViewPadding(bottom: 260 * 2);
    addTearDown(t.view.resetViewInsets);
    await c.bas(find.byType(TextField));
    await c.cek('giris-klavye');
    // Klavye açıkken düğme klavyenin üstünde kalır.
    expect(t.getBottomLeft(c.devam).dy, lessThan(667 - 260));
    t.view.resetViewInsets();
    await c.bitir();
  });

  testWidgets('ad yazılırken bildirim örneği klavyenin üstünde', (t) async {
    for (final (cihaz, klavye) in [(iphone, 336.0), (a06, 290.0)]) {
      final c = await Cekim.kur(t, dolu: false, cihaz: cihaz);
      await c.ileri();
      await c.ileri();
      await c.ileri();
      expect(soru(t), Soru.name);
      final kagit = find.byType(BildirimKagidi);
      final once = t.getTopLeft(kagit).dy;
      t.view.viewInsets = FakeViewPadding(
        bottom: klavye * t.view.devicePixelRatio,
      );
      addTearDown(t.view.resetViewInsets);
      await t.enterText(find.byType(TextField), 'Zeynep');
      await c.bekle();
      await c.cek('giris-klavye-${cihaz == a06 ? 'a06' : 'iphone'}');
      expect(t.getBottomLeft(kagit).dy, lessThan(t.getTopLeft(c.devam).dy));
      t.view.resetViewInsets();
      await c.bekle();
      expect(t.getTopLeft(kagit).dy, once);
      await c.bitir();
    }
  });

  testWidgets('canlanma kapalıyken ve dil değişince', (t) async {
    final c = await Cekim.kur(t, dolu: false);
    t.platformDispatcher.accessibilityFeaturesTestValue =
        const FakeAccessibilityFeatures(disableAnimations: true);
    addTearDown(t.platformDispatcher.clearAccessibilityFeaturesTestValue);
    await t.pump();
    await c.ileri();
    await t.tap(c.devam);
    await t.pump();
    expect(soru(t), Soru.gender);
    // Dil düğmesi dil yaprağını açar, seçilen dil sorulara yansır.
    await c.bas(find.text('TR'));
    await c.cek('giris-dil');
    await c.bas(find.text('Deutsch'));
    final de = lookupAppLocalizations(const Locale('de'));
    expect(find.text(de.selectYourGender), findsWidgets);
    // Android geri tuşu bir önceki soruya döner.
    if (find.text('Deutsch').evaluate().isNotEmpty) {
      await t.binding.handlePopRoute();
      await c.bekle();
    }
    await t.binding.handlePopRoute();
    await c.bekle();
    expect(soru(t), Soru.painHook);
    await c.bitir();
  });

  testWidgets('göğün altı durağı', (t) async {
    for (final s in [
      Soru.gender,
      Soru.whyTaller,
      Soru.heightWeight,
      Soru.workout,
      Soru.meals,
      Soru.notifications,
    ]) {
      final c = await Cekim.kur(
        t,
        dolu: false,
        ilk: Scaffold(
          body: Stack(
            children: [
              Gok(gokDuragi(s)),
              const SoruSayfasi(
                baslik_: 'Uzadığında ilk ne yapacaksın?',
                alt: 'Gözünün önüne getir. Hedefin bu.',
                child: SizedBox(),
              ),
            ],
          ),
        ),
      );
      await c.cek('gok-${gokDuragi(s)}');
      await c.bitir();
    }
  });
}
