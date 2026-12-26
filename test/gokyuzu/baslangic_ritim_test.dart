// Başlangıç soruları: hedef süre, antrenman, uyku, yatış, antrenman saati,
// öğünler, protein, kalori. Kareler ve her aletin yazdığı değer.
import 'package:boyuzatma_app/gokyuzu/baslangic/akis.dart';
import 'package:boyuzatma_app/gokyuzu/baslangic/durum.dart';
import 'package:boyuzatma_app/gokyuzu/baslangic/ortak.dart';
import 'package:boyuzatma_app/gokyuzu/baslangic/sayfa_ritim_saat.dart';
import 'package:boyuzatma_app/gokyuzu/parcalar.dart';
import 'package:boyuzatma_app/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'cekim.dart';

const se = (Size(375, 667), EdgeInsets.only(top: 20));
const kucuk = (Size(360, 800), EdgeInsets.only(top: 24, bottom: 24));
const tablet = (Size(820, 1180), EdgeInsets.only(top: 24, bottom: 20));

extension on Cekim {
  BaslangicDurum get d => t.widget<SoruCetveli>(find.byType(SoruCetveli)).d;
  AppLocalizations get l => d.l;
  Finder get devam => find.byKey(const ValueKey('baslangic-devam'));
  bool get devamAcik => t.widget<AnaDugme>(devam).dokun != null;
  Future<void> ileri() => bas(devam);

  /// Akışı kendi kapısından yürütür; başka grupların cevaplarını doldurur.
  Future<void> git(Soru s) async {
    while (d.soru != s) {
      switch (d.soru) {
        case Soru.whyTaller:
          d.nedenSec('sports');
        case Soru.triedApps:
          d.denenenSec('stopped');
        case Soru.ethnicity:
          d.kokenSec('white');
        case Soru.goalDays:
          if (d.hedefGun.isEmpty) d.hedefGunSec('180');
        case Soru.blockers:
          d.engelSec('forget');
        case Soru.workout:
          if (d.antrenman.isEmpty) d.antrenmanSec('3-5');
        default:
      }
      await t.pump();
      d.ileri();
      await t.pump(const Duration(milliseconds: 100));
      await t.pump(const Duration(milliseconds: 500));
      await t.pump(const Duration(milliseconds: 100));
    }
    await bekle();
  }

  Future<void> yaziyaBas(String s) async {
    final f = find.text(s).last;
    await t.ensureVisible(f);
    await t.pump();
    await bas(f);
  }

  Future<void> cekEt(Finder f, Offset o) async {
    await t.timedDrag(f, o, const Duration(milliseconds: 500));
    await bekle(kez: 4);
  }
}

void main() {
  setUpAll(cekimHazirla);

  testWidgets('her alet kendi değerini yazar', (t) async {
    final c = await Cekim.kur(t, dolu: false);
    await c.git(Soru.goalDays);
    final d = c.d, l = c.l;

    // Hedef süre: seçmeden geçilmez.
    expect(c.devamAcik, isFalse);
    for (final (ad, id, soz) in [
      (l.obGoalDaysN(90), '90', l.obReplyGoal90),
      (l.obGoalDaysN(120), '120', l.obReplyGoal120),
      (l.obGoalDaysN(180), '180', l.obReplyGoal180),
      (l.obGoalYear, '365', l.obReplyGoal365),
      (l.obGoalOpen, 'open', l.obReplyGoalOpen),
    ]) {
      await c.yaziyaBas(ad);
      expect(d.hedefGun, id);
      expect(find.text(soz), findsOneWidget);
    }
    await c.ileri();
    await c.git(Soru.workout);

    expect(c.devamAcik, isFalse);
    for (final (ad, soz) in [
      ('0-2', l.obReplyWorkoutLow),
      ('3-5', l.obReplyWorkoutMid),
      ('6+', l.obReplyWorkoutHigh),
    ]) {
      await c.yaziyaBas(ad);
      expect(d.antrenman, ad);
      expect(find.text(soz), findsOneWidget);
    }
    await c.ileri();
    expect(d.soru, Soru.sleep);

    // Uyku: tuş, ucu çekme, dokunma, iki sınır.
    expect(d.uyku, 7.5);
    final arti = find.bySemanticsLabel('Artır'),
        eksi = find.bySemanticsLabel('Azalt');
    await c.bas(arti);
    expect(d.uyku, 8);
    final gece = find.descendant(
      of: find.byType(UykuSayfasi),
      matching: find.byWidgetPredicate(
        (w) => w is GestureDetector && w.onTapUp != null && w.onTap == null,
      ),
    );
    await c.cekEt(gece.last, const Offset(76, 0));
    expect(d.uyku, greaterThan(9));
    expect(d.uyku, lessThan(11));
    await c.cekEt(gece.last, const Offset(300, 0));
    expect(d.uyku, 12);
    final kutu = t.getRect(gece.last);
    await t.tapAt(kutu.centerLeft + Offset(kutu.width * 6 / 12.5, 0));
    await c.bekle();
    expect(d.uyku, 6);
    // Uç da sayıyla birlikte oraya gitti.
    final dynamic boya = t
        .widget<CustomPaint>(
          find.descendant(of: gece.last, matching: find.byType(CustomPaint)),
        )
        .painter;
    expect(boya.c.value, closeTo(6, .01));
    // Basılı tutunca en aza kadar iner, orada durur.
    final g = await t.startGesture(t.getCenter(eksi));
    await t.pump(const Duration(milliseconds: 600));
    for (var i = 0; i < 20; i++) {
      await t.pump(const Duration(milliseconds: 170));
    }
    await g.up();
    await c.bekle();
    expect(d.uyku, 4);
    d.uykuSec(8);
    await c.ileri();

    // Yatış.
    expect(d.soru, Soru.bedtime);
    expect(d.yatisDk, 23 * 60);
    await c.bas(arti);
    expect(d.yatisDk, 23 * 60 + 5);
    await c.bas(eksi);
    await c.cekEt(find.byType(GunSeridi), const Offset(-60, 0));
    expect(d.yatisDk % 5, 0);
    expect(d.yatisDk, isNot(23 * 60));
    // Gece yarısını geçince saat başa döner.
    d.yatisSec(23 * 60 + 55);
    await c.bekle();
    await c.bas(arti);
    expect(d.yatisDk, 0);
    expect(find.text('00:00'), findsOneWidget);
    d.yatisSec(23 * 60);
    await c.yaziyaBas(l.obBedtimeUnknown);
    expect(d.yatisBilinmiyor, isTrue);
    expect(find.text(l.obUnknownPlanned), findsOneWidget);
    // Şeride dokununca cevap kişiye döner.
    await c.bas(find.byType(GunSeridi));
    expect(d.yatisBilinmiyor, isFalse);
    expect(find.text(l.obUnknownPlanned), findsNothing);
    // Şerit akarken "Bilmiyorum" denirse işaret kalır, saat yazılmaz.
    await t.fling(find.byType(GunSeridi), const Offset(-160, 0), 1600);
    await t.pump(const Duration(milliseconds: 60));
    await t.tap(find.text(l.obBedtimeUnknown));
    for (var i = 0; i < 40; i++) {
      await t.pump(const Duration(milliseconds: 50));
    }
    expect(d.yatisBilinmiyor, isTrue);

    await c.git(Soru.workoutTime);
    expect(d.antrenmanDk, 18 * 60);
    await c.cekEt(find.byType(GunSeridi), const Offset(150, 0));
    expect(d.antrenmanDk, lessThan(17 * 60));
    await c.yaziyaBas(l.obWorkoutTimeUnknown);
    expect(d.antrenmanSaatiBilinmiyor, isTrue);
    await c.bas(arti);
    expect(d.antrenmanSaatiBilinmiyor, isFalse);
    await c.ileri();

    // Öğünler.
    expect(d.soru, Soru.meals);
    for (final n in kOgunSaatleri.keys) {
      await c.bas(find.byKey(ValueKey('ogun-sayisi-$n')));
      expect(d.ogunler, kOgunSaatleri[n]);
      expect(find.text(l.obMealLabel('$n')), findsOneWidget);
    }
    await c.bas(find.byKey(const ValueKey('ogun-sayisi-3')));
    await c.bas(find.byKey(const ValueKey('ogun-1')));
    expect(find.text(l.save), findsOneWidget);
    await c.cek('ritim-ogun-yaprak');
    for (var i = 0; i < 6; i++) {
      await c.bas(arti.last);
    }
    await c.bas(find.text(l.save));
    expect(d.ogunler, ['08:00', '13:30', '19:00']);
    // Tabağa dokununca aynı yaprak; son öğün en başa alınınca sıra değişir.
    await c.bas(find.byKey(const ValueKey('tabak-2')));
    expect(find.text(l.save), findsOneWidget);
    await c.cekEt(find.byType(GunSeridi).last, const Offset(300, 0));
    await c.cekEt(find.byType(GunSeridi).last, const Offset(300, 0));
    await c.cekEt(find.byType(GunSeridi).last, const Offset(300, 0));
    await c.bas(find.text(l.save));
    expect(d.ogunler, [...d.ogunler]..sort());
    expect(d.ogunler, contains('13:30'));
    await c.yaziyaBas(l.obMealsUnknown);
    expect(d.ogunBilinmiyor, isTrue);
    expect(find.text(l.obMealsUnknownReply), findsOneWidget);
    expect(find.byKey(const ValueKey('ogun-0')), findsNothing);
    expect(find.byKey(const ValueKey('tabak-0')), findsNothing);
    // Saatler gizliyken sayı yine değişir.
    await c.bas(find.byKey(const ValueKey('ogun-sayisi-4')));
    expect(d.ogunler.length, 4);
    await c.ileri();

    // Protein: elle söylenmezse 0 kalır.
    expect(d.soru, Soru.protein);
    expect(d.protein, 0);
    await c.cekEt(find.byType(SayiCetveli), const Offset(-60, 0));
    expect(d.protein, greaterThan(90));
    await c.yaziyaBas(l.obNotSure);
    expect(d.proteinBilinmiyor, isTrue);
    expect(find.text(l.obReplyWeCalc), findsOneWidget);
    await c.cekEt(find.byType(SayiCetveli), const Offset(40, 0));
    expect(d.proteinBilinmiyor, isFalse);
    await c.ileri();

    expect(d.soru, Soru.calories);
    expect(d.kalori, 0);
    await c.cekEt(find.byType(SayiCetveli), const Offset(-60, 0));
    expect(d.kalori, greaterThan(2200));
    expect(d.kalori % 50, 0);
    await c.yaziyaBas(l.obNotSure);
    expect(d.kaloriBilinmiyor, isTrue);
    expect(find.text(l.obReplyWeCalc), findsOneWidget);
    await c.ileri();
    expect(d.soru, Soru.firstWhenTaller);
    await c.bitir();
  });

  /// Sekiz sayfanın kareleri; [cok] ikinci hallerini de çeker.
  Future<void> gez(
    WidgetTester t,
    String on, {
    required (Size, EdgeInsets) cihaz,
    Locale dil = const Locale('tr'),
    bool cok = false,
  }) async {
    final c = await Cekim.kur(t, dolu: false, cihaz: cihaz, dil: dil);
    await c.git(Soru.goalDays);
    final d = c.d;
    Future<void> cek(String ad) async {
      await c.bekle();
      await c.cek('$on-$ad');
    }

    await cek('1-hedef');
    d.hedefGunSec('120');
    await cek('1-hedef-b');
    if (cok) {
      d.hedefGunSec('open');
      await cek('1-hedef-c');
    }
    await c.git(Soru.workout);
    await cek('2-siklik');
    d.antrenmanSec('3-5');
    await cek('2-siklik-b');
    await c.git(Soru.sleep);
    await cek('3-uyku');
    if (cok) {
      d.uykuSec(12);
      await cek('3-uyku-b');
      d.uykuSec(4);
      await cek('3-uyku-c');
      d.uykuSec(7.5);
    }
    await c.git(Soru.bedtime);
    await cek('4-yatis');
    if (cok) {
      d.yatisBilinmiyorSec(true);
      await cek('4-yatis-b');
      d.yatisSec(75);
      await cek('4-yatis-c');
      d.yatisSec(1380);
    }
    await c.git(Soru.workoutTime);
    await cek('5-antrenman');
    if (cok) {
      d.antrenmanSaatiSec(8 * 60);
      await cek('5-antrenman-b');
      d.antrenmanSaatiSec(22 * 60);
      await cek('5-antrenman-c');
      d.antrenmanSaatiBilinmiyorSec(true);
      await cek('5-antrenman-d');
    }
    await c.git(Soru.meals);
    await cek('6-ogun');
    if (cok) {
      d.ogunSayisiSec(6);
      await cek('6-ogun-b');
      d.ogunBilinmiyorSec(true);
      await cek('6-ogun-c');
      d
        ..ogunBilinmiyorSec(false)
        ..ogunSayisiSec(3);
    }
    await c.git(Soru.protein);
    await cek('7-protein');
    if (cok) {
      d.proteinSec(250);
      await cek('7-protein-b');
      d.proteinBilinmiyorSec(true);
      await cek('7-protein-c');
    }
    await c.git(Soru.calories);
    await cek('8-kalori');
    if (cok) {
      d
        ..kaloriSec(4000)
        ..ogunSayisiSec(6);
      await cek('8-kalori-b');
      d.kaloriBilinmiyorSec(true);
      await cek('8-kalori-c');
    }
    await c.bitir();
  }

  testWidgets(
    'kare iphone',
    (t) => gez(t, 'ritim-iphone', cihaz: iphone, cok: true),
  );
  testWidgets('kare a06', (t) => gez(t, 'ritim-a06', cihaz: a06));
  testWidgets('kare se', (t) => gez(t, 'ritim-se', cihaz: se, cok: true));
  testWidgets(
    'kare de',
    (t) => gez(t, 'ritim-de', cihaz: kucuk, dil: const Locale('de')),
  );
  testWidgets(
    'kare en',
    (t) => gez(t, 'ritim-en', cihaz: iphone, dil: const Locale('en')),
  );
  testWidgets(
    'kare ar',
    (t) => gez(t, 'ritim-ar', cihaz: a06, dil: const Locale('ar')),
  );
  testWidgets('kare tablet', (t) => gez(t, 'ritim-tablet', cihaz: tablet));
  testWidgets('kare büyük yazı', (t) async {
    t.platformDispatcher.textScaleFactorTestValue = 1.3;
    addTearDown(t.platformDispatcher.clearTextScaleFactorTestValue);
    await gez(t, 'ritim-buyuk', cihaz: kucuk);
  });

  testWidgets('canlanma kapalıyken', (t) async {
    t.platformDispatcher.accessibilityFeaturesTestValue =
        const FakeAccessibilityFeatures(disableAnimations: true);
    addTearDown(t.platformDispatcher.clearAccessibilityFeaturesTestValue);
    await gez(t, 'ritim-durgun', cihaz: a06);
  });
}
