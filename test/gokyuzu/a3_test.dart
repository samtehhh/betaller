import 'dart:io';

import 'package:boyuzatma_app/gokyuzu/ekranlar/basarim.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/durus.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/durus_cekul.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/durus_test.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/fotograf.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/fotograf_cek.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/fotograf_liste.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/fotograf_parca.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/fotograf_ustuste.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/hareket.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/paywall.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/rapor.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/rapor_direk.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/rapor_paylas.dart';
import 'package:boyuzatma_app/gokyuzu/eylem.dart';
import 'package:boyuzatma_app/gokyuzu/parcalar.dart';
import 'package:boyuzatma_app/gokyuzu/yollar.dart';
import 'package:boyuzatma_app/providers/app_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image_picker/image_picker.dart' show ImageSource;
import 'package:intl/intl.dart' show DateFormat;

import 'cekim.dart';

DateTime once(int g) {
  final n = DateTime.now();
  return DateTime(n.year, n.month, n.day - g);
}

/// Demo çiftinin arasına üç fotoğraf daha koyar.
Future<void> cokFoto(AppProvider p) async {
  final l = p.progressPhotos;
  if (l.length < 2) return;
  final a = l.first['path'], b = l.last['path'];
  for (final (i, (g, h)) in const [
    (90, 166.0),
    (58, 166.5),
    (30, 167.0),
  ].indexed) {
    l.insert(1 + i, {
      'id': 'ara_$i',
      'date': gunAnahtari(once(g)),
      'path': i == 0 ? a : b,
      'height': h,
    });
  }
}

Future<void> tekFoto(AppProvider p) async => p.progressPhotos.removeLast();

Finder ad(String s) => find.text(s);

void main() {
  setUpAll(cekimHazirla);
  raporTestleri();

  group('foto', () {
    testWidgets('dolu', (t) async {
      final c = await Cekim.kur(
        t,
        ilk: const FotografEkrani(),
        hazirla: cokFoto,
      );
      await c.cek('foto-1');
      // direği sürükle
      await t.drag(find.byType(UstUste), const Offset(110, 0));
      await c.bekle(kez: 2);
      await c.cek('foto-surukle');
      // 2. yan etkinken ortadaki kareye dokun: çift 27.. ile ara kare olur
      await c.kaydir(90);
      await c.cek('foto-2');
      final once_ = t.widget<FarkSatiri>(find.byType(FarkSatiri)).sonra['id'];
      await t.tap(
        find
            .descendant(
              of: find.byType(CiftSerit),
              matching: find.byType(FotoResim),
            )
            .at(2),
      );
      await c.bekle(kez: 2);
      final f = t.widget<FarkSatiri>(find.byType(FarkSatiri));
      expect(f.sonra['id'], isNot(once_));
      expect(f.sonra['height'], greaterThanOrEqualTo(f.once['height'] as num));
      await c.kaydir(420);
      await c.cek('foto-3');
      await c.kaydir(900);
      await c.cek('foto-4');
      await c.bitir();
    });

    testWidgets('yan yana', (t) async {
      final c = await Cekim.kur(
        t,
        ilk: const FotografEkrani(),
        hazirla: cokFoto,
        cihaz: a06,
      );
      await c.bas(ad('Yan yana'));
      expect(find.byType(YanYana), findsOneWidget);
      await c.cek('foto-yan');
      await c.bitir();
    });

    testWidgets('büyüt ve sil', (t) async {
      final c = await Cekim.kur(t, ilk: const FotografEkrani());
      await c.kaydir(700);
      await c.bas(find.byType(FotoSatiri).first);
      expect(find.byType(BuyukBak), findsOneWidget);
      await c.cek('foto-buyuk');
      await c.bas(find.bySemanticsLabel('Sil'));
      await c.cek('foto-sil');
      await c.bas(ad('Fotoğrafı sil'));
      expect(c.p.progressPhotos.length, 1);
      expect(find.byType(BuyukBak), findsNothing);
      await c.cek('foto-silindi');
      await c.bitir();
    });

    testWidgets('ekleme akışı', (t) async {
      final c = await Cekim.kur(t, ilk: const FotografEkrani());
      final kaynak = c.p.progressPhotos.last['path'] as String;
      final kaynaklar = <ImageSource>[];
      fotoAlici = (k) async {
        kaynaklar.add(k);
        return kaynak;
      };
      final xp = c.p.totalXP;
      await c.bas(ad('Yeni fotoğraf'));
      await c.cek('foto-rehber');
      await t.tap(ad('Fotoğraf çek'));
      await t.pump();
      await t.pump(const Duration(milliseconds: 500));
      await c.cek('foto-geri-sayim');
      await t.pump(const Duration(seconds: 1));
      await t.pump(const Duration(seconds: 1));
      await t.pump(const Duration(seconds: 1));
      await c.bekle();
      expect(kaynaklar, [ImageSource.camera]);
      await c.cek('foto-boy');
      await c.bas(find.bySemanticsLabel('Artır'));
      await c.bas(find.bySemanticsLabel(RegExp('Boyu yaz')));
      await c.cek('foto-boy-yaz');
      await t.enterText(find.byType(TextField), '300');
      await c.bas(ad('Tamam'));
      expect(find.textContaining('arasında olmalı'), findsOneWidget);
      await t.enterText(find.byType(TextField), '168,2');
      await c.bas(ad('Tamam'));
      await c.bas(ad('Fotoğrafı kaydet'));
      expect(c.p.progressPhotos.length, 3);
      expect(c.p.progressPhotos.last['height'], 168.2);
      expect(
        File(c.p.progressPhotos.last['path'] as String).existsSync(),
        isTrue,
      );
      expect(
        c.p.progressPhotos.last['path'],
        contains('/progress_photos/photo_'),
      );
      expect(c.p.totalXP, xp + 15);
      await c.bekle(kez: 25);
      await c.cek('foto-eklendi');
      await c.bitir();
    });

    testWidgets('dosyası kaybolan fotoğraf', (t) async {
      final c = await Cekim.kur(
        t,
        ilk: const FotografEkrani(),
        hazirla: (p) async =>
            p.progressPhotos.last['path'] = 'C:/yok/kayip_foto.jpg',
      );
      await c.cek('foto-kayip');
      await c.kaydir(600);
      await c.cek('foto-kayip-2');
      await c.bitir();
    });

    testWidgets('izin yok', (t) async {
      final c = await Cekim.kur(t, ilk: const FotografCek());
      fotoAlici = (_) async =>
          throw PlatformException(code: 'photo_access_denied');
      await c.bas(ad('Galeriden seç'));
      await c.cek('foto-izin');
      expect(ad('Fotoğraflara izin yok'), findsOneWidget);
      await c.bitir();
    });

    testWidgets('tek, boş, ücretsiz, inç', (t) async {
      var c = await Cekim.kur(t, ilk: const FotografEkrani(), hazirla: tekFoto);
      await c.cek('foto-tek');
      await c.bitir();
      c = await Cekim.kur(
        t,
        ilk: const FotografEkrani(),
        hazirla: (p) async => p.progressPhotos.clear(),
      );
      await c.cek('foto-bos');
      await c.kaydir(500);
      await c.cek('foto-bos-2');
      await c.bitir();
      c = await Cekim.kur(t, ilk: const FotografEkrani(), pro: false);
      await c.cek('foto-ucretsiz');
      await c.bas(ad('İkisini üst üste koy'));
      expect(find.byType(ProEkrani), findsOneWidget);
      await c.bitir();
      c = await Cekim.kur(
        t,
        ilk: const FotografEkrani(),
        dil: const Locale('en'),
        cihaz: (
          const Size(360, 740),
          const EdgeInsets.only(top: 28, bottom: 20),
        ),
        hazirla: (p) async {
          p.setUseImperial(true);
          await cokFoto(p);
        },
      );
      await c.cek('foto-inc');
      await c.kaydir(360);
      await c.cek('foto-inc-2');
      await c.bitir();
    });
  });

  group('durus', () {
    testWidgets('dolu', (t) async {
      final c = await Cekim.kur(
        t,
        ilk: const DurusEkrani(),
        hazirla: gercekCevap,
      );
      await c.cek('durus-1');
      await t.drag(find.byType(CekulluFoto), const Offset(40, 0));
      await c.bekle(kez: 2);
      await c.kaydir(500);
      await c.cek('durus-2');
      await c.kaydir(560);
      await c.cek('durus-3');
      await c.kaydir(560);
      await c.cek('durus-4');
      await c.kaydir(900);
      await c.cek('durus-5');
      // eski bir testi aç
      final gun = DateFormat('d MMM', 'tr').format(once(90));
      await c.bas(find.textContaining(gun).first);
      await c.bas(find.bySemanticsLabel('Testi sil'));
      await c.cek('durus-sil');
      await c.bas(ad('Testi sil').last);
      expect(c.p.postureAnalyses.length, 2);
      await c.bitir();
    });

    testWidgets('hareket ve nasıl', (t) async {
      final c = await Cekim.kur(
        t,
        ilk: const DurusEkrani(),
        hazirla: gercekCevap,
      );
      await c.bas(find.bySemanticsLabel('Test nasıl çalışır'));
      await c.cek('durus-nasil');
      await c.bas(ad('Tamam'));
      await c.kaydir(700);
      await c.bas(find.byType(HareketKaresi).first);
      expect(find.byType(HareketEkrani), findsOneWidget);
      await c.bitir();
    });

    testWidgets('test akışı', (t) async {
      final c = await Cekim.kur(
        t,
        ilk: const DurusEkrani(),
        hazirla: (p) async {
          kaynakFoto = p.progressPhotos.last['path'] as String;
          p.postureAnalyses.clear();
        },
      );
      fotoAlici = (_) async => kaynakFoto;
      await c.cek('durus-bos');
      await c.bas(ad('Testi başlat'));
      await c.cek('durus-test-1');
      await c.bas(ad('Galeriden seç'));
      await c.bekle(kez: 20);
      await c.cek('durus-test-2');
      // çıkış sorusu
      await c.bas(find.bySemanticsLabel('Testten çık'));
      await c.cek('durus-cik');
      await c.bas(ad('Teste devam et'));
      await c.bas(ad('Ancak geriye zorlarsam'));
      await c.bekle(kez: 2);
      await c.cek('durus-test-3');
      // geri dön, cevap duruyor, yine ilerle
      await c.bas(find.bySemanticsLabel('Geri').last);
      await c.cek('durus-test-geri');
      await c.bas(ad('Ancak geriye zorlarsam'));
      await c.bekle(kez: 2);
      await c.bas(ad('Belirgin şekilde öne kapanık'));
      await c.bekle(kez: 2);
      await c.bas(ad('Yumruk sığıyor'));
      await c.cek('durus-test-4');
      final xp = c.p.totalXP;
      await c.bas(ad('Puanımı gör'));
      await c.bekle();
      await c.cek('durus-sonuc');
      final k = c.p.postureAnalyses.single;
      expect(k['headPosScore'], 65);
      expect(k['kyphosisScore'], 40);
      expect(k['lordosisScore'], 50);
      expect(k['totalScore'], 52);
      expect(c.p.totalXP, greaterThanOrEqualTo(xp + 20));
      expect(File(k['path'] as String).existsSync(), isTrue);
      await c.bas(ad('Hareketlerini gör'));
      await c.cek('durus-ilk');
      await c.kaydir(1600);
      await c.cek('durus-ilk-2');
      await c.bitir();
    });

    testWidgets('ücretsiz, inç a06', (t) async {
      var c = await Cekim.kur(
        t,
        ilk: const DurusEkrani(),
        pro: false,
        cihaz: a06,
        dil: const Locale('en'),
      );
      await c.cek('durus-en');
      await c.kaydir(520);
      await c.cek('durus-en-2');
      await c.kaydir(700);
      await c.cek('durus-en-3');
      await c.bas(ad('Check again now'));
      expect(find.byType(ProEkrani), findsOneWidget);
      await c.bitir();
      c = await Cekim.kur(
        t,
        ilk: const DurusTesti(),
        dil: const Locale('en'),
        cihaz: (const Size(360, 640), const EdgeInsets.only(top: 24)),
      );
      fotoAlici = (_) async => kaynakFoto;
      await c.cek('durus-kucuk-1');
      await c.bas(ad('Choose from gallery'));
      await c.cek('durus-kucuk-2');
      await c.bitir();
    });
  });
}

/// Her günü dolu demo haftayı gerçek bir haftaya benzetir.
Future<void> degiskenHafta(AppProvider p) async {
  final n = DateTime.now();
  const pay = [.75, 1.0, .5, .9, .3, .6, .8];
  for (var g = 1; g < n.weekday; g++) {
    final k = gunAnahtari(once(g));
    final l = p.routineHistory[k];
    if (l == null) continue;
    final tut = (l.length * pay[(n.weekday - 1 - g) % 7]).round();
    p.routineHistory[k] = l.toList().sublist(0, tut);
  }
}

void raporTestleri() {
  group('rapor', () {
    testWidgets('dolu', (t) async {
      final c = await Cekim.kur(
        t,
        ilk: const RaporEkrani(),
        hazirla: degiskenHafta,
      );
      await c.cek('rapor-1');
      final d = t.widget<HaftaDiregi>(find.byType(HaftaDiregi));
      expect(d.secili, DateTime.now().weekday - 1);
      final r = t.getRect(find.byType(HaftaDiregi));
      await t.tapAt(Offset(r.left + r.width / 14, r.top + 60));
      await c.bekle(kez: 2);
      expect(t.widget<HaftaDiregi>(find.byType(HaftaDiregi)).secili, 0);
      await c.cek('rapor-gun');
      for (var i = 2; i < 6; i++) {
        await c.kaydir(600);
        await c.cek('rapor-$i');
      }
      await c.bas(find.textContaining('. seviyeye'));
      expect(find.byType(BasarimEkrani), findsOneWidget);
      await c.bitir();
    });

    testWidgets('önceki hafta', (t) async {
      final c = await Cekim.kur(t, ilk: const RaporEkrani(), cihaz: a06);
      final ilk = t.widget<AltSayfa>(find.byType(AltSayfa)).ad;
      await c.bas(find.bySemanticsLabel('Önceki hafta'));
      expect(ad('Geçen hafta'), findsOneWidget);
      expect(t.widget<AltSayfa>(find.byType(AltSayfa)).ad, isNot(ilk));
      await c.cek('rapor-gecen');
      await c.kaydir(600);
      await c.cek('rapor-gecen-2');
      await c.kaydir(-900);
      await c.bas(find.bySemanticsLabel('Sonraki hafta'));
      expect(ad('Bu hafta'), findsOneWidget);
      await c.bitir();
    });

    testWidgets('paylaş', (t) async {
      final c = await Cekim.kur(
        t,
        ilk: const RaporEkrani(),
        hazirla: degiskenHafta,
      );
      final yollar = <String>[];
      t.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        const MethodChannel('dev.fluttercommunity.plus/share'),
        (m) async {
          yollar.addAll([
            for (final x in (m.arguments as Map)['paths'] as List) '$x',
          ]);
          return 'ok';
        },
      );
      await c.bas(find.bySemanticsLabel('Haftayı paylaş'));
      await c.cek('rapor-paylas');
      await t.tap(ad('Paylaş'));
      for (var i = 0; i < 20 && yollar.isEmpty; i++) {
        await c.bekle(kez: 2);
      }
      expect(yollar, hasLength(1));
      File(yollar.single).copySync('$cikti/rapor-gorsel.png');
      await c.bekle();
      expect(find.byType(RaporKarti), findsNothing);
      await c.bitir();
    });

    testWidgets('odak ve yapraklar', (t) async {
      final c = await Cekim.kur(t, ilk: const RaporEkrani());
      await c.kaydir(620);
      await c.cek('rapor-odak');
      sekme.value = 0;
      await c.bas(find.byType(AnaDugme));
      expect(sekme.value, 2);
      await c.kaydir(300);
      await c.bas(ad('Su ekle'));
      expect(find.byType(BottomSheet), findsOneWidget);
      await t.tapAt(const Offset(200, 60));
      await c.bekle();
      await c.bas(ad('Uyku yaz'));
      expect(find.byType(BottomSheet), findsOneWidget);
      await c.bitir();
    });

    testWidgets('boş ve ücretsiz', (t) async {
      var c = await Cekim.kur(t, ilk: const RaporEkrani(), dolu: false);
      await c.cek('rapor-bos');
      await c.kaydir(600);
      await c.cek('rapor-bos-2');
      await c.bitir();
      c = await Cekim.kur(t, ilk: const RaporEkrani(), pro: false, cihaz: a06);
      await c.cek('rapor-ucretsiz');
      await c.kaydir(500);
      await c.cek('rapor-ucretsiz-2');
      await c.bas(ad('Raporun tamamını aç'));
      expect(find.byType(ProEkrani), findsOneWidget);
      await c.bitir();
    });

    testWidgets('inç', (t) async {
      final c = await Cekim.kur(
        t,
        ilk: const RaporEkrani(),
        dil: const Locale('en'),
        cihaz: (
          const Size(360, 740),
          const EdgeInsets.only(top: 28, bottom: 20),
        ),
        hazirla: (p) async => p.setUseImperial(true),
      );
      await c.cek('rapor-inc');
      await c.kaydir(560);
      await c.cek('rapor-inc-2');
      await c.kaydir(560);
      await c.cek('rapor-inc-3');
      await c.bitir();
    });

    testWidgets('büyük yazı', (t) async {
      t.platformDispatcher.textScaleFactorTestValue = 1.3;
      addTearDown(t.platformDispatcher.clearTextScaleFactorTestValue);
      const dar = (Size(360, 740), EdgeInsets.only(top: 28, bottom: 20));
      for (final (i, (e, n)) in const [
        (RaporEkrani(), 4),
        (FotografEkrani(), 3),
        (DurusEkrani(), 4),
        (FotografCek(), 1),
        (DurusTesti(), 1),
      ].indexed) {
        final c = await Cekim.kur(
          t,
          ilk: e,
          cihaz: dar,
          hazirla: degiskenHafta,
        );
        for (var k = 0; k < n; k++) {
          await c.cek('buyuk-$i-$k');
          if (k < n - 1) await c.kaydir(560);
        }
        await c.bitir();
      }
    });
  });
}

String kaynakFoto = 'assets/demo/posture_after.png';

/// Demo testlerini soruların verebildiği puanlara çeker.
Future<void> gercekCevap(AppProvider p) async {
  const c = [(40, 50, 40), (65, 50, 65), (65, 90, 65)];
  for (final (i, k) in p.postureAnalyses.indexed) {
    final (o, b, h) = c[i];
    k
      ..['kyphosisScore'] = o
      ..['lordosisScore'] = b
      ..['headPosScore'] = h
      ..['totalScore'] = ((o + b + h) / 3).round();
  }
}
