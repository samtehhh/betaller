import 'package:boyuzatma_app/gokyuzu/depo.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/boyum.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/boyum_karsilastir.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/boyum_rapor.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/olc.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/olcumler.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/paywall.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/fotograf.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/durus.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/rapor.dart';
import 'package:boyuzatma_app/gokyuzu/yollar.dart';
import 'package:boyuzatma_app/gokyuzu/eylem.dart';
import 'package:boyuzatma_app/gokyuzu/parcalar.dart';
import 'package:boyuzatma_app/gokyuzu/tema.dart';
import 'package:boyuzatma_app/models/height_record.dart';
import 'package:boyuzatma_app/models/user_profile.dart';
import 'package:boyuzatma_app/providers/app_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'cekim.dart';

const _boyum = Scaffold(backgroundColor: Renk.zemin, body: BoyumSayfa());
const _dar = (Size(360, 740), EdgeInsets.only(top: 28, bottom: 0));

UserProfile _kisi(int yas, {String cins = 'male', double boy = 168}) {
  final n = DateTime.now();
  return UserProfile(
    name: 'User',
    gender: cins,
    birthDate: gunAnahtari(DateTime(n.year - yas, n.month - 3, 10)),
    currentHeight: boy,
    weight: 58,
    fatherHeight: 178,
    motherHeight: 165,
    createdAt: n,
  );
}

String _once(int g) {
  final n = DateTime.now();
  return gunAnahtari(DateTime(n.year, n.month, n.day - g));
}

Future<void> _sahne(Cekim c, WidgetTester t) async {
  for (var i = 0; i < 24; i++) {
    await t.pump(const Duration(milliseconds: 100));
  }
  await c.bekle(kez: 2);
}

Future<void> _boyaYaz(Cekim c, WidgetTester t, String s) async {
  await t.enterText(find.byType(EditableText).first, s);
  await c.bas(find.text('Tamam'));
}

void main() {
  setUpAll(cekimHazirla);

  testWidgets('ölç', (t) async {
    final c = await Cekim.kur(t, ilk: const OlcEkrani());
    await c.bekle();
    await c.cek('olc-1');
    // direk aşağı çekilince değer artar
    final g = await t.startGesture(const Offset(80, 420));
    for (var i = 0; i < 10; i++) {
      await g.moveBy(const Offset(0, 9));
      await t.pump(const Duration(milliseconds: 16));
    }
    await c.cek('olc-surukle');
    await t.pump(const Duration(milliseconds: 200));
    await g.up();
    await c.bekle(kez: 3);
    await c.bas(find.text('Topuk, kalça, sırt duvarda'));
    await c.cek('olc-2');
    await t.tap(find.byType(AnaDugme));
    for (var i = 0; i < 30; i++) {
      await t.pump(const Duration(milliseconds: 16));
    }
    await c.cek('olc-basis');
    await c.bekle(kez: 5);
    await c.cek('olc-sonuc');
    await c.bitir();
  });

  testWidgets('boyum', (t) async {
    final c = await Cekim.kur(t);
    await c.bas(find.text('Boyum').last);
    await c.bekle();
    await c.cek('boyum-1');
    await c.bas(find.text('6 ay'));
    await c.cek('boyum-6ay');
    final g = await t.startGesture(const Offset(200, 300));
    await g.moveBy(const Offset(-30, 0));
    await g.moveBy(const Offset(-30, 0));
    await t.pump(const Duration(milliseconds: 50));
    await c.cek('boyum-gez');
    await g.up();
    await c.bekle(kez: 2);
    for (var i = 2; i < 6; i++) {
      await c.kaydir(560);
      await c.cek('boyum-$i');
    }
    await c.bas(find.text('Raporu ailene gönder'));
    await c.bekle();
    await c.cek('boyum-rapor');
    await c.bitir();
  });

  testWidgets('ölç: elle yaz, 3 cm sorusu, üstüne yazma', (t) async {
    final c = await Cekim.kur(t, ilk: const OlcEkrani());
    final n0 = c.p.heightRecords.length;
    await c.bas(find.text('Elle yaz'));
    await c.cek('olc-elle');
    await _boyaYaz(c, t, '172,5');
    await t.tap(find.byType(AnaDugme));
    await c.bekle(kez: 3);
    await c.cek('olc-soru');
    expect(c.p.latestHeight, 167.4);
    await c.bas(find.text('Tekrar bakayım'));
    expect(c.p.latestHeight, 167.4);
    await t.tap(find.byType(AnaDugme));
    await c.bekle(kez: 3);
    await t.tap(find.text('Evet, kaydet'));
    await _sahne(c, t);
    expect(c.p.latestHeight, 172.5);
    expect(c.p.heightRecords.length, n0, reason: 'bugünün üstüne yazar');
    expect(c.p.profile!.currentHeight, 172.5);
    expect(Depo.i.olcumSaati(_once(0)), isNotNull);
    await c.bitir();
  });

  testWidgets('ölç: geçmiş gün güncel boyu değiştirmez', (t) async {
    final c = await Cekim.kur(t, ilk: const OlcEkrani());
    final n0 = c.p.heightRecords.length;
    await c.bas(find.textContaining('Bugün, '));
    await c.cek('olc-takvim');
    final dun = DateTime.now().subtract(const Duration(days: 10));
    if (dun.month != DateTime.now().month) {
      await c.bas(find.bySemanticsLabel('Önceki ay'));
    }
    await c.bas(find.text('${dun.day}').last);
    await c.cek('olc-eski');
    await t.tap(find.byType(AnaDugme));
    await _sahne(c, t);
    expect(c.p.heightRecords.length, n0 + 1);
    expect(c.p.heightRecords.any((r) => r.date == gunAnahtari(dun)), isTrue);
    expect(c.p.latestHeight, 167.4);
    await c.cek('olc-eski-sonuc');
    await c.bitir();
  });

  testWidgets('ölç: zorunlu ve bir kez erteleme', (t) async {
    final c = await Cekim.kur(
      t,
      cihaz: a06,
      ilk: const OlcEkrani(zorunlu: true),
      hazirla: (p) async {
        p.deleteHeightRecord(_once(0));
        p.deleteHeightRecord(_once(30));
        p.deleteHeightRecord(_once(58));
      },
    );
    expect(find.bySemanticsLabel('Kapat'), findsNothing);
    expect(c.p.measureGateDue, isTrue);
    await c.cek('olc-zorunlu');
    await c.bas(find.text('Bugün ölçemiyorum'));
    expect(c.p.measureGateDue, isFalse);
    expect(c.p.canPostponeMeasure, isFalse);
    await c.bitir();
  });

  testWidgets('ölç: ilk ölçüm, 360 dp, büyük yazı', (t) async {
    t.platformDispatcher.textScaleFactorTestValue = 1.3;
    addTearDown(t.platformDispatcher.clearTextScaleFactorTestValue);
    final c = await Cekim.kur(
      t,
      cihaz: _dar,
      dolu: false,
      ilk: const OlcEkrani(),
      hazirla: (p) async => p.setProfile(_kisi(15)),
    );
    await c.cek('olc-ilk');
    await t.tap(find.byType(AnaDugme));
    await _sahne(c, t);
    expect(c.p.heightRecords.length, 1);
    await c.cek('olc-ilk-sonuc');
    await c.bitir();
  });

  testWidgets('ölç ve boyum: ingilizce, inç', (t) async {
    final c = await Cekim.kur(
      t,
      dil: const Locale('en'),
      hazirla: (p) async => p.setUseImperial(true),
      ilk: const OlcEkrani(),
    );
    await c.cek('en-olc');
    await c.bas(find.text('Type it'));
    await c.cek('en-elle');
    await c.bitir();
    final d = await Cekim.kur(
      t,
      ilk: _boyum,
      dil: const Locale('en'),
      hazirla: (p) async => p.setUseImperial(true),
    );
    await d.cek('en-boyum-1');
    for (var i = 2; i < 5; i++) {
      await d.kaydir(600);
      await d.cek('en-boyum-$i');
    }
    await d.bitir();
  });

  testWidgets('boyum: ücretsiz, A06', (t) async {
    final c = await Cekim.kur(t, cihaz: a06, pro: false, ilk: _boyum);
    await c.bekle(kez: 3);
    await c.cek('pro-1');
    expect(find.textContaining('Yılda 5,7'), findsNothing);
    await c.bas(find.text('Senin yıllık hızını gör'));
    expect(find.byType(ProEkrani), findsOneWidget);
    Navigator.of(t.element(find.byType(ProEkrani))).pop();
    await c.bekle(kez: 3);
    await c.kaydir(520);
    await c.cek('pro-2');
    await c.bas(find.text('Aralığını gör'));
    expect(find.byType(ProEkrani), findsOneWidget);
    Navigator.of(t.element(find.byType(ProEkrani))).pop();
    await c.bekle(kez: 3);
    await c.kaydir(2000);
    await c.bas(find.text('Raporu ailene gönder'));
    expect(find.byType(ProEkrani), findsOneWidget);
    await c.bitir();
  });

  testWidgets('boyum: kaynak, karşılaştırma, rapor gönder', (t) async {
    final gonderilen = <MethodCall>[];
    t.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      const MethodChannel('dev.fluttercommunity.plus/share'),
      (m) async {
        gonderilen.add(m);
        return 'ok';
      },
    );
    final c = await Cekim.kur(t, cihaz: a06);
    await c.bas(find.text('Boyum').last);
    await c.kaydir(420);
    await c.bas(find.textContaining('nereden geliyor'));
    await c.bekle();
    await c.cek('kaynak');
    await t.tapAt(const Offset(190, 60));
    await c.bekle(kez: 3);
    await c.bas(find.textContaining('sıradasın'));
    expect(find.byType(KarsilastirEkrani), findsOneWidget);
    await c.cek('karsi-1');
    await c.kaydir(600);
    await c.cek('karsi-2');
    await c.kaydir(600);
    await c.cek('karsi-3');
    Navigator.of(t.element(find.byType(KarsilastirEkrani))).pop();
    await c.bekle(kez: 3);
    await c.kaydir(3000);
    await c.bas(find.text('Raporu ailene gönder'));
    expect(find.byType(AileRaporuEkrani), findsOneWidget);
    await c.kaydir(400);
    await c.cek('rapor-alt');
    await t.tap(find.text('Gönder'));
    await c.bekle(kez: 14);
    expect(gonderilen, isNotEmpty);
    expect('${gonderilen.first.arguments}', contains('boy-raporu.png'));
    await c.bitir();
  });

  for (final (ad, kur) in <(String, Future<void> Function(AppProvider))>[
    (
      'yetiskin',
      (p) async {
        p.setProfile(_kisi(24, boy: 176));
        p.addHeightRecord(HeightRecord(date: _once(60), height: 175.4));
        p.addHeightRecord(HeightRecord(date: _once(0), height: 176));
      },
    ),
    (
      'tek',
      (p) async {
        p.setProfile(_kisi(13, cins: 'female', boy: 154));
        p.addHeightRecord(HeightRecord(date: _once(3), height: 154));
        p.deleteHeightRecord(_once(0));
      },
    ),
    (
      'bos',
      (p) async {
        p.setProfile(_kisi(16));
        p.deleteHeightRecord(_once(0));
      },
    ),
  ]) {
    testWidgets('boyum: $ad', (t) async {
      final c = await Cekim.kur(
        t,
        cihaz: _dar,
        dolu: false,
        hazirla: kur,
        ilk: _boyum,
      );
      await c.bekle(kez: 3);
      await c.cek('$ad-1');
      for (var i = 2; i < 5; i++) {
        await c.kaydir(520);
        await c.cek('$ad-$i');
      }
      await c.kaydir(-4000);
      await c.bas(find.text('6 ay'));
      await c.cek('$ad-6ay');
      await c.bitir();
    });
  }

  testWidgets('boyum: 360 dp, büyük yazı', (t) async {
    t.platformDispatcher.textScaleFactorTestValue = 1.3;
    addTearDown(t.platformDispatcher.clearTextScaleFactorTestValue);
    final c = await Cekim.kur(t, cihaz: _dar);
    await c.bas(find.text('Boyum').last);
    await c.cek('buyuk-1');
    for (var i = 2; i < 6; i++) {
      await c.kaydir(520);
      await c.cek('buyuk-$i');
    }
    await c.bitir();
  });

  testWidgets('ölçümler: gör, düzelt, sil', (t) async {
    final c = await Cekim.kur(t, ilk: const OlcumlerEkrani());
    await c.bekle();
    await c.cek('olcumler-1');
    await c.kaydir(500);
    await c.cek('olcumler-2');
    await c.kaydir(-2000);
    await c.bas(
      find.text('25 Kasım').evaluate().isEmpty
          ? find.text('167,0')
          : find.text('25 Kasım'),
    );
    await c.cek('olcumler-menu');
    await c.bas(find.text('Boyu düzelt'));
    await _boyaYaz(c, t, '166,9');
    expect(c.p.heightRecords.any((r) => r.height == 166.9), isTrue);
    expect(c.p.heightRecords.length, 7);
    expect(c.p.latestHeight, 167.4);
    await c.bekle(kez: 8);
    // kaydırınca sorar; vazgeçince kalır
    await t.drag(find.text('166,9'), const Offset(-220, 0));
    await c.bekle(kez: 2);
    await c.cek('olcumler-sil');
    await t.tapAt(const Offset(190, 80));
    await c.bekle(kez: 3);
    expect(c.p.heightRecords.length, 7);
    await t.drag(find.text('166,9'), const Offset(-220, 0));
    await c.bekle(kez: 2);
    await c.bas(find.text('Sil').last);
    await c.bekle(kez: 3);
    expect(c.p.heightRecords.length, 6);
    await c.cek('olcumler-silindi');
    await c.bitir();
  });

  testWidgets('ölçümler: tek, boş ve çok', (t) async {
    var c = await Cekim.kur(
      t,
      cihaz: a06,
      dolu: false,
      ilk: const OlcumlerEkrani(),
      hazirla: (p) async {
        p.setProfile(_kisi(16));
        p.addHeightRecord(HeightRecord(date: _once(0), height: 168));
      },
    );
    await c.cek('olcumler-tek');
    await c.bas(find.text('168,0'));
    await c.bas(find.text('Ölçümü sil'));
    await c.bas(find.text('Sil').last);
    await c.bekle();
    expect(c.p.heightRecords, isEmpty);
    expect(c.p.profile!.currentHeight, 168);
    await c.cek('olcumler-bos');
    await c.bitir();
    c = await Cekim.kur(
      t,
      cihaz: _dar,
      ilk: const OlcumlerEkrani(),
      hazirla: (p) async {
        for (var i = 1; i < 26; i++) {
          p.addHeightRecord(
            HeightRecord(
              date: _once(i * 7),
              height: 167.4 - i * .1 + (i % 5 == 0 ? .3 : 0),
            ),
          );
        }
      },
    );
    await c.cek('olcumler-cok');
    await c.kaydir(900);
    await c.cek('olcumler-cok2');
    await c.bitir();
  });

  testWidgets('geçmiş boylar', (t) async {
    final c = await Cekim.kur(
      t,
      cihaz: a06,
      ilk: const GecmisBoylarEkrani(),
      hazirla: (p) async =>
          p.savePastHeights({...p.pastHeights, 5: 110.0}..remove(12)),
    );
    await c.bekle(kez: 3);
    await c.cek('gecmis-1');
    await c.bas(find.text('Ekle').first);
    await c.cek('gecmis-yaz');
    await _boyaYaz(c, t, '149,6');
    await c.cek('gecmis-2');
    await t.binding.handlePopRoute();
    await c.bekle(kez: 3);
    await c.cek('gecmis-cik');
    await c.bas(find.text('Burada kal'));
    await c.kaydir(500);
    await c.cek('gecmis-3');
    expect(c.p.pastHeights.containsKey(12), isFalse);
    await c.bas(find.text('Kaydet'));
    expect(c.p.pastHeights[12], 149.6);
    expect(c.p.pastHeights[5], 110.0, reason: 'görünmeyen yaş korunur');
    await c.bitir();
  });

  testWidgets('geçmiş boylar: boş', (t) async {
    final c = await Cekim.kur(
      t,
      dolu: false,
      cihaz: _dar,
      ilk: const GecmisBoylarEkrani(),
      hazirla: (p) async => p.setProfile(_kisi(14, boy: 160)),
    );
    await c.cek('gecmis-bos');
    await c.bitir();
  });

  testWidgets('boyum: her giriş yerine gider', (t) async {
    final c = await Cekim.kur(t);
    await c.bas(find.text('Boyum').last);
    await c.bekle(kez: 2);
    Future<void> ac(String yazi, Type sayfa) async {
      final f = find.text(yazi);
      await t.scrollUntilVisible(
        f,
        300,
        scrollable: find.byType(Scrollable).first,
      );
      await Scrollable.ensureVisible(t.element(f), alignment: .4);
      await c.bekle(kez: 2);
      await c.bas(f);
      expect(find.byType(sayfa), findsOneWidget, reason: yazi);
      Navigator.of(t.element(find.byType(sayfa))).pop();
      await c.bekle(kez: 2);
    }

    await ac('Ölç', OlcEkrani);
    await ac('Hepsi', OlcumlerEkrani);
    await ac('Eski boyların', GecmisBoylarEkrani);
    await ac('2 fotoğraf', FotografEkrani);
    await ac('Duruş', DurusEkrani);
    await ac('Bu hafta', RaporEkrani);
    await c.kaydir(-900);
    final f = find.text('Düzenle');
    await Scrollable.ensureVisible(t.element(f), alignment: .4);
    await c.bekle(kez: 2);
    await c.bas(f);
    expect(sekme.value, 3);
    await c.bitir();
  });

  testWidgets('ölç: zorunlu kaydı kapıyı kapatır, Boyuma bak', (t) async {
    final c = await Cekim.kur(t);
    olcAc(t.element(find.byType(Scaffold).first), zorunlu: true);
    await c.bekle(kez: 3);
    // geri tuşu kapatmaz
    await t.binding.handlePopRoute();
    await c.bekle(kez: 2);
    expect(find.byType(OlcEkrani), findsOneWidget);
    await c.bas(find.bySemanticsLabel('0,1 artır'));
    await t.tap(find.textContaining('kaydet'));
    await _sahne(c, t);
    expect(c.p.latestHeight, 167.5);
    await c.bas(find.text('Boyuma bak'));
    expect(find.byType(OlcEkrani), findsNothing);
    expect(sekme.value, 1);
    await c.bekle(kez: 3);
    // çizgide gezinme o günün boyunu yazar
    expect(find.text('167,5'), findsWidgets);
    final g = await t.startGesture(const Offset(120, 300));
    await g.moveBy(const Offset(-30, 0));
    await g.moveBy(const Offset(-20, 0));
    await t.pump(const Duration(milliseconds: 40));
    expect(find.textContaining(' yaş'), findsWidgets);
    await c.cek('boyum-gez21');
    await g.up();
    await c.bitir();
  });

  testWidgets('tablet', (t) async {
    const tb = (Size(820, 1180), EdgeInsets.only(top: 24, bottom: 20));
    for (final (ad, w) in <(String, Widget)>[
      ('tab-olc', const OlcEkrani()),
      ('tab-boyum', _boyum),
      ('tab-olcumler', const OlcumlerEkrani()),
      ('tab-gecmis', const GecmisBoylarEkrani()),
    ]) {
      final c = await Cekim.kur(t, cihaz: tb, ilk: w);
      await c.cek(ad);
      if (ad == 'tab-boyum') {
        await c.kaydir(800);
        await c.cek('tab-boyum-2');
      }
      await c.bitir();
    }
  });

  testWidgets('boyum: anne baba boyu bilinmiyor', (t) async {
    final c = await Cekim.kur(
      t,
      cihaz: a06,
      ilk: _boyum,
      dolu: false,
      hazirla: (p) async => p.setProfile(
        _kisi(
          16,
        ).copyWith(motherHeightUnknown: true, fatherHeightUnknown: true),
      ),
    );
    await c.kaydir(520);
    await c.cek('aile-yok');
    expect(find.text('Annen'), findsNothing);
    await c.bitir();
  });
}
