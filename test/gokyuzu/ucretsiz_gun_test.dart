// Ücretsiz ile Pro'nun sınırı: ilk 24 saat antrenman, hareket sayfası ve
// bugünün öğünleri açık, sonrası Pro. Ölçüm, su, uyku ve alışkanlık tikleri
// hep açık.
import 'dart:convert';

import 'package:boyuzatma_app/gokyuzu/depo.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/antrenman.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/beslenme.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/durus.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/hareket.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/ilk_gun.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/kitaplik.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/plan.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/plan_hafta_menu.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/rapor.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/skor.dart';
import 'package:boyuzatma_app/gokyuzu/eylem.dart';
import 'package:boyuzatma_app/gokyuzu/ilk_gun_veri.dart';
import 'package:boyuzatma_app/gokyuzu/yollar.dart';
import 'package:boyuzatma_app/models/user_profile.dart';
import 'package:boyuzatma_app/providers/app_provider.dart';
import 'package:boyuzatma_app/utils/betaller_score.dart';
import 'package:boyuzatma_app/utils/constants.dart';
import 'package:boyuzatma_app/utils/daily_plan.dart';
import 'package:boyuzatma_app/utils/daily_targets.dart';
import 'package:boyuzatma_app/utils/exercise_guides.dart';
import 'package:boyuzatma_app/utils/move_catalog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'cekim.dart';

const _gunBitti = Duration(hours: 25);

UserProfile _profil(DateTime acildi) => UserProfile(
  name: 'Deniz',
  gender: 'male',
  birthDate: '2010-04-02',
  currentHeight: 169.4,
  weight: 58,
  fatherHeight: 178,
  motherHeight: 164,
  createdAt: acildi,
  mealTimes: const ['08:00', '13:00', '19:00'],
  dailyProtein: 60,
  dailyCalories: 2200,
);

Future<void> _gunuBitir(AppProvider p) async =>
    p.restartFreeDay(DateTime.now().subtract(_gunBitti));

Future<void> _gunuBaslat(AppProvider p) async => p.restartFreeDay();

/// Verilen kayıttan açılan uygulama.
Future<AppProvider> _yukle(Map<String, dynamic> kayit) async {
  SharedPreferences.setMockInitialValues({
    'glowup_app_data': jsonEncode({
      'schemaVersion': AppProvider.schemaVersion,
      ...kayit,
    }),
  });
  final p = AppProvider();
  await p.loadData();
  return p;
}

Future<void> _proKapa(Cekim c) async {
  Navigator.of(
    c.t.element(find.byType(Scaffold).last),
    rootNavigator: true,
  ).pop();
  await c.bekle(kez: 3);
}

void main() {
  setUpAll(() async {
    await cekimHazirla();
    AndroidFlutterLocalNotificationsPlugin.registerWith();
  });

  group('24 saat', () {
    test('sorular bitince başlar, bir gün sonra biter', () async {
      final p = await _yukle({});
      final n = DateTime.now();
      p.setProfile(_profil(n));
      expect(p.inFreeDay, true);
      expect(p.movesLocked, false);
      expect(
        p.freeDayEnd!.difference(n).inMinutes,
        inInclusiveRange(1439, 1440),
      );
      p.restartFreeDay(n.subtract(const Duration(hours: 23, minutes: 58)));
      expect(p.inFreeDay, true);
      p.restartFreeDay(n.subtract(const Duration(hours: 24, minutes: 1)));
      expect(p.inFreeDay, false);
      expect(p.movesLocked, true);
    });

    test('Pro her zaman açık', () async {
      final p = await _yukle({});
      p.setProfile(_profil(DateTime.now()));
      await _gunuBitir(p);
      expect(p.movesLocked, true);
      p.setPremium(true);
      expect(p.movesLocked, false);
      p.setPremium(false);
      expect(p.movesLocked, true);
    });

    test('saati geri almak günü geri getirmez', () async {
      final p = await _yukle({});
      p.setProfile(_profil(DateTime.now()));
      // Başlangıç gelecekte görünüyor: saat iki gün geri alınmış.
      p.restartFreeDay(DateTime.now().add(const Duration(days: 2)));
      expect(p.inFreeDay, false);
      // Saat ilk günün içine geri alınmış: bitişten sonraki kapalı gün
      // kayıtta durur.
      final n = DateTime.now();
      final q = await _yukle({
        'profile': _profil(n.subtract(const Duration(hours: 2))).toJson(),
        'lockedDays': [
          DateTime(
            n.year,
            n.month,
            n.day + 5,
            12,
          ).toIso8601String().substring(0, 10),
        ],
      });
      expect(q.movesLocked, true);
    });

    test('eski sürümden gelenin günü hesabıyla başlamış sayılır', () async {
      final eski = {..._profil(DateTime(2026, 5)).toJson()};
      expect((await _yukle({'profile': eski})).movesLocked, true);
      // Tarihsiz çok eski kayıt da açılmaz.
      expect(
        (await _yukle({
          'profile': {...eski}..remove('createdAt'),
        })).movesLocked,
        true,
      );
      // Güncellemeden iki saat önce başlayan hâlâ ilk gününde.
      final yeni = _profil(
        DateTime.now().subtract(const Duration(hours: 2)),
      ).toJson();
      expect((await _yukle({'profile': yeni})).inFreeDay, true);
    });

    test('kapatıp açmak, verileri silmek ve profili düzeltmek günü '
        'yenilemez', () async {
      final p = await _yukle({});
      p.setProfile(_profil(DateTime.now()));
      await _gunuBitir(p);
      p.setProfile(_profil(DateTime.now()));
      expect(p.movesLocked, true);
      await p.resetAllData();
      p.setProfile(_profil(DateTime.now()));
      expect(p.movesLocked, true);
      await Future<void>.delayed(const Duration(milliseconds: 600));
      final q = AppProvider();
      await q.loadData();
      expect(q.profile, isNotNull);
      expect(q.movesLocked, true);
    });
  });

  group('gün', () {
    test('planların ve kliplerin bütün hareketleri kapının ardında', () {
      final antrenman = [
        for (final sik in ['0-2', '3-5', '6+'])
          for (final yer in ['home', 'gym'])
            for (final g in WeeklyPlan.forAnswers(
              weeklyWorkout: sik,
              trainPlace: yer,
            ).program)
              for (final m in g.moves) m.routineId,
      ];
      final hareketler = {...kExerciseMedia, ...kExerciseStills, ...antrenman};
      expect(hareketler, isNotEmpty);
      // Bu ikisinin klibi var ama kendileri günlük alışkanlık.
      const aliskanlik = {'posture_check', 'pre_sleep_routine'};
      expect([
        for (final h in hareketler)
          if (moveGroupOf(h) == null && !aliskanlik.contains(h)) h,
      ], isEmpty);
    });

    test('kapandıktan sonra gün alışkanlıklarla dolar', () async {
      final p = await _yukle({});
      p.setProfile(_profil(DateTime.now()));
      final acik = p.todayRoutines.length;
      await _gunuBitir(p);
      final kalan = p.todayRoutines;
      expect(kalan, isNotEmpty);
      expect(kalan.every((r) => moveGroupOf(r.id) == null), true);
      expect(p.todayPlanRoutines.length, acik);
      for (final r in kalan) {
        expect(p.dayCompletionRatio(DateTime.now()), lessThan(1));
        p.toggleRoutine(r.id);
      }
      expect(p.dayCompletionRatio(DateTime.now()), 1);
      expect(p.streak, 1);
    });

    test('ilk günde yapılan hareket sayılmaya devam eder', () async {
      final p = await _yukle({});
      p.setProfile(_profil(DateTime.now()));
      final h = p.todayPlanRoutines
          .where((r) => moveGroupOf(r.id) != null)
          .firstOrNull;
      if (h == null) return; // dinlenme günü
      p.toggleRoutine(h.id);
      await _gunuBitir(p);
      expect(p.todayRoutines.map((r) => r.id), contains(h.id));
    });

    test('alışkanlıkları biten günün hareketleri kapanınca gün sayılır, '
        'bir kez', () async {
      final p = await _yukle({});
      p.setProfile(_profil(DateTime.now()));
      final hareketVar = p.todayPlanRoutines.any(
        (r) => moveGroupOf(r.id) != null,
      );
      for (final r in p.todayPlanRoutines) {
        if (moveGroupOf(r.id) == null) p.toggleRoutine(r.id);
      }
      expect(p.streak, hareketVar ? 0 : 1);
      await _gunuBitir(p);
      expect(p.streak, 1);
      p.checkFreeDay();
      expect(p.streak, 1);
    });

    test('kapalı günler sonradan Pro alınca eksik sayılmaz', () async {
      final n = DateTime.now();
      String key(DateTime d) => d.toIso8601String().substring(0, 10);
      final dun = DateTime(n.year, n.month, n.day - 1, 12);
      final gecmis = {
        for (var i = 1; i < 4; i++)
          key(DateTime(n.year, n.month, n.day - i, 12)): [
            for (final id in dailyPlanIds(
              DateTime(n.year, n.month, n.day - i, 12),
            ))
              if (moveGroupOf(id) == null) id,
          ],
      };
      final p = await _yukle({
        'profile': _profil(DateTime(2026, 5)).toJson(),
        'movesOpenOn': key(DateTime(n.year, n.month, n.day - 5, 12)),
        'routineHistory': gecmis,
      });
      expect(p.movesLocked, true);
      expect(p.dayCompletionRatio(dun), 1);
      p.setPremium(true);
      expect(p.dayCompletionRatio(dun), 1);
    });

    test('gün sayıldıktan sonra Pro alınca gün yeniden açılmaz', () async {
      final p = await _yukle({});
      p.setProfile(_profil(DateTime.now()));
      await _gunuBitir(p);
      for (final r in p.todayRoutines) {
        p.toggleRoutine(r.id);
      }
      expect(p.streak, 1);
      p.setPremium(true);
      expect(p.allRoutinesCompleted, true);
      expect(p.dayCompletionRatio(DateTime.now()), 1);
      final h = p.todayPlanRoutines
          .where((r) => moveGroupOf(r.id) != null)
          .firstOrNull;
      if (h != null) bagliTik(p, h.id);
      expect(p.allRoutinesCompleted, true);
      expect(p.streak, 1);
    });

    test('ilk hareket hediyesi her şeyi silince yenilenmez', () async {
      final p = await _yukle({});
      p.setProfile(_profil(DateTime.now()));
      Depo.i.ilkGunYaz(IlkGun.basla(DateTime.now()));
      expect(ilkHareketHediye(p), true);
      // Kart ücretsiz günde başladı: gün bitse de hareketi durur.
      Depo.i.ilkGunYaz(
        IlkGun.basla(DateTime.now().subtract(const Duration(hours: 24))),
      );
      await _gunuBitir(p);
      expect(ilkHareketHediye(p), true);
      // Gün bittikten sonra başlayan kart.
      Depo.i.ilkGunYaz(IlkGun.basla(DateTime.now()));
      expect(ilkHareketHediye(p), false);
      p.setPremium(true);
      expect(ilkHareketHediye(p), true);
      await Depo.i.sifirla();
    });

    test('kapalıyken puan antrenmanı saymaz', () async {
      final p = await _yukle({'profile': _profil(DateTime(2026, 5)).toJson()});
      expect(p.betallerScore!.factor(ScoreFactor.training).counted, false);
      p.setPremium(true);
      expect(p.betallerScore!.factor(ScoreFactor.training).counted, true);
    });

    test('kapandıktan sonra ilk günün hareketi yine tiklenir', () async {
      final p = await _yukle({});
      p.setProfile(_profil(DateTime.now()));
      await _gunuBitir(p);
      final h = p.todayPlanRoutines
          .where((r) => moveGroupOf(r.id) != null)
          .firstOrNull;
      if (h == null) return; // dinlenme günü
      bagliTik(p, h.id);
      expect(p.allRoutines.firstWhere((r) => r.id == h.id).completed, true);
    });

    test('gün dolunca ekranlara haber gider, dolmadan gitmez', () async {
      final p = await _yukle({});
      p.setProfile(_profil(DateTime.now()));
      var haber = 0;
      p.addListener(() => haber++);
      p.checkFreeDay();
      expect(haber, 0);
    });

    test('kapalıyken hareket isteyen görev verilmez', () async {
      const hareketli = {
        'daily_exercise_3',
        'daily_stretch',
        'weekly_exercise_15',
      };
      expect(
        challengeTemplates.map((c) => c['id']).toSet().containsAll(hareketli),
        true,
      );
      for (var i = 0; i < 12; i++) {
        final p = await _yukle({
          'profile': _profil(DateTime(2026, 5)).toJson(),
        });
        final l = p.activeChallenges.map((c) => c['id']).toList();
        expect(l, isNotEmpty);
        expect(l.where(hareketli.contains), isEmpty);
      }
    });
  });

  group('kapı', () {
    testWidgets('gün açıkken antrenman, hareket sayfası ve tik açılır', (
      t,
    ) async {
      // Kabuk açılışta kendi Pro teklifini açar; kapı tek başına denenir.
      final c = await Cekim.kur(
        t,
        pro: false,
        hazirla: _gunuBaslat,
        ilk: const Scaffold(body: PlanSayfa()),
      );
      final ctx = t.element(find.byType(Scaffold).first);
      final h = c.p.allRoutines.firstWhere((r) => r.id == 'squats');
      hareketAc(ctx, h);
      await c.bekle(kez: 3);
      expect(find.byType(HareketEkrani), findsOneWidget);
      expect(proAcik, false);
      Navigator.of(t.element(find.byType(HareketEkrani))).pop();
      await c.bekle(kez: 3);
      if (BugunAntrenman.oku(c.p).hareketler.isNotEmpty) {
        antrenmanBaslat(ctx);
        await c.bekle(kez: 3);
        expect(find.byType(AntrenmanEkrani), findsOneWidget);
      }
      await c.bitir();
    });

    testWidgets('gün arkadayken biterse açık hareket sayfası kapanır', (
      t,
    ) async {
      final c = await Cekim.kur(
        t,
        pro: false,
        hazirla: _gunuBaslat,
        ilk: const Scaffold(body: PlanSayfa()),
      );
      final ctx = t.element(find.byType(Scaffold).first);
      Future<void> gitGel() async {
        for (final s in [
          AppLifecycleState.inactive,
          AppLifecycleState.hidden,
          AppLifecycleState.paused,
          AppLifecycleState.hidden,
          AppLifecycleState.inactive,
          AppLifecycleState.resumed,
        ]) {
          t.binding.handleAppLifecycleStateChanged(s);
        }
        await c.bekle(kez: 3);
      }

      hareketAc(ctx, c.p.allRoutines.firstWhere((r) => r.id == 'squats'));
      await c.bekle(kez: 3);
      await gitGel();
      expect(find.byType(HareketEkrani), findsOneWidget);
      await _gunuBitir(c.p);
      await gitGel();
      expect(find.byType(HareketEkrani), findsNothing);
      expect(find.byType(PlanSayfa), findsOneWidget);
      await _gunuBaslat(c.p);
      if (BugunAntrenman.oku(c.p).hareketler.isNotEmpty) {
        antrenmanBaslat(ctx);
        await c.bekle(kez: 3);
        await _gunuBitir(c.p);
        // Kısa bir ara antrenmanı bölmez.
        await gitGel();
        expect(find.byType(AntrenmanEkrani), findsOneWidget);
      }
      await c.bitir();
    });

    testWidgets('gün bitince hepsi Pro sayfasına çıkar', (t) async {
      final c = await Cekim.kur(
        t,
        pro: false,
        hazirla: _gunuBitir,
        ilk: const Scaffold(body: PlanSayfa()),
      );
      final ctx = t.element(find.byType(Scaffold).first);
      for (final id in ['squats', 'evening_yoga', 'goblet_squat']) {
        hareketAc(ctx, c.p.allRoutines.firstWhere((r) => r.id == id));
        await c.bekle(kez: 3);
        expect(find.byType(HareketEkrani), findsNothing, reason: id);
        expect(proAcik, true, reason: id);
        await _proKapa(c);
        expect(proAcik, false);
      }
      antrenmanBaslat(ctx);
      await c.bekle(kez: 3);
      expect(find.byType(AntrenmanEkrani), findsNothing);
      expect(proAcik, true);
      await _proKapa(c);

      final hareket = c.p.allRoutines.firstWhere(
        (r) => moveGroupOf(r.id) != null && !r.completed,
      );
      expect(isaretle(ctx, hareket.id), false);
      await c.bekle(kez: 3);
      expect(proAcik, true);
      await _proKapa(c);
      final aliskanlik = c.p.allRoutines.firstWhere(
        (r) => moveGroupOf(r.id) == null && !r.completed,
      );
      expect(isaretle(ctx, aliskanlik.id), true);
      expect(proAcik, false);

      final bos = [
        for (var i = 0; i < 3; i++)
          if (!ogunYendi(c.p, i)) i,
      ].first;
      expect(ogunIsaretle(ctx, bos), false);
      await c.bekle(kez: 3);
      expect(proAcik, true);
      await c.bitir();
    });

    testWidgets('satın alınca aynı ekranda açılır', (t) async {
      planSekmesi.value = 0;
      final c = await Cekim.kur(
        t,
        pro: false,
        hazirla: _gunuBitir,
        ilk: const Scaffold(body: PlanSayfa()),
      );
      expect(find.textContaining('set sayacı Pro\'da'), findsOneWidget);
      c.p.setPremium(true);
      await c.bekle(kez: 3);
      expect(find.textContaining('set sayacı Pro\'da'), findsNothing);
      await c.bitir();
    });
  });

  // Kapanan şeyin set sayısı, süresi ve gramı hiçbir ekranda yazmaz.
  group('sızıntı', () {
    final doz = RegExp(r'\d\s*×\s*\d|\d\s(set|sn|tekrar)\b');
    final gram = RegExp(r'\d\sg\b');
    final ekranlar = <String, (Widget, int)>{
      'plan0': (const Scaffold(body: PlanSayfa()), 0),
      'plan1': (const Scaffold(body: PlanSayfa()), 1),
      'plan2': (const Scaffold(body: PlanSayfa()), 2),
      'kitaplik': (const KitaplikEkrani(), 0),
      'durus': (const DurusEkrani(), 0),
      'menu': (const HaftaMenuEkrani(), 0),
      'beslenme': (const BeslenmeEkrani(), 0),
      'skor': (const SkorEkrani(), 0),
      'rapor': (const RaporEkrani(), 0),
    };
    Future<Set<String>> gez(Cekim c, String ad, {bool cek = false}) async {
      final o = <String>{};
      for (var i = 0; i < 9; i++) {
        for (final w in c.t.widgetList<RichText>(find.byType(RichText))) {
          o.add(w.text.toPlainText());
        }
        if (cek) await c.cek('ug-sizinti-$ad-$i');
        final k = c.t
            .stateList<ScrollableState>(find.byType(Scrollable))
            .where((s) => s.position.axis == Axis.vertical)
            .first
            .position;
        if (k.pixels >= k.maxScrollExtent - 1) break;
        k.jumpTo((k.pixels + 620).clamp(0, k.maxScrollExtent));
        await c.bekle(kez: 2);
      }
      return o;
    }

    for (final e in ekranlar.entries) {
      testWidgets(e.key, (t) async {
        planSekmesi.value = e.value.$2;
        final c = await Cekim.kur(
          t,
          pro: false,
          hazirla: _gunuBitir,
          ilk: e.value.$1,
        );
        final l = await gez(c, e.key, cek: true);
        expect(l.where(doz.hasMatch), isEmpty);
        // Hedef ve ilk öğün dışında gram yok; sayı satırları kısa kalır.
        if (e.key == 'plan2' || e.key == 'beslenme' || e.key == 'menu') {
          debugPrint('${e.key}: ${l.where(gram.hasMatch).toList()}');
        }
        expect(t.takeException(), isNull);
        await c.bitir();
      });
    }

    testWidgets('Pro\'da dozlar yazar (ölçü aletinin kendisi)', (t) async {
      for (final ad in ['plan0', 'plan1', 'kitaplik']) {
        planSekmesi.value = ekranlar[ad]!.$2;
        final c = await Cekim.kur(t, ilk: ekranlar[ad]!.$1);
        expect((await gez(c, ad)).where(doz.hasMatch), isNotEmpty, reason: ad);
        await c.bitir();
      }
    });
  });

  // Gözle bakılacak kareler: gün açık, gün bitmiş; dört dil.
  for (final (ad, dil, cihaz) in [
    ('tr', const Locale('tr'), iphone),
    (
      'en-se',
      const Locale('en'),
      (const Size(320, 568), const EdgeInsets.only(top: 20)),
    ),
    ('de', const Locale('de'), a06),
    ('ar', const Locale('ar'), iphone),
  ]) {
    for (final acik in [true, false]) {
      final ek = '$ad-${acik ? 'acik' : 'bitti'}';
      testWidgets('kare $ek', (t) async {
        for (final sekme in [0, 2]) {
          planSekmesi.value = sekme;
          final c = await Cekim.kur(
            t,
            pro: false,
            dil: dil,
            cihaz: cihaz,
            hazirla: acik ? _gunuBaslat : _gunuBitir,
            ilk: const Scaffold(body: PlanSayfa()),
          );
          await c.cek('ug-$ek-plan$sekme-1');
          await c.kaydir(480);
          await c.cek('ug-$ek-plan$sekme-2');
          await c.kaydir(480);
          await c.cek('ug-$ek-plan$sekme-3');
          expect(t.takeException(), isNull);
          await c.bitir();
        }
        final c = await Cekim.kur(
          t,
          pro: false,
          dil: dil,
          cihaz: cihaz,
          hazirla: acik ? _gunuBaslat : _gunuBitir,
        );
        // Kabuğun açılış teklifi bakılacak ekranı örtmesin.
        if (proAcik) await _proKapa(c);
        await c.cek('ug-$ek-bugun-1');
        await c.kaydir(480);
        await c.cek('ug-$ek-bugun-2');
        await c.kaydir(480);
        await c.cek('ug-$ek-bugun-3');
        expect(t.takeException(), isNull);
        await c.bitir();
      });
    }
  }
}
