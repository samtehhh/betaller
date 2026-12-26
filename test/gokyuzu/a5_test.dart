import 'package:boyuzatma_app/gokyuzu/ekranlar/hareket.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/kitaplik.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/kitaplik_karo.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/rutin_kur.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/rutin_kur_simge.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/saglik.dart';
import 'package:boyuzatma_app/gokyuzu/eylem.dart';
import 'package:boyuzatma_app/gokyuzu/parcalar.dart';
import 'package:boyuzatma_app/models/routine.dart';
import 'package:boyuzatma_app/providers/app_provider.dart';
import 'package:boyuzatma_app/utils/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'cekim.dart';

Routine hareket(String id) =>
    Routine.fromJson(defaultRoutines.firstWhere((r) => r['id'] == id));

Routine canli(AppProvider p, String id) =>
    p.allRoutines.firstWhere((r) => r.id == id);

Future<Cekim> ac(
  WidgetTester t,
  String id, {
  (Size, EdgeInsets) cihaz = iphone,
  Locale dil = const Locale('tr'),
}) => Cekim.kur(
  t,
  ilk: HareketEkrani(hareket: hareket(id)),
  cihaz: cihaz,
  dil: dil,
);

void main() {
  setUpAll(cekimHazirla);
  kitaplikTestleri();
  rutinTestleri();
  saglikTestleri();
  buyukYaziTestleri();

  testWidgets('hareket video', (t) async {
    final c = await ac(t, 'cobra_stretch');
    await c.cek('hareket-1');
    await t.tap(find.text('Başlat'));
    await t.pump();
    for (var i = 0; i < 40; i++) {
      await t.pump(const Duration(milliseconds: 100));
    }
    await c.cek('hareket-sayac');
    expect(find.text('Duraklat'), findsOneWidget);
    await c.kaydir(560);
    await c.cek('hareket-2');
    await c.kaydir(700);
    await c.cek('hareket-3');
    await c.bas(find.text('Tamamladım'));
    expect(canli(c.p, 'cobra_stretch').completed, true);
    await t.pump(const Duration(seconds: 3));
    await c.cek('hareket-bitti');
    await c.bas(find.text('Bitti, geri al'));
    expect(canli(c.p, 'cobra_stretch').completed, false);
    await c.bitir();
  });

  testWidgets('hareket tekrar', (t) async {
    final c = await ac(t, 'pull_ups', cihaz: a06);
    await c.cek('hareket-iki-a06');
    await t.tap(find.text('Seti bitirdim'));
    await t.pump(const Duration(milliseconds: 400));
    await c.cek('hareket-dinlen');
    expect(find.textContaining('Dinlen, sonra 2'), findsOneWidget);
    await c.bas(find.text('Geç'));
    await c.bas(find.text('Seti bitirdim'));
    await c.bas(find.text('Geç'));
    await c.bas(find.text('Seti bitirdim'));
    await c.cek('hareket-setler-bitti');
    await c.bas(find.text('+1 set'));
    expect(find.text('Set 4'), findsOneWidget);
    await c.bitir();
  });

  testWidgets('hareket görselsiz', (t) async {
    final c = await ac(t, 'low_lunge_arch');
    await c.cek('hareket-gorselsiz');
    await c.kaydir(420);
    await c.cek('hareket-gorselsiz-2');
    await c.bitir();
  });

  testWidgets('hareket ingilizce', (t) async {
    final c = await ac(
      t,
      'single_leg_calf_raise',
      cihaz: (const Size(360, 760), a06.$2),
      dil: const Locale('en'),
    );
    await c.cek('hareket-en-360');
    await c.bitir();
  });

  testWidgets('hareket alışkanlık', (t) async {
    final c = await ac(t, 'water');
    await c.cek('hareket-su');
    await c.bitir();
  });

  testWidgets('hareket kendi', (t) async {
    final c = await Cekim.kur(t);
    final r = canli(c.p, 'custom_deneme');
    Navigator.of(
      t.element(find.byType(Scaffold).first),
    ).push(MaterialPageRoute<void>(builder: (_) => HareketEkrani(hareket: r)));
    await c.bekle();
    await c.cek('hareket-kendi');
    await c.bas(find.bySemanticsLabel('Hareketi sil'));
    await c.cek('hareket-sil');
    await c.bas(find.text('Sil'));
    expect(c.p.customRoutines, isEmpty);
    await c.bitir();
  });
}

void kitaplikTestleri() {
  testWidgets('kitaplik', (t) async {
    final c = await Cekim.kur(t, ilk: const KitaplikEkrani());
    await c.cek('kitaplik-1');
    await c.kaydir(620);
    await c.cek('kitaplik-2');
    await c.kaydir(1500);
    await c.cek('kitaplik-3');
    final durus = find.widgetWithText(Secenek, 'Duruş').last;
    await t.ensureVisible(durus);
    await c.bekle(kez: 1);
    await c.bas(durus);
    expect(t.widget<Secenek>(durus).secili, isTrue);
    await c.cek('kitaplik-durus');
    await c.bitir();
  });

  testWidgets('kitaplik arama', (t) async {
    final c = await Cekim.kur(t, ilk: const KitaplikEkrani(), cihaz: a06);
    await t.enterText(find.byType(TextField), 'asil');
    await c.bekle(kez: 3);
    expect(find.textContaining('hareket bulundu'), findsOneWidget);
    await c.cek('kitaplik-ara');
    await t.enterText(find.byType(TextField), 'zebra');
    await c.bekle(kez: 2);
    await c.cek('kitaplik-yok');
    await c.bas(find.text('Aramayı temizle'));
    await c.bas(find.text('Asılma').first);
    await c.cek('kitaplik-asilma');
    await c.bas(find.byType(HareketKarosu).first);
    expect(find.byType(HareketEkrani), findsOneWidget);
    await c.bitir();
  });

  testWidgets('kitaplik ingilizce', (t) async {
    final c = await Cekim.kur(
      t,
      ilk: const KitaplikEkrani(),
      dil: const Locale('en'),
      pro: false,
      dolu: false,
    );
    await c.kaydir(300);
    await c.cek('kitaplik-en');
    await c.bitir();
  });
}

void rutinTestleri() {
  testWidgets('rutin kur', (t) async {
    final c = await Cekim.kur(t);
    Navigator.of(
      t.element(find.byType(Scaffold).first),
    ).push(MaterialPageRoute<void>(builder: (_) => const RutinKurEkrani()));
    await c.bekle();
    await c.cek('rutin-bos');
    // Boş kaydetme: eksik alanlar kendi altında söylenir.
    await c.bas(find.text("Plan'a ekle"));
    await c.cek('rutin-hata');
    expect(find.text('Bir ad yaz'), findsOneWidget);
    expect(find.text('Birini seç'), findsOneWidget);
    await t.enterText(find.byType(TextField).first, 'Akşam yüzmesi');
    await c.bekle(kez: 2);
    t.testTextInput.hide();
    await c.bas(find.text('Egzersiz'));
    await c.cek('rutin-dolu');
    await t.dragFrom(
      t.getCenter(find.textContaining('Ne kadar')) + const Offset(60, 70),
      const Offset(-140, 0),
    );
    await c.bekle(kez: 3);
    await c.kaydir(500, icinde: find.byType(SingleChildScrollView).first);
    await c.bas(find.text('Tekrar'));
    await c.cek('rutin-alt');
    // Dolu formdan çıkarken sorar.
    await c.bas(find.bySemanticsLabel('Geri'));
    await c.cek('rutin-cik');
    await c.bas(find.text('Yazmaya devam et'));
    final once = c.p.customRoutines.length;
    await c.bas(find.text("Plan'a ekle"));
    expect(c.p.customRoutines.length, once + 1);
    final r = c.p.customRoutines.last;
    expect(r['title'], 'Akşam yüzmesi');
    expect(r['duration'], matches(RegExp(r'^\d+ dk$')));
    expect(r['duration'], isNot('10 dk'));
    expect(r['setsReps'], '3x10 tekrar');
    expect(r['icon'], '💪');
    expect(find.byType(RutinKurEkrani), findsNothing);
    await c.bitir();
  });

  testWidgets('rutin ücretsiz ingilizce', (t) async {
    final c = await Cekim.kur(
      t,
      ilk: const RutinKurEkrani(),
      pro: false,
      dil: const Locale('en'),
      cihaz: (const Size(360, 760), a06.$2),
    );
    await t.enterText(
      find.byType(TextField).first,
      'Morning power stretch at home',
    );
    t.testTextInput.hide();
    await c.bekle(kez: 2);
    await c.bas(find.text('Posture'));
    await c.cek('rutin-en');
    await c.bas(find.text('Add to plan'));
    expect(c.p.customRoutines.length, 1);
    await c.bitir();
  });

  testWidgets('rutin simgeleri', (t) async {
    final c = await Cekim.kur(
      t,
      ilk: Scaffold(
        body: SafeArea(
          child: Wrap(
            spacing: 14,
            runSpacing: 14,
            children: [
              for (final e in rutinSimgeleri('exercise'))
                SimgeKutusu(e, boy: 78),
            ],
          ),
        ),
      ),
    );
    await c.cek('rutin-simgeler');
    await c.bitir();
  });
}

void saglikTestleri() {
  final kay = find.byType(ListView).first;
  testWidgets('saglik dolu', (t) async {
    final c = await Cekim.kur(t, ilk: const SaglikEkrani());
    await c.cek('saglik-1');
    final once = c.p.todayCaffeine;
    await c.bas(find.text('Kahve'));
    expect(c.p.todayCaffeine, once + 95);
    await c.bas(find.text('Geri al'));
    expect(c.p.todayCaffeine, once);
    await c.bas(find.text('Kahve'));
    await c.bas(find.text('Başka'));
    await c.cek('saglik-miktar');
    await c.bas(find.text('Ekle'));
    expect(c.p.todayCaffeine, once + 155);
    await t.pump(const Duration(seconds: 4));
    await c.kaydir(430, icinde: kay);
    await c.bas(find.bySemanticsLabel('Stresli'));
    expect(c.p.todayStress, 4);
    if (find.text('Değiştir').evaluate().isNotEmpty) {
      await c.bas(find.text('Değiştir'));
    }
    await c.bas(find.text('Parçalı'));
    await t.enterText(
      find.byType(TextField),
      'Matematik sınavı vardı, maçta açıldım',
    );
    t.testTextInput.hide();
    await c.bekle(kez: 2);
    await c.cek('saglik-2');
    await c.bas(find.text('Kaydet'));
    expect(c.p.todayJournal!['mood'], 4);
    expect(c.p.todayJournal!['note'], startsWith('Matematik'));
    await t.pump(const Duration(seconds: 4));
    await c.kaydir(700, icinde: kay);
    await c.cek('saglik-3');
    await c.bas(find.text('14 gün'));
    await t.pump(const Duration(seconds: 1));
    await c.cek('saglik-14');
    await c.bas(find.bySemanticsLabel('Neden takip ediyoruz?'));
    await c.cek('saglik-bilgi');
    await c.bitir();
  });

  testWidgets('saglik sıfırla', (t) async {
    final c = await Cekim.kur(
      t,
      ilk: const SaglikEkrani(),
      cihaz: a06,
      hazirla: (p) async {
        p.resetTodayCaffeine();
        p.addCaffeine(130);
      },
    );
    await c.cek('saglik-a06');
    await c.bas(find.text('Sıfırla'));
    await c.cek('saglik-sil');
    await c.bas(find.text('Sil'));
    expect(c.p.todayCaffeine, 0);
    await c.bitir();
  });

  testWidgets('saglik gergin hafta', (t) async {
    final c = await Cekim.kur(
      t,
      ilk: const SaglikEkrani(),
      hazirla: (p) async {
        final b = DateTime.now();
        for (var i = 0; i < 7; i++) {
          final k = gunAnahtari(DateTime(b.year, b.month, b.day - i));
          p.stressByDate[k] = 5;
          p.caffeineByDate[k] = i == 2 ? 260 : 20;
        }
      },
    );
    await c.kaydir(1500, icinde: kay);
    await c.cek('saglik-gergin');
    await c.bas(find.byType(IkinciDugme).last);
    expect(find.byType(HareketEkrani), findsOneWidget);
    await c.bitir();
  });

  testWidgets('saglik saat sözleri', (t) async {
    // Saat gerçek saat olduğu için yatış ona göre kaydırılır.
    final s = DateTime.now().hour;
    for (final (ad, yatis) in [
      ('once', (s + 8) % 24),
      ('gec', (s + 23) % 24),
    ]) {
      final c = await Cekim.kur(
        t,
        ilk: const SaglikEkrani(),
        hazirla: (p) async => p.updateProfile(
          p.profile!.copyWith(bedtime: '${'$yatis'.padLeft(2, '0')}:00'),
        ),
      );
      await c.cek('saglik-saat-$ad');
      expect(
        find.textContaining(ad == 'once' ? 'önce bitir' : 'Yatış saatin geçti'),
        findsOneWidget,
      );
      await c.bitir();
    }
  });

  testWidgets('saglik boş ücretsiz', (t) async {
    final c = await Cekim.kur(
      t,
      ilk: const SaglikEkrani(),
      dolu: false,
      pro: false,
    );
    await c.cek('saglik-bos');
    await c.kaydir(900, icinde: kay);
    await c.cek('saglik-bos-2');
    await c.kaydir(-900, icinde: kay);
    await c.bas(find.text('Çay'));
    expect(c.p.todayCaffeine, 0);
    await c.bitir();
  });

  testWidgets('saglik ingilizce 360', (t) async {
    final c = await Cekim.kur(
      t,
      ilk: const SaglikEkrani(),
      dil: const Locale('en'),
      cihaz: (const Size(360, 760), a06.$2),
    );
    await c.cek('saglik-en');
    await c.kaydir(480, icinde: kay);
    await c.cek('saglik-en-2');
    await c.bitir();
  });
}

/// Yazı 1,3 kat büyükken 360 genişlikte hiçbir ekran taşmaz.
void buyukYaziTestleri() {
  final dar = (const Size(360, 760), a06.$2);
  for (final (ad, ekran, dy) in <(String, Widget, double)>[
    ('hareket', HareketEkrani(hareket: hareket('cobra_stretch')), 500),
    ('kitaplik', const KitaplikEkrani(), 500),
    ('rutin', const RutinKurEkrani(), 500),
    ('saglik', const SaglikEkrani(), 900),
  ]) {
    testWidgets('büyük yazı $ad', (t) async {
      t.platformDispatcher.textScaleFactorTestValue = 1.3;
      addTearDown(t.platformDispatcher.clearTextScaleFactorTestValue);
      final c = await Cekim.kur(t, ilk: ekran, cihaz: dar);
      await c.cek('buyuk-$ad');
      await c.kaydir(dy);
      await c.cek('buyuk-$ad-2');
      await c.bitir();
    });
  }
}
