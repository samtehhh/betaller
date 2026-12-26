import 'dart:convert';

import 'package:boyuzatma_app/gokyuzu/ekranlar/antrenman.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/basarim.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/bugun_alt_gorev.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/kutlama.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/paywall.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/skor.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/tur.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/yapraklar.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/yapraklar_uyku.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/yapraklar_yatis.dart';
import 'package:boyuzatma_app/gokyuzu/eylem.dart';
import 'package:boyuzatma_app/gokyuzu/parcalar.dart';
import 'package:boyuzatma_app/gokyuzu/yollar.dart';
import 'package:boyuzatma_app/models/user_profile.dart';
import 'package:boyuzatma_app/providers/app_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'cekim.dart';

BuildContext _c(WidgetTester t) => t.element(find.byType(Scrollable).first);

/// Kayıtlı veriyi doğrudan değiştirip yeniden okur.
Future<void> _veri(
  AppProvider p,
  void Function(Map<String, dynamic> j) degis,
) async {
  final s = await SharedPreferences.getInstance();
  final j = Map<String, dynamic>.from(
    jsonDecode(s.getString('glowup_app_data')!) as Map,
  );
  degis(j);
  await s.setString('glowup_app_data', jsonEncode(j));
  await p.loadData();
}

UserProfile _yeni({int yas = 13, String cins = 'female', double boy = 152}) {
  final n = DateTime.now();
  return UserProfile(
    name: 'User',
    gender: cins,
    birthDate: gunAnahtari(DateTime(n.year - yas, n.month - 2, 9)),
    currentHeight: boy,
    weight: 44,
    fatherHeight: 176,
    motherHeight: 163,
    createdAt: n,
    bedtime: '22:00',
    workoutTime: '17:00',
    mealTimes: const ['08:00', '13:00', '19:00'],
    dailyProtein: 50,
    dailyCalories: 1900,
  );
}

/// Kurulumu yeni bitmiş, turu görmüş hesap.
Future<void> _yeniHesap(AppProvider p) async {
  p.setProfile(_yeni());
  p.completeJourneyStep(0);
  p.markV3TourSeen();
  p.completeTour();
}

const _en = Locale('en');

/// Kendiliğinden açılan Pro sayfasını ya da rozet sahnesini kapatır.
Future<void> _kapa(WidgetTester t, Cekim c) async {
  for (var i = 0; i < 3; i++) {
    final n = t.state<NavigatorState>(find.byType(Navigator).first);
    if (!n.canPop()) return;
    n.pop();
    await c.bekle();
  }
}

void main() {
  setUpAll(cekimHazirla);

  Future<void> asagi(Cekim c, String ad, int n, {double adim = 560}) async {
    for (var i = 1; i <= n; i++) {
      await c.kaydir(i == 1 ? 480 : adim);
      await c.cek('$ad-$i');
    }
  }

  group('alt', () {
    testWidgets('dolu', (t) async {
      final c = await Cekim.kur(t);
      await asagi(c, 'alt', 4);
      await c.kaydir(-2600);
      await c.kaydir(1250);
      await c.bas(find.textContaining('Puanın:'));
      expect(find.byType(SkorEkrani), findsOneWidget);
      await c.bitir();
    });
    testWidgets('yeni', (t) async {
      final c = await Cekim.kur(t, dolu: false, hazirla: _yeniHesap);
      await _kapa(t, c);
      await c.cek('alt-yeni-0');
      await asagi(c, 'alt-yeni', 4);
      await c.bitir();
    });
    testWidgets('ücretsiz a06', (t) async {
      final c = await Cekim.kur(t, cihaz: a06, pro: false);
      await c.t.pump(const Duration(seconds: 3));
      await _kapa(t, c);
      await asagi(c, 'alt-a06', 3);
      await c.bitir();
    });
    testWidgets('inç', (t) async {
      final c = await Cekim.kur(
        t,
        dil: _en,
        hazirla: (p) async {
          p.setUseImperial(true);
        },
      );
      await asagi(c, 'alt-inc', 4);
      await c.bitir();
    });
    testWidgets('dar ve büyük yazı', (t) async {
      final c = await Cekim.kur(
        t,
        dil: _en,
        cihaz: (const Size(360, 740), const EdgeInsets.only(top: 24)),
      );
      t.platformDispatcher.textScaleFactorTestValue = 1.3;
      addTearDown(t.platformDispatcher.clearTextScaleFactorTestValue);
      await c.bekle(kez: 3);
      await asagi(c, 'alt-dar', 5, adim: 500);
      await c.bitir();
    });
    testWidgets('geciken ölçüm ve işler', (t) async {
      final n = DateTime.now();
      final c = await Cekim.kur(
        t,
        hazirla: (p) => _veri(p, (j) {
          final l = j['heightRecords'] as List;
          l.removeLast();
          j['todaySleep'] = 0;
          (j['sleepLog'] as Map).remove(gunAnahtari(n));
        }),
      );
      await _kapa(t, c);
      await c.kaydir(480);
      await c.cek('alt-geciken');
      // Tikler gerçekten işliyor mu.
      final a = bugunAliskanliklar(c.p).firstWhere((r) => r.id == 'water');
      final once = a.completed;
      await c.kaydir(420);
      final tik = find
          .byWidgetPredicate((w) => w is Basilir && w.secili == once)
          .first;
      await c.bas(tik);
      expect(
        c.p.todayRoutines.firstWhere((r) => r.id == 'water').completed,
        !once,
      );
      await c.cek('alt-tik');
      await c.bitir();
    });
    testWidgets('görevler', (t) async {
      final c = await Cekim.kur(t);
      gorevYapragi(_c(t));
      await c.bekle();
      expect(find.byType(GorevSatiri), findsWidgets);
      await c.cek('yap-gorev');
      await c.bitir();
    });
  });

  group('yaprak', () {
    testWidgets('su', (t) async {
      final c = await Cekim.kur(t);
      suYapragi(_c(t));
      await c.bekle();
      await c.cek('yap-su');
      final once = c.p.todayWater;
      await c.bas(find.text('500\u00A0ml'));
      expect(c.p.todayWater, closeTo(once + .5, .001));
      await c.cek('yap-su-ekli');
      await c.bas(find.textContaining('ml geri al'));
      expect(c.p.todayWater, closeTo(once, .001));
      await c.bas(find.text('Kendim yazayım'));
      await t.enterText(find.byType(TextField), '350');
      await c.bekle(kez: 2);
      await c.cek('yap-su-elle');
      await c.bas(find.text('Ekle'));
      expect(c.p.todayWater, closeTo(once + .35, .001));
      await c.bas(find.text('1\u00A0L'));
      expect(
        c.p.todayRoutines.firstWhere((r) => r.id == 'water').completed,
        isTrue,
      );
      await c.cek('yap-su-tamam');
      await c.bitir();
    });
    testWidgets('su yeni, ons', (t) async {
      final c = await Cekim.kur(
        t,
        dolu: false,
        dil: _en,
        cihaz: a06,
        hazirla: (p) async {
          await _yeniHesap(p);
          p.setUseImperial(true);
        },
      );
      await _kapa(t, c);
      suYapragi(_c(t));
      await c.bekle();
      await c.cek('yap-su-yeni');
      await c.bitir();
    });
    testWidgets('uyku', (t) async {
      final c = await Cekim.kur(t);
      uykuYapragi(_c(t));
      await c.bekle();
      await c.cek('yap-uyku');
      final k = t.getRect(find.byType(UykuSeridi));
      // Kalkış tutamağını sağa çek.
      final g = await t.startGesture(
        Offset(k.left + k.width * .615, k.top + k.height * .55),
      );
      for (var i = 0; i < 12; i++) {
        await g.moveBy(const Offset(4, 0));
        await t.pump(const Duration(milliseconds: 16));
      }
      await g.up();
      await c.bekle(kez: 2);
      await c.cek('yap-uyku-uzun');
      await c.bas(find.text('Kaydet'));
      expect(c.p.todaySleep, greaterThan(8.2));
      expect(
        c.p.todayRoutines.firstWhere((r) => r.id == 'quality_sleep').completed,
        isTrue,
      );
      await c.bitir();
    });
    testWidgets('uyku yeni', (t) async {
      final c = await Cekim.kur(t, dolu: false, dil: _en, hazirla: _yeniHesap);
      await _kapa(t, c);
      uykuYapragi(_c(t));
      await c.bekle();
      await c.cek('yap-uyku-yeni');
      await c.bitir();
    });
    testWidgets('yatış', (t) async {
      final c = await Cekim.kur(t);
      yatisYapragi(_c(t));
      await c.bekle();
      await c.cek('yap-yatis');
      await t.drag(find.byType(SaatCetveli), const Offset(-90, 0));
      await c.bekle(kez: 2);
      await c.bas(find.text('Kaydet'));
      expect(c.p.profile!.bedtime, isNot('22:30'));
      await c.bitir();
    });
    testWidgets('yatış ücretsiz', (t) async {
      final c = await Cekim.kur(
        t,
        dolu: false,
        pro: false,
        dil: _en,
        cihaz: a06,
        hazirla: _yeniHesap,
      );
      await _kapa(t, c);
      yatisYapragi(_c(t));
      await c.bekle();
      await c.cek('yap-yatis-ucretsiz');
      await c.bas(find.text('Remind me'));
      expect(find.byType(ProEkrani), findsOneWidget);
      await c.bitir();
    });
    testWidgets('öğün', (t) async {
      final c = await Cekim.kur(t);
      ogunYapragi(_c(t));
      await c.bekle();
      await c.cek('yap-ogun');
      final once = yenenProtein(c.p, bugunMenu(_c(t), c.p));
      await c.bas(find.textContaining('Ara öğün').last);
      expect(yenenProtein(c.p, bugunMenu(_c(t), c.p)), greaterThan(once));
      await c.cek('yap-ogun-tik');
      await c.bas(find.text('Yemek planını aç'));
      expect(sekme.value, 2);
      expect(planSekmesi.value, 2);
      await c.bitir();
    });
    testWidgets('öğün ücretsiz', (t) async {
      final c = await Cekim.kur(
        t,
        dolu: false,
        pro: false,
        dil: _en,
        hazirla: _yeniHesap,
      );
      await _kapa(t, c);
      ogunYapragi(_c(t));
      await c.bekle();
      await c.cek('yap-ogun-ucretsiz');
      await c.bitir();
    });
  });

  group('puan', () {
    testWidgets('dolu', (t) async {
      final c = await Cekim.kur(t, ilk: const SkorEkrani());
      expect(c.p.scoreHistory, isNotEmpty);
      await c.cek('skor-1');
      await c.kaydir(600);
      await c.cek('skor-2');
      await c.kaydir(620);
      await c.cek('skor-3');
      await c.kaydir(700);
      await c.cek('skor-4');
      await c.bitir();
    });
    testWidgets('ücretsiz', (t) async {
      final c = await Cekim.kur(
        t,
        ilk: const SkorEkrani(),
        pro: false,
        cihaz: a06,
      );
      await c.cek('skor-ucretsiz-1');
      await c.kaydir(600);
      await c.cek('skor-ucretsiz-2');
      await c.kaydir(900);
      await c.cek('skor-ucretsiz-3');
      await c.bas(find.textContaining('hepsini gör'));
      expect(find.byType(ProEkrani), findsOneWidget);
      await c.bitir();
    });
    testWidgets('boş', (t) async {
      final c = await Cekim.kur(
        t,
        ilk: const SkorEkrani(),
        dolu: false,
        hazirla: _yeniHesap,
      );
      await c.cek('skor-bos');
      await c.bitir();
    });
    testWidgets('inç, 24 yaş', (t) async {
      final c = await Cekim.kur(
        t,
        ilk: const SkorEkrani(),
        dil: _en,
        hazirla: (p) async {
          p.updateProfile(
            p.profile!.copyWith(birthDate: '${DateTime.now().year - 24}-03-04'),
          );
          p.setUseImperial(true);
        },
      );
      await c.cek('skor-en-1');
      await c.kaydir(700);
      await c.cek('skor-en-2');
      await c.bitir();
    });
  });

  group('seri', () {
    testWidgets('dolu', (t) async {
      final c = await Cekim.kur(t, ilk: const SeriEkrani());
      await c.cek('seri-1');
      await c.kaydir(620);
      await c.cek('seri-2');
      await c.bas(find.textContaining('dk').first);
      expect(find.byType(AntrenmanEkrani), findsOneWidget);
      await c.bitir();
    });
    testWidgets('sıfır', (t) async {
      final c = await Cekim.kur(
        t,
        ilk: const SeriEkrani(),
        dolu: false,
        dil: _en,
        cihaz: a06,
        hazirla: _yeniHesap,
      );
      await c.cek('seri-0');
      await c.kaydir(620);
      await c.cek('seri-0b');
      await c.bitir();
    });
    testWidgets('uzun, bugün bitti', (t) async {
      final c = await Cekim.kur(
        t,
        ilk: const SeriEkrani(),
        hazirla: (p) => _veri(p, (j) {
          final hepsi = [for (final r in p.todayRoutines) r.id];
          j['streak'] = 63;
          j['bestStreak'] = 63;
          j['completedRoutineIds'] = hepsi;
          (j['routineHistory'] as Map)[gunAnahtari(DateTime.now())] = hepsi;
        }),
      );
      expect(c.p.allRoutinesCompleted, isTrue);
      await c.cek('seri-63');
      await c.kaydir(560);
      await c.cek('seri-63b');
      await c.bitir();
    });
  });

  group('tur', () {
    testWidgets('ilk tur', (t) async {
      final c = await Cekim.kur(
        t,
        dolu: false,
        hazirla: (p) async {
          p.setProfile(_yeni());
          p.completeJourneyStep(0);
        },
      );
      await c.bekle();
      expect(find.byType(TurKatmani), findsOneWidget);
      var n = 0;
      while (find.byType(TurKatmani).evaluate().isNotEmpty && n < 8) {
        n++;
        await c.cek('tur-$n');
        final son = find.text('İleri').evaluate().isEmpty;
        await c.bas(find.text(son ? 'Tamam' : 'İleri'));
        await c.bekle(kez: 3);
      }
      expect(n, greaterThanOrEqualTo(4));
      expect(find.byType(TurKatmani), findsNothing);
      expect(c.p.journeyProgress, greaterThanOrEqualTo(2));
      expect(sekme.value, 0);
      await c.bitir();
    });
    testWidgets('altı durak, sekme değişimi', (t) async {
      // Boyum ile Plan bu kopyada boş olduğundan duraklar burada kurulur.
      var bitti = 0;
      Widget kutu(GlobalKey? k, double h, Color r) => Container(
        key: k,
        height: h,
        margin: const EdgeInsets.all(12),
        color: r,
      );
      final c = await Cekim.kur(
        t,
        ilk: Material(
          color: const Color(0xFF0F131A),
          child: ValueListenableBuilder<int>(
            valueListenable: sekme,
            builder: (_, i, _) => Stack(
              children: [
                SingleChildScrollView(
                  key: ValueKey(i),
                  child: Column(
                    children: [
                      if (i == 0) ...[
                        kutu(TurYeri.rakam, 380, const Color(0xFF33507A)),
                        kutu(TurYeri.olc, 48, const Color(0xFF6A7788)),
                        kutu(null, 300, const Color(0xFF20262F)),
                        kutu(TurYeri.antrenman, 160, const Color(0xFF7A5533)),
                        kutu(TurYeri.uclu, 150, const Color(0xFF33507A)),
                      ],
                      if (i == 1) ...[
                        kutu(null, 900, const Color(0xFF20262F)),
                        kutu(TurYeri.boyumGrafik, 300, const Color(0xFF33507A)),
                      ],
                      if (i == 2)
                        kutu(TurYeri.planBugun, 700, const Color(0xFF7A5533)),
                      kutu(null, 900, const Color(0xFF20262F)),
                    ],
                  ),
                ),
                Positioned.fill(child: TurKatmani(bitti: () => bitti++)),
              ],
            ),
          ),
        ),
      );
      final sekmeler = <int>[];
      for (var n = 1; n <= 6; n++) {
        sekmeler.add(sekme.value);
        await c.cek('tur-durak-$n');
        await c.bas(find.text(n == 6 ? 'Tamam' : 'İleri'));
        await c.bekle(kez: 3);
      }
      expect(sekmeler, [0, 0, 0, 0, 1, 2]);
      expect(bitti, 1);
      sekme.value = 0;
      await c.bitir();
    });
    testWidgets('yenilikler ve geç', (t) async {
      final c = await Cekim.kur(
        t,
        dil: _en,
        cihaz: a06,
        hazirla: (p) => _veri(p, (j) => j.remove('seenV4Tour')),
      );
      await c.bekle();
      if (find.byType(TurKatmani).evaluate().isNotEmpty) {
        await c.cek('tur-yeni');
        await c.bas(find.text('Show me'));
        await c.bekle();
        await c.cek('tur-yeni-2');
        await c.bas(find.text('Skip'));
        await c.bekle();
      }
      expect(find.byType(TurKatmani), findsNothing);
      await c.bitir();
    });
  });

  group('dar ekran, büyük yazı', () {
    const dar = (Size(360, 740), EdgeInsets.only(top: 24));
    Future<Cekim> kur(WidgetTester t, {Widget? ilk}) async {
      t.platformDispatcher.textScaleFactorTestValue = 1.3;
      addTearDown(t.platformDispatcher.clearTextScaleFactorTestValue);
      return Cekim.kur(t, ilk: ilk, dil: _en, cihaz: dar);
    }

    testWidgets('sayfalar', (t) async {
      var c = await kur(t, ilk: const SkorEkrani());
      await c.cek('dar-skor');
      await c.kaydir(620);
      await c.cek('dar-skor-2');
      await c.bitir();
      for (final (n, en) in [(28, 29), (112, 140)]) {
        c = await kur(t, ilk: const SeriEkrani());
        await t.runAsync(
          () => _veri(c.p, (j) {
            j['streak'] = n;
            j['bestStreak'] = en;
          }),
        );
        await c.bekle();
        await c.cek('dar-seri-$n');
        await c.bitir();
      }
      c = await kur(t, ilk: const SeriEkrani());
      await c.cek('dar-seri');
      await c.kaydir(560);
      await c.cek('dar-seri-2');
      await c.bitir();
    });
    testWidgets('yapraklar ve tur', (t) async {
      final c = await kur(t);
      for (final (ad, ac) in <(String, void Function(BuildContext))>[
        ('su', suYapragi),
        ('uyku', uykuYapragi),
        ('yatis', yatisYapragi),
        ('ogun', ogunYapragi),
        ('gorev', gorevYapragi),
      ]) {
        ac(_c(t));
        await c.bekle(kez: 4);
        await c.cek('dar-$ad');
        await _kapa(t, c);
      }
      rozetKutla(_c(t), id: 'month_streak', ad: '30-Day Streak', aciklama: '');
      await c.bekle(kez: 4);
      await c.cek('dar-kutla');
      await c.bitir();
    });
  });

  group('kutlama', () {
    Future<void> biri(
      WidgetTester t,
      Cekim c,
      String id,
      String ad,
      String soz,
    ) async {
      rozetKutla(_c(t), id: id, ad: ad, aciklama: soz);
      await c.bekle();
      await c.cek('kutla-$id');
    }

    testWidgets('rozetler', (t) async {
      final c = await Cekim.kur(t);
      rozetKutla(_c(t), id: 'week_streak', ad: '7 Günlük Seri', aciklama: '');
      await t.pump();
      for (var i = 0; i < 28; i++) {
        await t.pump(const Duration(milliseconds: 16));
      }
      await c.cek('kutla-inerken');
      await c.bekle(kez: 3);
      await c.bas(find.text('Devam et'));
      await biri(
        t,
        c,
        'week_streak',
        '7 Günlük Seri',
        'Rutinleri 7 gün üst üste tamamla',
      );
      await c.bas(find.text('Devam et'));
      await biri(
        t,
        c,
        'commitment',
        'Kararlılık',
        'Tüm verileri gir ve uygulamayı tamamen keşfet, kullanıma başla',
      );
      await c.bas(find.text('Devam et'));
      await biri(t, c, 'three_measures', 'Takipçi', '3 boy ölçümü kaydet');
      await c.bas(find.text('Rozetlerin'));
      expect(find.byType(BasarimEkrani), findsOneWidget);
      await c.bitir();
    });
    testWidgets('inç a06', (t) async {
      final c = await Cekim.kur(
        t,
        dil: _en,
        cihaz: a06,
        hazirla: (p) async => p.setUseImperial(true),
      );
      await biri(
        t,
        c,
        'first_cm',
        'First Centimeter',
        'Record 1 cm of total growth',
      );
      await c.bas(find.text('Continue'));
      await biri(
        t,
        c,
        'hundred_streak',
        '100-Day Streak',
        'Complete 100 days in a row',
      );
      await c.bitir();
    });
  });
}
