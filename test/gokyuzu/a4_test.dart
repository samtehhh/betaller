import 'package:boyuzatma_app/gokyuzu/ekranlar/antrenman.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/antrenman_motor.dart';
import 'package:boyuzatma_app/gokyuzu/eylem.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/plan.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/plan_hafta.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/plan_hafta_menu.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/plan_seviye.dart';
import 'package:boyuzatma_app/gokyuzu/parcalar.dart';
import 'package:boyuzatma_app/gokyuzu/yollar.dart';
import 'package:boyuzatma_app/utils/daily_targets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'cekim.dart';

/// Oynatıcıyı saati elle yürüterek dener: kareler arasında gerçek zaman
/// geçirmek yerine motora saniye verilir.
AntrenmanMotoru motorOku(WidgetTester t) =>
    t.state<AntrenmanEkraniState>(find.byType(AntrenmanEkrani)).motor;

/// Evreyi gerçek akışla sonuna kadar götürür.
void evreBitir(AntrenmanMotoru m) {
  final e = m.evre;
  if (e == Evre.tekrar) {
    m.isiBitir();
    return;
  }
  final s = (m.sira, m.set, m.taraf, e);
  for (var i = 0; i < 20000 && (m.sira, m.set, m.taraf, m.evre) == s; i++) {
    m.ilerle(.25);
  }
}

Widget antrenman(
  List<String> ids, {
  ValueChanged<String>? bitince,
  int seviye = 0,
}) => AntrenmanEkrani(
  hareketler: [for (final i in ids) moveDose(i, level: seviye)!],
  baslik: 'Esneme',
  bitince: bitince ?? (_) {},
);

void main() {
  setUpAll(cekimHazirla);

  group('antrenman', () {
    testWidgets('evreler', (t) async {
      final bitenler = <String>[];
      final c = await Cekim.kur(
        t,
        ilk: antrenman([
          'dead_hang_active',
          'push_ups',
          'hip_flexor_stretch',
          'masai_jumps',
          'sprint_intervals',
          'hiit_workout',
        ], bitince: bitenler.add),
      );
      final m = motorOku(t);
      m.hareketeGit(0);
      m.ilerle(1.2);
      m.duraklat(true);
      await c.bekle(kez: 3);
      await c.cek('ant-1-hazir');
      m.duraklat(false);
      evreBitir(m);
      expect(m.evre, Evre.sure);
      m.ilerle(6.6);
      m.duraklat(true);
      await c.bekle(kez: 3);
      await c.cek('ant-2-durdu');
      // Durunca sayaç yürümez.
      final k = m.kalan.value;
      await t.pump(const Duration(seconds: 1));
      expect(m.kalan.value, k);
      m.duraklat(false);
      await t.pump(const Duration(milliseconds: 500));
      await c.cek('ant-2-sure');
      evreBitir(m);
      expect(m.evre, Evre.dinlen);
      expect(m.set, 1);
      await c.bekle(kez: 2);
      final d = m.kalan.value;
      await c.bas(find.text('+15 sn'));
      expect(m.kalan.value, greaterThan(d + 10));
      await c.cek('ant-3-dinlen');
      await c.bas(find.text('Dinlenmeyi geç'));
      expect(m.evre, Evre.sure);
      await c.bas(find.text('Sonraki set'));
      expect(m.set, 2);
      while (!m.sonSet || m.evre != Evre.sure) {
        evreBitir(m);
      }
      await c.bekle(kez: 2);
      await c.bas(find.text('Bitir'));
      expect(bitenler, ['dead_hang_active']);
      expect(m.sira, 1);
      await c.cek('ant-4-dinlen-yeni');
      await c.bas(find.text('Dinlenmeyi geç'));
      expect(m.evre, Evre.tekrar);
      m.ilerle(4);
      await t.pump(const Duration(milliseconds: 100));
      await c.cek('ant-5-tekrar');
      await c.bas(find.text('Yaptım'));
      expect(m.evre, Evre.dinlen);
      m.hareketeGit(2);
      evreBitir(m);
      m.ilerle(3);
      await c.bekle(kez: 3);
      await c.cek('ant-6-taraf1');
      evreBitir(m);
      expect(m.evre, Evre.taraf);
      await c.bekle(kez: 2);
      await c.cek('ant-6-tarafdegis');
      evreBitir(m);
      expect(m.taraf, 1);
      m.hareketeGit(3);
      m.hemenBasla();
      m.ilerle(4);
      await c.bekle(kez: 3);
      await c.cek('ant-7-gorselsiz');
      m.hareketeGit(4);
      m.hemenBasla();
      evreBitir(m);
      m.hemenBasla();
      m.ilerle(3);
      await c.bekle(kez: 3);
      await c.cek('ant-8-coksetli');
      m.hareketeGit(5);
      m.hemenBasla();
      m.ilerle(75);
      await c.bekle(kez: 3);
      await c.cek('ant-9-seans');
      // liste
      await c.bas(find.text('6 / 6'));
      await c.cek('ant-10-liste');
      expect(m.duruyor, true);
      await c.bas(find.text('Şınav').last);
      expect(m.sira, 1);
      expect(m.duruyor, false);
      await c.bas(find.textContaining('yapılır', findRichText: true).first);
      await c.cek('ant-11-nasil');
      await c.bas(find.text('Tamam'));
      // çık
      await c.bas(find.bySemanticsLabel('Kapat'));
      await c.cek('ant-12-cik');
      await c.bas(find.text('Devam et').last);
      expect(m.duruyor, false);
      // arka plan
      t.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
      t.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      expect(m.duruyor, true);
      await c.bas(find.bySemanticsLabel('Kapat'));
      await c.bas(find.text('Burada bitir'));
      expect(m.evre, Evre.bitti);
      await c.cek('ant-13-erken');
      await c.bitir();
    });

    testWidgets('bugünden baştan sona', (t) async {
      final c = await Cekim.kur(t);
      final a = BugunAntrenman.oku(c.p);
      expect(a.biten, isEmpty);
      antrenmanBaslat(t.element(find.byType(Scaffold).first));
      await c.bekle(kez: 3);
      final m = motorOku(t);
      for (var i = 0; i < 400 && m.evre != Evre.bitti; i++) {
        evreBitir(m);
      }
      expect(m.evre, Evre.bitti);
      expect(BugunAntrenman.oku(c.p).bitti, true);
      expect(c.p.canCompleteProgramDay(c.p.currentProgramDay), true);
      await c.bekle();
      await c.cek('ant-14-bitis');
      final g = c.p.currentProgramDay;
      await c.bas(find.textContaining('günü kapat'));
      expect(c.p.currentProgramDay, g + 1);
      expect(find.byType(AntrenmanEkrani), findsNothing);
      await c.bitir();
    });

    testWidgets('ücretsiz gün', (t) async {
      final c = await Cekim.kur(
        t,
        pro: false,
        cihaz: a06,
        dil: const Locale('en'),
      );
      final ctx = t.element(find.byType(Scaffold).first);
      c.p.restartFreeDay();
      await c.bekle(kez: 1);
      expect(c.p.movesLocked, false);
      antrenmanBaslat(ctx);
      await c.bekle(kez: 3);
      final m = motorOku(t);
      m.hemenBasla();
      m.ilerle(3);
      await c.bekle(kez: 2);
      await c.cek('ant-a06-en');
      for (var i = 0; i < 400 && m.evre != Evre.bitti; i++) {
        evreBitir(m);
      }
      await c.bekle();
      await c.cek('ant-a06-bitis');
      expect(find.textContaining('Your free day ends'), findsOneWidget);
      await c.bas(find.text('Done'));
      // ertesi gün
      c.p.restartFreeDay(DateTime.now().subtract(const Duration(hours: 25)));
      antrenmanBaslat(ctx);
      await c.bekle(kez: 3);
      expect(find.byType(AntrenmanEkrani), findsNothing);
      expect(proAcik, true);
      await c.bitir();
    });
  });

  group('plan', () {
    testWidgets('bugün', (t) async {
      planSekmesi.value = 0;
      final c = await Cekim.kur(t, ilk: const Scaffold(body: PlanSayfa()));
      await c.tamCek('plan-bugun');
      // tik
      final a = BugunAntrenman.oku(c.p);
      final ilk = a.hareketler.first.routineId;
      await c.git(etiketli(RegExp(', yaptım')).first);
      await c.bas(etiketli(RegExp(', yaptım')).first);
      expect(BugunAntrenman.oku(c.p).biten, {ilk});
      await c.cek('plan-bugun-tikli');
      await c.bas(etiketli(RegExp('işareti kaldır')).first);
      expect(BugunAntrenman.oku(c.p).biten, isEmpty);
      // haftanın günleri
      await c.basaDon();
      final h = t.getRect(find.byType(HaftaDiregi));
      final bugun = DateTime.now().weekday - 1;
      Future<void> gun(int i, String ad) async {
        await t.tapAt(Offset(h.left + h.width / 7 * (i + .5), h.bottom - 60));
        await c.bekle(kez: 4);
        await c.cek(ad);
        await t.tapAt(const Offset(200, 30));
        await c.bekle(kez: 3);
      }

      await gun(bugun, 'plan-gun-bugun');
      if (bugun > 0) await gun(bugun - 1, 'plan-gun-dun');
      if (bugun < 6) await gun(bugun + 1, 'plan-gun-yarin');
      // kendi rutini
      final n = c.p.customRoutines.length;
      expect(n, greaterThan(0));
      final uc = etiketli('Seçenekler');
      await c.git(uc.first);
      await c.bas(uc.first);
      await c.cek('plan-rutin-menu');
      await c.bas(find.text('Sil'));
      await c.cek('plan-rutin-sil');
      await c.bas(find.text('Sil').last);
      expect(c.p.customRoutines.length, n - 1);
      await c.bitir();
    });

    testWidgets('program', (t) async {
      planSekmesi.value = 1;
      final c = await Cekim.kur(t, ilk: const Scaffold(body: PlanSayfa()));
      await c.tamCek('plan-program');
      await c.basaDon();
      final d = t.getRect(find.byType(SeviyeDiregi));
      Future<void> bant(int i) async {
        await t.tapAt(Offset(d.right - 48, d.top + 24 + 440 - (i + .5) * 44));
        await c.bekle(kez: 4);
      }

      await bant(6);
      await c.cek('plan-program-seviye7');
      await c.bas(find.text('Günlerini gör'));
      await c.cek('plan-program-seviye-gunleri');
      await c.bas(find.text('44'));
      await c.cek('plan-program-gun');
      await t.tapAt(const Offset(200, 30));
      await c.bekle(kez: 3);
      await t.tapAt(const Offset(200, 30));
      await c.bekle(kez: 3);
      // bütün hareketleri işaretle, günü kapat
      final gun = c.p.currentProgramDay;
      final moves = c.p.weeklyPlan.programDay(gun).moves;
      for (var i = 0; i < moves.length; i++) {
        final f = etiketli(RegExp(', yaptım')).first;
        await c.git(f);
        await c.bas(f);
      }
      expect(c.p.canCompleteProgramDay(gun), true);
      // aynı hareketler Bugün'de de tikli
      expect(BugunAntrenman.oku(c.p).bitti, true);
      await c.git(find.text('Günü tamamla', skipOffstage: false));
      await c.cek('plan-program-hepsi');
      await c.bas(find.text('Günü tamamla'));
      expect(c.p.currentProgramDay, gun + 1);
      await c.cek('plan-program-kapandi');
      planSekmesi.value = 0;
      await c.bekle();
      await c.basaDon();
      await c.cek('plan-bugun-kapandi');
      await c.bitir();
    });

    testWidgets('beslenme', (t) async {
      planSekmesi.value = 2;
      final c = await Cekim.kur(t, ilk: const Scaffold(body: PlanSayfa()));
      await c.tamCek('plan-beslenme');
      expect(ogunYendi(c.p, 2), false);
      await c.git(etiketli(RegExp(', yedim')).first);
      await c.bas(etiketli(RegExp(', yedim')).first);
      expect(ogunYendi(c.p, 2), true);
      await c.git(find.text('Gün bitmeden', skipOffstage: false));
      final f = etiketli(RegExp(', tamam')).first;
      await c.git(f);
      final once = c.p.todayNutritionChecks.length;
      await c.bas(f);
      expect(c.p.todayNutritionChecks.length, once + 1);
      await c.git(find.text('Haftanın menüsü', skipOffstage: false));
      await c.bas(find.text('Hepsi'));
      await c.cek('plan-menu');
      await c.bas(find.text('Gelecek hafta'));
      await c.kaydir(500, icinde: find.byType(Scrollable).last);
      await c.cek('plan-menu-gelecek');
      expect(find.byType(HaftaMenuEkrani), findsOneWidget);
      await c.bitir();
    });

    testWidgets('ücretsiz', (t) async {
      planSekmesi.value = 0;
      final c = await Cekim.kur(
        t,
        pro: false,
        cihaz: a06,
        ilk: const Scaffold(body: PlanSayfa()),
      );
      await c.tamCek('plan-uc-bugun');
      planSekmesi.value = 1;
      await c.bekle();
      await c.basaDon();
      await c.tamCek('plan-uc-program');
      final f = etiketli(RegExp(', yaptım')).first;
      await c.git(f);
      final g = c.p.currentProgramDay;
      final once = c.p.programChecksFor(g).length;
      await c.bas(f);
      expect(proAcik, true);
      expect(c.p.programChecksFor(g).length, once);
      Navigator.of(
        t.element(find.byType(PlanSayfa, skipOffstage: false)),
      ).pop();
      await c.bekle();
      planSekmesi.value = 2;
      await c.bekle();
      await c.basaDon();
      await c.tamCek('plan-uc-beslenme');
      await c.bitir();
    });

    testWidgets('boş ve ingilizce', (t) async {
      planSekmesi.value = 0;
      final c = await Cekim.kur(
        t,
        dolu: false,
        dil: const Locale('en'),
        cihaz: a06,
        ilk: const Scaffold(body: PlanSayfa()),
        hazirla: (p) async => p.setUseImperial(true),
      );
      await c.tamCek('plan-en-bugun');
      planSekmesi.value = 1;
      await c.bekle();
      await c.basaDon();
      await c.tamCek('plan-en-program');
      planSekmesi.value = 2;
      await c.bekle();
      await c.basaDon();
      await c.tamCek('plan-en-beslenme');
      await c.bitir();
    });

    testWidgets('uzun ve bitmiş program', (t) async {
      planSekmesi.value = 1;
      final c = await Cekim.kur(
        t,
        ilk: const Scaffold(body: PlanSayfa()),
        hazirla: (p) async =>
            p.setOnboardingAnswers({'weeklyWorkout': '6+', 'goalDays': 180}),
      );
      expect(kProgramDays, 180);
      await c.tamCek('plan-uzun');
      // Yatay kaydırma bölüm değiştirir.
      await t.fling(govdeBul, const Offset(-200, 0), 900);
      await c.bekle();
      expect(planSekmesi.value, 2);
      planSekmesi.value = 1;
      await c.t.runAsync(() async {
        c.p.setOnboardingAnswers({'goalDays': 70});
      });
      await c.bitir();
    });

    testWidgets('kabuk içinde', (t) async {
      planSekmesi.value = 0;
      final c = await Cekim.kur(t);
      sekme.value = 2;
      await c.bekle();
      await c.cek('plan-kabuk');
      await c.bas(find.text('Başla').last);
      expect(find.byType(AntrenmanEkrani), findsOneWidget);
      final m = motorOku(t);
      m.hemenBasla();
      while (m.buOturum.isEmpty) {
        evreBitir(m);
      }
      expect(BugunAntrenman.oku(c.p).biten.length, 1);
      await c.bas(find.bySemanticsLabel('Kapat'));
      await c.bas(find.text('Çık'));
      expect(find.byType(AntrenmanEkrani), findsNothing);
      expect(find.text('Devam et'), findsWidgets);
      await c.cek('plan-kabuk-devam');
      await c.bitir();
    });

    testWidgets('büyük yazı, dar ekran', (t) async {
      planSekmesi.value = 0;
      t.platformDispatcher.textScaleFactorTestValue = 1.3;
      addTearDown(t.platformDispatcher.clearTextScaleFactorTestValue);
      final c = await Cekim.kur(
        t,
        cihaz: (const Size(360, 740), const EdgeInsets.only(top: 24)),
        ilk: const Scaffold(body: PlanSayfa()),
      );
      for (final (i, ad) in const ['bugun', 'program', 'beslenme'].indexed) {
        planSekmesi.value = i;
        await c.bekle();
        await c.basaDon();
        await c.tamCek('plan-dar-$ad');
      }
      await c.bitir();
    });
  });
}

extension on Cekim {
  Finder get govde => find.byType(Scrollable).first;

  Future<void> git(Finder f) async {
    await Scrollable.ensureVisible(
      t.element(f),
      alignment: .5,
      duration: Duration.zero,
    );
    await bekle(kez: 2);
  }

  Future<void> basaDon() async {
    t.state<ScrollableState>(govde).position.jumpTo(0);
    await bekle(kez: 2);
  }

  /// Bölümü baştan sona ekran ekran çeker.
  Future<void> tamCek(String ad) async {
    final y = t.state<ScrollableState>(govde).position;
    for (var i = 0; i < 9; i++) {
      await cek('$ad-$i');
      if (y.pixels >= y.maxScrollExtent - 1) break;
      y.jumpTo((y.pixels + 560).clamp(0, y.maxScrollExtent));
      await bekle(kez: 3);
    }
  }
}

Finder get govdeBul => find.byType(Scrollable).first;

Finder etiketli(Pattern p) => find.byWidgetPredicate(
  (w) => w is Basilir && (w.etiket ?? '').contains(p),
  skipOffstage: false,
);
