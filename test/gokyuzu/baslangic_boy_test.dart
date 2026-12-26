// Başlangıç sorularının boy bölümü: aletler, akış ve kareler.
import 'package:boyuzatma_app/gokyuzu/baslangic/akis.dart';
import 'package:boyuzatma_app/gokyuzu/baslangic/durum.dart';
import 'package:boyuzatma_app/gokyuzu/baslangic/ortak.dart';
import 'package:boyuzatma_app/gokyuzu/baslangic/sayfa_boy_direk.dart';
import 'package:boyuzatma_app/gokyuzu/parcalar.dart';
import 'package:boyuzatma_app/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'cekim.dart';

const se = (Size(375, 667), EdgeInsets.only(top: 20));
const kucuk = (Size(360, 800), EdgeInsets.only(top: 24, bottom: 24));
const tablet = (Size(820, 1180), EdgeInsets.only(top: 24, bottom: 20));

extension on Cekim {
  AppLocalizations get l =>
      AppLocalizations.of(t.element(find.byType(BaslangicEkrani)))!;

  Soru get soru =>
      Soru.values[t
          .widget<PageView>(find.byType(PageView))
          .controller!
          .page!
          .round()];

  /// Akışın durumu: cetvel onu dışarıdan alıyor.
  BaslangicDurum get d => t.widget<SoruCetveli>(find.byType(SoruCetveli)).d;

  Finder get devam => find.byKey(const ValueKey('baslangic-devam'));
  Finder get alet => find.byType(BoyAleti);
  Future<void> ileri() => bas(devam);

  Future<void> yaziyaBas(String s) async {
    final f = find.text(s).last;
    if (find
        .ancestor(of: f, matching: find.byType(SingleChildScrollView))
        .evaluate()
        .isNotEmpty) {
      await t.ensureVisible(f);
      await t.pump();
    }
    await bas(f);
  }

  /// Boy ve kiloya kadar en kısa yol. [yil]: doğum yılı çarkında kaç satır.
  Future<void> boyaGit({int yil = 0}) async {
    while (soru != Soru.birthDate) {
      await ileri();
    }
    if (yil != 0) d.dogumSec(d.dogum.year + yil, d.dogum.month);
    await ileri();
    await yaziyaBas(l.obWhySports);
    await ileri();
    await yaziyaBas(l.obTriedFirst);
    await ileri();
    expect(soru, Soru.heightWeight);
  }

  /// Direğin çizdiği boy; cevapla aynı olmalı.
  double get cizilen =>
      ((t
                          .widgetList<CustomPaint>(
                            find.descendant(
                              of: alet,
                              matching: find.byType(CustomPaint),
                            ),
                          )
                          .first
                          .painter!
                      as dynamic)
                  .c
              as AnimationController)
          .value;

  /// Direği [dy] kadar sürükler (parmak durup bırakır, savrulma yok).
  Future<void> direk(double dy) =>
      _cek(t.getTopLeft(alet) + Offset(40, t.getSize(alet).height * .72), dy);

  Future<void> _cek(Offset yer, double dy) async {
    final g = await t.startGesture(yer);
    await g.moveBy(Offset(0, dy.sign * 20));
    await t.pump(const Duration(milliseconds: 16));
    for (var i = 0; i < 10; i++) {
      await g.moveBy(Offset(0, dy / 10));
      await t.pump(const Duration(milliseconds: 16));
    }
    await t.pump(const Duration(milliseconds: 200));
    await g.up();
    await bekle(kez: 3);
  }
}

void main() {
  setUpAll(cekimHazirla);

  testWidgets('aletler cevabı değiştirir, profil doğru yazılır', (t) async {
    final c = await Cekim.kur(t, dolu: false);
    await c.boyaGit();
    final d = c.d, l = c.l;

    d.boySec(176);
    await c.bekle(kez: 3);
    expect(c.cizilen, 176);
    d.boySec(170);
    await c.bekle(kez: 3);

    // Boy: direk aşağı çekilince artar, kol yukarı kalkınca artar.
    expect(d.boy, 170);
    await c.direk(54);
    expect(d.boy, greaterThan(173));
    var once = d.boy;
    final a = t.getRect(c.alet);
    await c._cek(Offset(a.right - 60, a.bottom - 40), 45);
    expect(d.boy, lessThan(once));
    // Direğe dokununca oraya gider.
    once = d.boy;
    await t.tapAt(a.topLeft + Offset(40, a.height * .75));
    await c.bekle(kez: 3);
    expect(d.boy, lessThan(once - 5));
    d.boySec(170);
    await c.bekle(kez: 3);

    // Kilo ve birimler.
    await t.drag(find.byType(SayiCetveli), const Offset(-60, 0));
    await c.bekle(kez: 3);
    expect(d.kilo, greaterThan(66));
    d.kiloSec(65);
    await c.yaziyaBas(l.imperialShort);
    expect(d.inc, isTrue);
    expect(find.text('143\u00A0lb', findRichText: true), findsOneWidget);
    await c.direk(23);
    expect(d.boyInc, 68);
    expect(d.boy, 173);
    await c.yaziyaBas(l.metricShort);
    expect(d.boy, 173);
    await c.ileri();

    // Anne baba: düğme, sürükleme, bilmiyorum, dokununca geri gelme.
    expect(c.soru, Soru.parents);
    await c.bas(find.bySemanticsLabel(RegExp('^Artır')).first);
    expect(d.anne, 163);
    await c.bas(find.bySemanticsLabel(RegExp('^Azalt')).last);
    expect(d.baba, 174);
    final ek = t.getSize(find.byType(PageView));
    final orta = t.getRect(find.byType(ArtiEksi).last);
    await c._cek(Offset(orta.center.dx, orta.top - 60), -40);
    expect(d.baba, greaterThan(178));
    await c.bas(find.byKey(const ValueKey('ebeveyn-bilinmiyor-baba')));
    expect(d.babaBilinmiyor, isTrue);
    expect(find.text(l.obParentUnknownHint), findsOneWidget);
    final son = d.baba;
    await t.tapAt(
      Offset(ek.width * .76, t.getRect(find.byType(ArtiEksi).last).top - 60),
    );
    await c.bekle(kez: 3);
    expect(d.babaBilinmiyor, isFalse);
    expect(d.baba, son);
    await c.bas(find.byKey(const ValueKey('ebeveyn-bilinmiyor-anne')));
    await c.ileri();

    // Köken: bilinmeyen ebeveyn varken gerekçesi değişir.
    expect(c.soru, Soru.ethnicity);
    expect(find.text(l.obEthnicityWhy), findsOneWidget);
    await c.ileri();
    expect(c.soru, Soru.ethnicity);
    await c.yaziyaBas(l.asian);
    expect(d.kokenKarsiligi, isNotNull);
    expect(find.text(d.kokenKarsiligi!), findsOneWidget);
    await c.ileri();

    // Ayakkabı.
    expect(c.soru, Soru.footSize);
    expect(d.ayakEuNo, 41);
    await t.drag(find.byType(SayiCetveli), const Offset(-108, 0));
    await c.bekle(kez: 3);
    expect(d.ayakEuNo, greaterThan(42));
    d.ayakSec(43);
    await c.bas(find.text('US'));
    expect(d.ayakUs, 10.5);
    expect(d.ayakEu, isFalse);
    await c.bas(find.text('EU'));
    await c.ileri();

    // Geçmiş boylar: 16, 15, ... 10.
    expect(c.soru, Soru.pastHeights);
    expect(d.yaslar, [16, 15, 14, 13, 12, 11, 10]);
    expect(find.byKey(const ValueKey('gecmis-onceki')), findsNothing);
    // Ellenmeden geçilen yaşta direk yeni yaşın boyuna kayar.
    await c.bas(find.byKey(const ValueKey('gecmis-yas-12')));
    expect(c.cizilen, d.gecmisBoy);
    await c.bas(find.byKey(const ValueKey('gecmis-yas-16')));
    expect(c.cizilen, d.gecmisBoy);
    await c.direk(-27);
    final on6 = d.gecmis[16]!;
    await c.bas(find.byKey(const ValueKey('gecmis-ileri')));
    expect(d.gecmisYas, 15);
    expect(find.text(l.obHowTallAtAge('15')), findsOneWidget);
    await c.bas(find.byKey(const ValueKey('gecmis-atla')));
    expect(d.gecmis.containsKey(15), isTrue);
    expect(d.gecmis[15], isNull);
    await c.bas(find.byKey(const ValueKey('gecmis-onceki')));
    expect(d.gecmisYas, 15);
    await c.bas(find.byKey(const ValueKey('gecmis-yas-13')));
    expect(d.gecmisYas, 13);
    for (var i = 0; i < 3; i++) {
      await c.bas(find.byKey(const ValueKey('gecmis-ileri')));
    }
    expect(d.gecmisYas, 10);
    expect(
      find.descendant(
        of: find.byKey(const ValueKey('gecmis-ileri')),
        matching: find.text(l.continueBtn),
      ),
      findsOneWidget,
    );
    await c.bas(find.byKey(const ValueKey('gecmis-ileri')));

    // Hayaldeki boy.
    expect(c.soru, Soru.dreamHeight);
    expect(find.text(l.obDreamDelta('10\u00A0cm')), findsOneWidget);
    await c.direk(45);
    expect(d.hayalBoy, greaterThan(186));
    await c.yaziyaBas(l.imperialShort);
    expect(d.hayalInc, isTrue);
    expect(d.inc, isFalse);
    d.hayalSec(172);
    await c.bekle(kez: 3);
    expect(find.text(l.dreamHeightLabel), findsOneWidget);
    await c.ileri();
    expect(c.soru, Soru.goalDays);

    final p = d.taslakProfil();
    expect(p.currentHeight, 173);
    expect(p.fatherHeight, son);
    expect(p.motherHeightUnknown, isTrue);
    expect(p.ethnicity, 'asian');
    expect(d.gecmis[16], on6);
    expect(d.gecmis[14], isNull);
    await c.bitir();
  });

  testWidgets('tümünü atla ve 10 yaş altı', (t) async {
    var c = await Cekim.kur(t, dolu: false);
    await c.boyaGit();
    await c.ileri();
    await c.ileri();
    await c.yaziyaBas(c.l.dontWantToAnswer);
    expect(find.text(c.l.obEthReplyNoAnswer), findsOneWidget);
    await c.ileri();
    await c.ileri();
    await c.direk(30);
    await c.yaziyaBas(c.l.obSkipAll);
    expect(c.soru, Soru.dreamHeight);
    expect(c.d.gecmis, isEmpty);
    await c.bitir();

    c = await Cekim.kur(t, dolu: false);
    await c.boyaGit(yil: 7);
    await c.ileri();
    await c.ileri();
    await c.yaziyaBas(c.l.asian);
    await c.ileri();
    await c.ileri();
    expect(c.soru, Soru.dreamHeight);
    await c.bitir();
  });

  testWidgets('uç değerler ve hareket azaltma', (t) async {
    t.platformDispatcher.accessibilityFeaturesTestValue =
        const FakeAccessibilityFeatures(disableAnimations: true);
    addTearDown(t.platformDispatcher.clearAccessibilityFeaturesTestValue);
    final c = await Cekim.kur(t, dolu: false, cihaz: a06);
    await c.boyaGit();
    final d = c.d;
    d
      ..incSec(true)
      ..kiloLbSec(66);
    await c.bekle(kez: 2);
    // En küçük kilonun altına inmez, cetvel de sayıyla aynı yerde kalır.
    await t.drag(find.byType(SayiCetveli), const Offset(200, 0));
    await c.bekle(kez: 2);
    expect(d.kiloLb, 66);
    d.incSec(false);
    for (final b in [kBoyCm.$1, kBoyCm.$2]) {
      d.boySec(b);
      await c.bekle(kez: 2);
      await c.direk(b == kBoyCm.$1 ? -200 : 200);
      expect(d.boy, b);
      await c.cek('uc-1-boy-$b');
    }
    d
      ..boySec(205)
      ..hayalSec(170);
    await c.ileri();
    d
      ..ebeveynSec(baba: true, cm: 220)
      ..ebeveynSec(baba: false, cm: 131);
    await c.bekle(kez: 2);
    await c.cek('uc-2-aile');
    await c.ileri();
    await c.yaziyaBas(c.l.asian);
    await c.ileri();
    d.ayakSec(56);
    await c.bekle(kez: 2);
    await c.cek('uc-4-ayak-56');
    d.ayakSec(36);
    await c.bekle(kez: 2);
    await c.cek('uc-4-ayak-36');
    // US'ye geçince en küçük numara gösterilir, cevap değişmez.
    d.ayakBirimSec(false);
    await c.bekle(kez: 2);
    expect(d.ayakUs, 3.5);
    await c.ileri();
    d.yaslariAtla();
    await c.bekle(kez: 2);
    await c.cek('uc-6-hayal-kisa');
    d
      ..boySec(140)
      ..hayalSec(200);
    await c.bekle(kez: 2);
    expect(c.cizilen, 200);
    await c.cek('uc-6-hayal-uzak');
    await c.bitir();
  });

  /// Altı sayfayı gezip kare alır.
  Future<void> gez(
    WidgetTester t,
    String on, {
    required (Size, EdgeInsets) cihaz,
    Locale dil = const Locale('tr'),
    bool inc = false,
    bool cok = false,
    int yil = 0,
    int? boy,
  }) async {
    final c = await Cekim.kur(
      t,
      dolu: false,
      cihaz: cihaz,
      dil: dil,
      hazirla: (p) async => p.setUseImperial(inc),
    );
    await c.boyaGit(yil: yil);
    final d = c.d;
    if (boy != null) d.boySec(boy);
    await c.bekle(kez: 3);
    await c.cek('$on-1-boy');
    await c.ileri();
    await c.cek('$on-2-aile');
    if (cok) {
      await c.bas(find.byKey(const ValueKey('ebeveyn-bilinmiyor-baba')));
      await c.cek('$on-2-aile-b');
      d.ebeveynBilinmiyor(baba: true, v: false);
    }
    await c.ileri();
    await c.yaziyaBas(c.l.whiteCaucasian);
    await c.cek('$on-3-koken');
    await c.ileri();
    await c.cek('$on-4-ayak');
    if (cok) {
      d
        ..ayakSec(47)
        ..ayakBirimSec(false);
      await c.bekle();
      await c.cek('$on-4-ayak-b');
      d
        ..ayakBirimSec(true)
        ..ayakSec(41);
    }
    await c.ileri();
    await c.cek('$on-5-gecmis');
    if (cok) {
      for (final v in [166.0, 159.0, null, 146.0]) {
        if (v == null) {
          await c.bas(find.byKey(const ValueKey('gecmis-atla')));
        } else {
          d.gecmisSec(v);
          await c.bas(find.byKey(const ValueKey('gecmis-ileri')));
        }
      }
      d.gecmisSec(141);
      await c.bekle(kez: 3);
      await c.cek('$on-5-gecmis-b');
    }
    d.yaslariAtla();
    await c.bekle();
    await c.cek('$on-6-hayal');
    if (cok) {
      d.hayalSec(190);
      await c.bekle(kez: 3);
      await c.cek('$on-6-hayal-b');
      d.hayalSec(d.boy + 3);
      await c.bekle(kez: 3);
      await c.cek('$on-6-hayal-c');
    }
    await c.bitir();
  }

  testWidgets(
    'kare iphone',
    (t) => gez(t, 'boy-iphone', cihaz: iphone, cok: true),
  );
  testWidgets(
    'kare küçük kardeş',
    (t) => gez(t, 'boy-kucuk', cihaz: iphone, yil: 5, boy: 138),
  );
  testWidgets('kare a06', (t) => gez(t, 'boy-a06', cihaz: a06, yil: -14));
  testWidgets('kare se', (t) => gez(t, 'boy-se', cihaz: se, cok: true));
  testWidgets(
    'kare de',
    (t) => gez(t, 'boy-de', cihaz: kucuk, dil: const Locale('de'), cok: true),
  );
  testWidgets(
    'kare en',
    (t) => gez(
      t,
      'boy-en',
      cihaz: iphone,
      dil: const Locale('en'),
      inc: true,
      cok: true,
    ),
  );
  testWidgets(
    'kare ar',
    (t) => gez(t, 'boy-ar', cihaz: a06, dil: const Locale('ar')),
  );
  testWidgets(
    'kare tablet',
    (t) => gez(t, 'boy-tablet', cihaz: tablet, yil: 5, boy: 138),
  );
  testWidgets('kare büyük yazı', (t) async {
    t.platformDispatcher.textScaleFactorTestValue = 1.3;
    addTearDown(t.platformDispatcher.clearTextScaleFactorTestValue);
    await gez(t, 'boy-buyuk', cihaz: kucuk, cok: true);
  });
}
