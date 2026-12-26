// Bütün ekranları verilen dillerde gezer: kare alır, taşmayı, kesilen yazıyı
// ve çevrilmemiş metni listeler. Tanım verilmezse yalnız Almancayı hızlı gezer.
//
// flutter test --no-pub test/gokyuzu/gezi_test.dart \
//   --dart-define=OUT=<klasör> --dart-define=DIL=de,ja --dart-define=CIHAZ=se
import 'dart:io';

import 'package:boyuzatma_app/gokyuzu/baslangic/akis.dart';
import 'package:boyuzatma_app/gokyuzu/dil/ceviri.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/ayar_dil.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/boyum_rapor.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/plan_hafta_menu.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/plan_seviye.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/yapraklar.dart';
import 'package:boyuzatma_app/gokyuzu/kabuk.dart';
import 'package:boyuzatma_app/gokyuzu/tema.dart';
import 'package:boyuzatma_app/gokyuzu/yollar.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'baslangic_yurut.dart';
import 'cekim.dart';

const _dil = String.fromEnvironment('DIL', defaultValue: 'de');
const _cihaz = String.fromEnvironment('CIHAZ', defaultValue: 'iphone');
const _kareli = bool.hasEnvironment('OUT');
const _yaziYeri = String.fromEnvironment('YAZI');
const _bolum = String.fromEnvironment(
  'BOLUM',
  defaultValue: 'uygulama,sorular',
);

const _cihazlar = {
  'iphone': iphone,
  'a06': a06,
  'se': (Size(375, 667), EdgeInsets.only(top: 20)),
  'promax': (Size(440, 956), EdgeInsets.only(top: 62, bottom: 34)),
  'ipad': (Size(1032, 1376), EdgeInsets.only(top: 24, bottom: 20)),
  'ipadmini': (Size(744, 1133), EdgeInsets.only(top: 24, bottom: 20)),
};

Locale _yer(String s) => s == 'zh_Hant'
    ? const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant')
    : Locale(s);

/// Latin dışı harfler telefonda sistem yazısıyla çizilir; burada Windows'un
/// yazıları yerini tutar.
Future<void> _yaziYukle(String dil) async {
  const yazi = {
    'ar': ['SegoeUI-Regular', 'SegoeUI-Bold'],
    'hi': ['NirmalaUI-Regular', 'NirmalaUI-Bold'],
    'th': ['Leelawadee-Regular', 'Leelawadee-Bold'],
    'ja': ['YuGothic-Regular', 'YuGothic-Bold'],
    'ko': ['Malgun-Regular', 'Malgun-Bold'],
    'zh': ['YaHei-Regular', 'YaHei-Bold'],
    'zh_Hant': ['JhengHei-Regular', 'JhengHei-Bold'],
  };
  final y = yazi[dil];
  yaziYedek = ['Inter', if (y != null && _yaziYeri != '') 'Yedek-$dil'];
  if (y == null || _yaziYeri == '') return;
  final f = FontLoader('Yedek-$dil');
  for (final ad in y) {
    final d = File('$_yaziYeri/$ad.ttf');
    if (d.existsSync()) {
      f.addFont(Future.value(ByteData.view(d.readAsBytesSync().buffer)));
    }
  }
  await f.load();
}

void main() {
  setUpAll(cekimHazirla);
  final boy = _cihazlar[_cihaz]!;

  for (final dil in _dil.split(',')) {
    final rapor = <String>{};

    /// Görünen yazılardan kesilen ve okunmayacak kadar küçülenler.
    void tara(WidgetTester t, String ad) {
      final ekran = Offset.zero & t.view.physicalSize / t.view.devicePixelRatio;
      for (final e in find.byType(RichText).evaluate()) {
        final r = e.renderObject;
        if (r is! RenderParagraph || !r.attached || !r.hasSize) continue;
        final m = r.getTransformTo(null);
        final yer = MatrixUtils.transformRect(m, Offset.zero & r.size);
        if (!yer.overlaps(ekran)) continue;
        final s = r.text.toPlainText();
        if (r.didExceedMaxLines) rapor.add('KESİK $ad: $s');
        final o = m.getMaxScaleOnAxis();
        final p = r.text.style?.fontSize ?? 14;
        if (o < .72 && p * o < 12.5) {
          rapor.add('KÜÇÜK $ad: ${(p * o).toStringAsFixed(1)} $s');
        }
      }
    }

    Future<void> durak(Cekim c, String ad, {int kaydir = 5}) async {
      for (var i = 0; i <= kaydir; i++) {
        tara(c.t, ad);
        if (_kareli) await c.cek('$dil/$_cihaz/$ad-$i');
        if (i == kaydir) break;
        final k = find.byType(Scrollable).hitTestable().evaluate().where((e) {
          final s = (e as StatefulElement).state as ScrollableState;
          return s.position.axis == Axis.vertical &&
              s.position.hasContentDimensions &&
              s.position.pixels < s.position.maxScrollExtent - 2;
        }).toList();
        if (k.isEmpty) break;
        final p =
            ((k.last as StatefulElement).state as ScrollableState).position;
        p.jumpTo(
          (p.pixels + p.viewportDimension * .8).clamp(0, p.maxScrollExtent),
        );
        await c.bekle(kez: 2);
      }
    }

    /// Hataları toplar, testi durdurmaz.
    Future<void> topla(WidgetTester t, Future<void> Function() is_) async {
      final eski = FlutterError.onError;
      var yer = '';
      FlutterError.onError = (d) {
        final s = d.exceptionAsString().split('\n').first;
        if (s.contains('overflowed')) {
          final w = RegExp(r'\w+\.dart:\d+').firstMatch('$d')?[0] ?? '';
          rapor.add('TAŞMA $yer $w: $s');
        } else {
          eski?.call(d);
        }
      };
      try {
        await is_();
      } finally {
        FlutterError.onError = eski;
      }
    }

    void yaz(String bolum) {
      final eksik = {...?eksikMetinler};
      eksikMetinler = null;
      final s = [
        ...rapor.toList()..sort(),
        for (final e in eksik) 'ÇEVRİLMEMİŞ $e',
      ];
      if (_kareli) {
        File('$cikti/$dil/$_cihaz/rapor-$bolum.txt')
          ..createSync(recursive: true)
          ..writeAsStringSync(s.join('\n'));
      }
      debugPrint('$dil $_cihaz $bolum: ${s.length}');
      // İngilizce anahtarın kendisi doğru çeviri olabilir; o da dosyada durur.
      expect(eksik, isEmpty, reason: 'çevrilmemiş metin');
      expect(rapor.where((r) => r.startsWith('TAŞMA')), isEmpty);
    }

    if (_bolum.contains('uygulama')) {
      testWidgets('uygulama $dil', (t) async {
        await t.runAsync(() => _yaziYukle(dil));
        eksikMetinler = {};
        await topla(t, () async {
          final c = await Cekim.kur(t, cihaz: boy, dil: _yer(dil));
          final n = find.byType(Kabuk).evaluate().first;
          for (var i = 0; i < 4; i++) {
            sekme.value = i;
            await c.bekle();
            await durak(c, 'sekme-$i', kaydir: 7);
          }
          for (var i = 1; i < 3; i++) {
            sekme.value = 2;
            planSekmesi.value = i;
            await c.bekle();
            await durak(c, 'plan-$i');
          }
          final hareket = c.p.allRoutines.first;
          final sayfalar = <String, void Function()>{
            'olc': () => olcAc(n),
            'olcumler': () => olcumlerAc(n),
            'gecmis': () => gecmisBoylarAc(n),
            'skor': () => skorAc(n),
            'seri': () => seriAc(n),
            'fotograf': () => fotografAc(n),
            'durus': () => durusAc(n),
            'rapor': () => raporAc(n),
            'hareket': () => hareketAc(n, hareket),
            'kitaplik': () => kitaplikAc(n),
            'rutin': () => rutinKurAc(n),
            'beslenme-0': () => beslenmeAc(n),
            'beslenme-1': () => beslenmeAc(n, bolum: 1),
            'beslenme-2': () => beslenmeAc(n, bolum: 2),
            'beslenme-3': () => beslenmeAc(n, bolum: 3),
            'tarif': () => tarifAc(n),
            'menu': () => sayfaAc(n, const HaftaMenuEkrani()),
            'saglik': () => saglikAc(n),
            'okuma': () => okumaAc(n),
            'bildirim': () => bildirimAc(n),
            'cevaplar': () => cevaplarAc(n),
            'basarim': () => basarimAc(n),
            'ayar': () => ayarAc(n),
            'profil': () => profilDuzenleAc(n),
            'aile': () => aileRaporuAc(n),
            'y-su': () => suYapragi(n),
            'y-uyku': () => uykuYapragi(n),
            'y-yatis': () => yatisYapragi(n),
            'y-ogun': () => ogunYapragi(n),
            'y-dil': () => dilYapragi(n),
            'y-seviye': () => seviyeYapragi(n, 0),
          };
          for (final e in sayfalar.entries) {
            e.value();
            await c.bekle();
            await durak(c, e.key);
            Navigator.of(n).popUntil((r) => r.isFirst);
            await c.bekle(kez: 2);
          }
          c.p.setPremium(false);
          for (var i = 0; i < 4; i++) {
            sekme.value = i;
            planSekmesi.value = 0;
            await c.bekle();
            await durak(c, 'bedava-$i', kaydir: 7);
          }
          proAc(n);
          await c.bekle();
          await durak(c, 'pro', kaydir: 12);
          Navigator.of(n).popUntil((r) => r.isFirst);
          await c.bitir();
        });
        yaz('uygulama');
      }, timeout: const Timeout(Duration(minutes: 12)));
    }

    if (_bolum.contains('sorular')) {
      testWidgets('sorular $dil', (t) async {
        await t.runAsync(() => _yaziYukle(dil));
        eksikMetinler = {};
        rapor.clear();
        await topla(t, () async {
          final c = await Cekim.kur(
            t,
            ilk: const BaslangicEkrani(),
            dolu: false,
            pro: false,
            cihaz: boy,
            dil: _yer(dil),
            hazirla: (p) async => p.setUseImperial(false),
          );
          await Yurut(
            c,
            Kisi(
              dil: _yer(dil),
              ad: 'Leo',
              nedenler: const ['impression', 'potential'],
              engeller: const ['exercises', 'motivation'],
              denenen: 'stopped',
              gecmis: const [0, 0, 0, 0, 0, 0, 0],
              ilkIs: 'photos',
            ),
            true,
            kare: (s, sonra) async {
              await c.bekle(kez: 2);
              final ad = 'soru-${'${s.index}'.padLeft(2, '0')}';
              tara(t, ad);
              if (_kareli) {
                await c.cek('$dil/$_cihaz/$ad-${sonra ? 'b' : 'a'}');
              }
            },
          ).hepsi();
          await c.bitir();
        });
        yaz('sorular');
      }, timeout: const Timeout(Duration(minutes: 8)));
    }
  }
}
