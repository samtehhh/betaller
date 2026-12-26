// Başlangıç soruları: neden, plan, gün, puan, hatırlatma sayfaları,
// hesaplama ve sonuç ekranı.
import 'package:boyuzatma_app/gokyuzu/baslangic/akis.dart';
import 'package:boyuzatma_app/gokyuzu/baslangic/durum.dart';
import 'package:boyuzatma_app/gokyuzu/baslangic/sayfa_neden_gun.dart';
import 'package:boyuzatma_app/gokyuzu/baslangic/sayfa_neden_puan.dart';
import 'package:boyuzatma_app/gokyuzu/baslangic/sonuc.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/paywall.dart';
import 'package:boyuzatma_app/gokyuzu/kabuk.dart';
import 'package:boyuzatma_app/gokyuzu/parcalar.dart';
import 'package:boyuzatma_app/l10n/app_localizations.dart';
import 'package:boyuzatma_app/widgets/height_silhouette.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'cekim.dart';

const se = (Size(375, 667), EdgeInsets.only(top: 20));
const kucuk = (Size(360, 800), EdgeInsets.only(top: 24, bottom: 24));

final _devam = find.byKey(const ValueKey('baslangic-devam'));

extension on Cekim {
  BaslangicDurum get d => t.widget<SoruCetveli>(find.byType(SoruCetveli)).d;
  AppLocalizations get l =>
      AppLocalizations.of(t.element(find.byType(Scaffold).last))!;
  bool get devamAcik => t.widget<AnaDugme>(_devam).dokun != null;

  /// Soruları canlanmasız geçip [s] sorusunda durur.
  Future<void> git(Soru s) async {
    t.platformDispatcher.accessibilityFeaturesTestValue =
        const FakeAccessibilityFeatures(disableAnimations: true);
    await t.pump();
    while (d.soru.index < s.index - 1) {
      d.ileri();
      await t.pump();
    }
    t.platformDispatcher.clearAccessibilityFeaturesTestValue();
    await t.pump();
    d.ileri();
    await bekle(kez: 3);
    expect(d.soru, s);
  }

  Future<void> yaziyaBas(String s) async {
    final f = find.text(s).last;
    await t.ensureVisible(f);
    await t.pump();
    await bas(f);
  }

  void cevapla({bool bilmiyor = false}) {
    if (!bilmiyor) {
      d.adDenetci.text = 'Kerem';
      d.dogumSec(DateTime.now().year - 16, 3);
    }
    d
      ..nedenSec('sports')
      ..nedenSec('confidence')
      ..denenenSec('stopped')
      ..engelSec('forget')
      ..engelSec('meals')
      ..engelSec('bedtime')
      ..antrenmanSec('3-5')
      ..hedefGunSec('365')
      ..kokenSec('white')
      ..ilkIsSec('team')
      ..yatisBilinmiyorSec(bilmiyor)
      ..antrenmanSaatiBilinmiyorSec(bilmiyor)
      ..ogunBilinmiyorSec(bilmiyor)
      ..ebeveynBilinmiyor(baba: true, v: bilmiyor)
      ..ebeveynBilinmiyor(baba: false, v: bilmiyor);
  }

  /// Hatırlatma sayfasından sonuç ekranına.
  Future<void> sonuca() async {
    d.bildirimiGec();
    for (var i = 0; i < 24; i++) {
      await t.pump(const Duration(milliseconds: 400));
    }
    await bekle(kez: 8);
    expect(find.byType(SonucEkrani), findsOneWidget);
  }

  Finder get kayan => find
      .descendant(
        of: find.byType(SonucEkrani),
        matching: find.byType(SingleChildScrollView),
      )
      .first;
}

/// Ekrandaki bütün yazılar, tek metin.
String yazilar(WidgetTester t) => [
  for (final w in t.widgetList<RichText>(find.byType(RichText)))
    w.text.toPlainText(),
  for (final w in t.widgetList<CensoredText>(find.byType(CensoredText))) w.text,
].join('\n');

void main() {
  setUpAll(cekimHazirla);

  /// Sekiz sayfa, hesaplama ve sonuç; her birinden kare.
  Future<void> gez(
    WidgetTester t,
    String on, {
    required (Size, EdgeInsets) cihaz,
    Locale dil = const Locale('tr'),
    bool inc = false,
    bool cok = false,
    bool pro = false,
    bool bilmiyor = false,
  }) async {
    addTearDown(t.platformDispatcher.clearAccessibilityFeaturesTestValue);
    final c = await Cekim.kur(
      t,
      dolu: false,
      pro: pro,
      cihaz: cihaz,
      dil: dil,
      hazirla: (p) async => p.setUseImperial(inc),
    );
    if (cok) {
      await c.git(Soru.whyTaller);
      await c.cek('$on-1-neden-bos');
      await c.git(Soru.triedApps);
      await c.cek('$on-2-denenen-bos');
      // Baştan başlamadan cevaplar doldurulur, geri gelinir.
      c.cevapla(bilmiyor: bilmiyor);
      c.d.geri();
      await c.bekle(kez: 3);
    } else {
      c.cevapla(bilmiyor: bilmiyor);
      await c.git(Soru.whyTaller);
    }
    await c.cek('$on-1-neden');
    await c.kaydir(500, icinde: find.byType(SingleChildScrollView).last);
    await c.cek('$on-1-neden-b');
    await c.git(Soru.triedApps);
    await c.cek('$on-2-denenen');
    await c.git(Soru.blockers);
    await c.cek('$on-3-engel');
    await c.git(Soru.dayPreview);
    await c.cek('$on-4-gun');
    if (find.byType(SingleChildScrollView).evaluate().isNotEmpty) {
      await c.kaydir(500, icinde: find.byType(SingleChildScrollView).last);
      await c.cek('$on-4-gun-b');
    }
    await c.git(Soru.rate);
    await c.cek('$on-5-puan-a');
    await t.pump(const Duration(milliseconds: 4200));
    await c.bekle(kez: 3);
    await c.cek('$on-5-puan');
    await c.git(Soru.firstWhenTaller);
    await c.cek('$on-6-ilkis');
    await c.git(Soru.builtForYou);
    await c.cek('$on-7-plan');
    if (find.byType(SingleChildScrollView).evaluate().isNotEmpty) {
      await c.kaydir(500, icinde: find.byType(SingleChildScrollView).last);
      await c.cek('$on-7-plan-b');
    }
    await c.git(Soru.notifications);
    await c.cek('$on-8-bildirim');
    c.d.bildirimiGec();
    await t.pump();
    for (var i = 0; i < 17; i++) {
      await t.pump(const Duration(milliseconds: 100));
    }
    await c.cek('$on-9-analiz-a');
    for (var i = 0; i < 26; i++) {
      await t.pump(const Duration(milliseconds: 100));
    }
    await c.cek('$on-9-analiz-b');
    for (var i = 0; i < 26; i++) {
      await t.pump(const Duration(milliseconds: 100));
    }
    await c.cek('$on-9-analiz-c');
    await t.pump(const Duration(milliseconds: 500));
    await c.bekle(kez: 8);
    expect(find.byType(SonucEkrani), findsOneWidget);
    await c.cek('$on-10-sonuc');
    final ekran = cihaz.$1.height;
    await c.kaydir(ekran * .55, icinde: c.kayan);
    await c.cek('$on-10-sonuc-b');
    await c.kaydir(ekran * .55, icinde: c.kayan);
    await c.cek('$on-10-sonuc-c');
    await c.kaydir(ekran, icinde: c.kayan);
    await c.cek('$on-10-sonuc-d');
    await c.bitir();
  }

  testWidgets(
    'kare iphone',
    (t) => gez(t, 'neden-iphone', cihaz: iphone, cok: true),
  );
  testWidgets('kare a06', (t) => gez(t, 'neden-a06', cihaz: a06, pro: true));
  testWidgets('kare se', (t) => gez(t, 'neden-se', cihaz: se));
  testWidgets(
    'kare tablet',
    (t) => gez(
      t,
      'neden-tablet',
      cihaz: const (Size(820, 1180), EdgeInsets.only(top: 24, bottom: 20)),
    ),
  );
  testWidgets(
    'kare de',
    (t) => gez(
      t,
      'neden-de',
      cihaz: kucuk,
      dil: const Locale('de'),
      bilmiyor: true,
    ),
  );
  testWidgets(
    'kare en',
    (t) => gez(
      t,
      'neden-en',
      cihaz: iphone,
      dil: const Locale('en'),
      inc: true,
      pro: true,
    ),
  );
  testWidgets(
    'kare ar',
    (t) => gez(t, 'neden-ar', cihaz: a06, dil: const Locale('ar')),
  );
  testWidgets('kare büyük yazı', (t) async {
    t.platformDispatcher.textScaleFactorTestValue = 1.3;
    addTearDown(t.platformDispatcher.clearTextScaleFactorTestValue);
    await gez(t, 'neden-buyuk', cihaz: kucuk);
  });
  testWidgets('kare büyük yazı de se', (t) async {
    t.platformDispatcher.textScaleFactorTestValue = 1.3;
    addTearDown(t.platformDispatcher.clearTextScaleFactorTestValue);
    await gez(t, 'neden-buyukde', cihaz: se, dil: const Locale('de'));
  });

  testWidgets('seçimler', (t) async {
    addTearDown(t.platformDispatcher.clearAccessibilityFeaturesTestValue);
    final c = await Cekim.kur(t, dolu: false, pro: false);
    final l = c.l;

    // Neden: çok seçilir, sıra korunur, son seçilene karşılık gelir.
    await c.git(Soru.whyTaller);
    expect(c.devamAcik, isFalse);
    for (final s in [
      l.obWhyConfidence,
      l.obWhySports,
      l.obWhyImpression,
      l.obWhyClothes,
      l.obWhyPotential,
    ]) {
      expect(find.text(s), findsWidgets);
    }
    await c.yaziyaBas(l.obWhySports);
    expect(find.text(l.obReplyWhySports), findsOneWidget);
    await c.yaziyaBas(l.obWhyClothes);
    expect(find.text(l.obReplyWhyClothes), findsOneWidget);
    expect(c.d.nedenler, ['sports', 'clothes']);
    await c.yaziyaBas(l.obWhyClothes);
    expect(c.d.nedenler, ['sports']);
    expect(find.text(l.obReplyWhySports), findsOneWidget);
    expect(c.devamAcik, isTrue);
    await c.bas(_devam);

    // Denenen uygulamalar: tek seçim.
    expect(c.d.soru, Soru.triedApps);
    expect(c.devamAcik, isFalse);
    await c.yaziyaBas(l.obTriedStill);
    await c.yaziyaBas(l.obTriedFirst);
    expect(c.d.denenen, 'first');
    expect(find.text(l.obReplyTriedFirst), findsOneWidget);
    expect(find.text(l.obReplyTriedStill), findsNothing);

    await c.git(Soru.blockers);
    expect(c.devamAcik, isFalse);
    await c.yaziyaBas(l.obBlockBedtime);
    await c.yaziyaBas(l.obBlockTime);
    expect(c.d.engeller.length, 2);
    expect(find.text(l.obFixTime), findsOneWidget);

    await c.git(Soru.firstWhenTaller);
    expect(c.devamAcik, isFalse);
    await c.yaziyaBas(l.obFirstWardrobe);
    expect(c.d.ilkIs, 'wardrobe');
    await c.bas(_devam);

    // Sana özel: cevaplar geri gelir.
    expect(c.d.soru, Soru.builtForYou);
    expect(find.text(l.obWhySports), findsWidgets);
    expect(find.text(l.obFirstWardrobe), findsWidgets);
    await c.bitir();
  });

  testWidgets('gün sırayla işaretlenir, puan düğmeleri sonradan gelir', (
    t,
  ) async {
    addTearDown(t.platformDispatcher.clearAccessibilityFeaturesTestValue);
    final c = await Cekim.kur(t, dolu: false, pro: false);
    c.cevapla();
    await c.git(Soru.workout);
    c.d.ileri();
    await c.bekle(kez: 2);
    c.d.ileri();
    await c.bekle(kez: 2);
    c.d.ileri();
    await t.pump();
    await t.pump(const Duration(milliseconds: 500));
    expect(c.d.soru, Soru.dayPreview);
    int tik() => t
        .widgetList<Tik>(
          find.descendant(
            of: find.byType(GunSayfasi),
            matching: find.byType(Tik),
          ),
        )
        .where((w) => w.acik)
        .length;
    expect(tik(), 0);
    await t.pump(const Duration(milliseconds: 900));
    expect(tik(), inInclusiveRange(1, 4));
    await t.pump(const Duration(milliseconds: 2000));
    await t.pump();
    expect(tik(), 5);

    c.d.ileri();
    await t.pump();
    await t.pump(const Duration(milliseconds: 500));
    expect(c.d.soru, Soru.rate);
    final sonra = find.byType(SessizDugme);
    expect(c.d.puanDugmeleri, isFalse);
    // Belirmeden önce basılırsa bir şey olmaz.
    await t.tap(sonra, warnIfMissed: false);
    await t.pump();
    expect(c.d.soru, Soru.rate);
    await t.pump(const Duration(milliseconds: 4200));
    await c.bekle();
    expect(find.text(c.l.obRateCta), findsOneWidget);
    await c.bas(sonra);
    expect(c.d.soru, Soru.workoutTime);
    await c.bitir();
  });

  testWidgets('kilitli sonuç gerçek sayıyı taşımaz, Pro açar', (t) async {
    addTearDown(t.platformDispatcher.clearAccessibilityFeaturesTestValue);
    SonucEkrani.kilitle = true;
    addTearDown(() => SonucEkrani.kilitle = null);
    final c = await Cekim.kur(t, dolu: false, pro: false);
    c.cevapla();
    await c.git(Soru.notifications);
    await c.sonuca();
    final p = c.p, l = c.l;
    // Potansiyel, aralığın uçları ve protein: hiçbiri ağaçta yok.
    final t_ = p.prediction!;
    final gizli = [
      '${p.potentialHeight.round()}',
      // Alt uç bugünkü boya eşitse ekranda zaten açık duran sayıdır.
      if (t_.minHeight.round() != p.latestHeight.round())
        '${t_.minHeight.round()}',
      '${t_.maxHeight.round()}',
      RegExp(r'\d+ g '),
    ];
    for (final s in gizli) {
      expect(yazilar(t), isNot(contains(s)), reason: '$s görünüyor');
    }
    expect(find.text(l.rsUnlock), findsOneWidget);
    expect(find.text(l.rsLockedSubtitle), findsOneWidget);
    expect(p.journeyProgress, 1);

    // Buğulu sayıya dokunmak da Pro sayfasını açar.
    await t.tapAt(const Offset(190, 420));
    await t.pump(const Duration(milliseconds: 3400));
    await c.bekle();
    expect(find.text(l.rsUnlock).hitTestable(), findsNothing);
    p.setPremium(true);
    Navigator.of(t.element(find.byType(ProEkrani))).pop(true);
    await c.bekle(kez: 10);

    // Pro alındı: sonuç açık kaldı, sayı yerinde.
    expect(find.byType(SonucEkrani), findsOneWidget);
    expect(find.byType(Kabuk), findsNothing);
    expect(find.text(l.rsUnlock), findsNothing);
    for (final s in gizli) {
      expect(yazilar(t), contains(s));
    }
    await c.cek('neden-pro-acildi');
    await c.bas(find.text(l.journeyContinue));
    await c.bekle();
    expect(find.byType(Kabuk), findsOneWidget);
    await c.bitir();
  });

  testWidgets('ücretsiz kişide sonuç açık, Pro alınca uygulama gelir', (
    t,
  ) async {
    addTearDown(t.platformDispatcher.clearAccessibilityFeaturesTestValue);
    final c = await Cekim.kur(t, dolu: false, pro: false);
    c.cevapla();
    await c.git(Soru.notifications);
    await c.sonuca();
    final p = c.p, l = c.l;
    expect(yazilar(t), contains('${p.potentialHeight.round()}'));
    expect(find.text(l.rsUnlock), findsNothing);
    expect(find.text(l.journeyDataDoneSubtitle), findsOneWidget);
    await c.cek('neden-ucretsiz-acik');
    await c.bas(find.text(l.journeyContinue));
    await t.pump(const Duration(milliseconds: 3400));
    await c.bekle();
    expect(find.byType(ProEkrani), findsOneWidget);
    p.setPremium(true);
    Navigator.of(t.element(find.byType(ProEkrani))).pop(true);
    await c.bekle(kez: 10);
    expect(find.byType(SonucEkrani), findsNothing);
    expect(find.byType(Kabuk), findsOneWidget);
    await c.bitir();
  });

  testWidgets('ebeveyni bilinmeyen ve canlanma kapalı', (t) async {
    addTearDown(t.platformDispatcher.clearAccessibilityFeaturesTestValue);
    final c = await Cekim.kur(t, dolu: false);
    c.cevapla(bilmiyor: true);
    await c.git(Soru.notifications);
    t.platformDispatcher.accessibilityFeaturesTestValue =
        const FakeAccessibilityFeatures(disableAnimations: true);
    await t.pump();
    await c.sonuca();
    final not_ = find.byKey(const ValueKey('result-no-parents-note'));
    expect(not_, findsOneWidget);
    expect(find.text(c.l.resultNoParentsNote), findsOneWidget);
    expect(find.text(c.l.resultFootnoteEstimated), findsOneWidget);
    await c.bitir();
  });
}
