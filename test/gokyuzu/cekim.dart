// Yeni ekranları cihazsız çizip PNG'ye döken düzenek.
// flutter test --no-pub test/gokyuzu/<dosya>_test.dart --dart-define=OUT=<klasör>
import 'dart:io';
import 'dart:ui' as ui;

import 'package:boyuzatma_app/gokyuzu/deneme.dart';
import 'package:boyuzatma_app/gokyuzu/depo.dart';
import 'package:boyuzatma_app/main_gokyuzu.dart';
import 'package:boyuzatma_app/providers/app_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

const cikti = String.fromEnvironment('OUT', defaultValue: 'build/gokyuzu');

/// iPhone 15 ve kullanıcının telefonu (Samsung A06).
const iphone = (Size(393, 852), EdgeInsets.only(top: 59, bottom: 34));
const a06 = (Size(384, 853), EdgeInsets.only(top: 28, bottom: 24));

Future<void> _font(String aile, String dosya) async {
  final b = File(dosya).readAsBytesSync();
  await (FontLoader(
    aile,
  )..addFont(Future.value(ByteData.view(b.buffer)))).load();
}

Future<void> cekimHazirla() async {
  TestWidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting();
  await _font('Archivo', 'assets/fonts/Archivo.ttf');
  final inter = Directory('assets/fonts').listSync().whereType<File>().where(
    (f) => f.path.contains('Inter') && f.path.endsWith('.ttf'),
  );
  for (final f in inter) {
    await _font('Inter', f.path);
  }
  final m = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  final gecici = Directory.systemTemp.createTempSync('gokyuzu').path;
  m.setMockMethodCallHandler(
    const MethodChannel('plugins.flutter.io/path_provider'),
    (_) async => gecici,
  );
  for (final k in [
    'dexterous.com/flutter/local_notifications',
    'flutter_timezone',
    'plugins.flutter.io/video_player',
    'dev.britannio.in_app_review',
  ]) {
    m.setMockMethodCallHandler(MethodChannel(k), (_) async => null);
  }
}

class Cekim {
  final WidgetTester t;
  final AppProvider p;
  final GlobalKey _kok;

  /// Bir dp'nin karedeki pikseli.
  final double o;
  Cekim._(this.t, this.p, this._kok, this.o);

  /// Uygulamayı kurar. [ilk] verilirse kabuk yerine o ekran açılır.
  static Future<Cekim> kur(
    WidgetTester t, {
    Widget? ilk,
    (Size, EdgeInsets) cihaz = iphone,
    bool pro = true,
    bool dolu = true,
    Locale dil = const Locale('tr'),
    Future<void> Function(AppProvider p)? hazirla,
    double o = 2,
  }) async {
    final (boy, pay) = cihaz;
    t.view
      ..physicalSize = boy * o
      ..devicePixelRatio = o
      ..padding = FakeViewPadding(top: pay.top * o, bottom: pay.bottom * o)
      ..viewPadding = FakeViewPadding(top: pay.top * o, bottom: pay.bottom * o);
    addTearDown(t.view.reset);
    SharedPreferences.setMockInitialValues({});
    Depo.i.girisOynadi = false;
    final p = AppProvider();
    await t.runAsync(() async {
      yeniArayuzuBagla();
      await p.loadData();
      await Depo.i.sifirla();
      if (dolu) await denemeVerisiKur(p);
      p.setLocale(dil);
      p.setUseImperial(false);
      p.setPremium(pro);
      await hazirla?.call(p);
    });
    final kok = GlobalKey();
    await t.pumpWidget(
      RepaintBoundary(
        key: kok,
        child: ChangeNotifierProvider.value(
          value: p,
          child: GokyuzuApp(ilk: ilk),
        ),
      ),
    );
    final c = Cekim._(t, p, kok, o);
    await c.bekle();
    return c;
  }

  /// Resimlerin çözülmesini ve canlanmaların bitmesini bekler.
  Future<void> bekle({int kez = 6}) async {
    for (var i = 0; i < kez; i++) {
      await t.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 60)),
      );
      for (var k = 0; k < 8; k++) {
        await t.pump(const Duration(milliseconds: 50));
      }
    }
  }

  Future<void> kaydir(double dy, {Finder? icinde}) async {
    final f = icinde ?? find.byType(Scrollable).first;
    await t.drag(f, Offset(0, -dy), warnIfMissed: false);
    await bekle(kez: 4);
  }

  Future<void> bas(Finder f) async {
    await t.tap(f, warnIfMissed: false);
    await bekle(kez: 4);
  }

  Future<void> cek(String ad) async {
    await t.runAsync(() async {
      final b =
          _kok.currentContext!.findRenderObject() as RenderRepaintBoundary;
      final im = await b.toImage(pixelRatio: o);
      final d = await im.toByteData(format: ui.ImageByteFormat.png);
      File('$cikti/$ad.png')
        ..createSync(recursive: true)
        ..writeAsBytesSync(d!.buffer.asUint8List());
    });
  }

  /// Ekranın pikselleri (RGBA, bir dp [oran] piksel) ve satır eni.
  Future<(ByteData, int)> pikseller([double oran = 1]) async =>
      (await t.runAsync(() async {
        final b =
            _kok.currentContext!.findRenderObject() as RenderRepaintBoundary;
        final im = await b.toImage(pixelRatio: oran);
        return ((await im.toByteData())!, im.width);
      }))!;

  /// Ekranın solunda, yüksekliğin [ust]..[alt] arasında, iki yanındaki
  /// sıralardan en çok ne kadar açık tek piksellik sıra var (0..255).
  Future<double> enAcikDikis(double ust, double alt, [double oran = 1]) async {
    final (px, en) = await pikseller(oran);
    final boy = px.lengthInBytes ~/ 4 ~/ en;
    double sira(int y) {
      var t = 0;
      for (var x = 0; x < 18; x++) {
        for (var k = 0; k < 3; k++) {
          t += px.getUint8((y * en + x) * 4 + k);
        }
      }
      return t / 54;
    }

    var cok = 0.0;
    for (var y = (boy * ust).round(); y < boy * alt; y++) {
      final komsu = [sira(y - 1), sira(y + 1)]..sort();
      final f = sira(y) - komsu.last;
      if (f > cok) cok = f;
    }
    return cok;
  }

  /// Kalan zamanlayıcıları boşaltır; testin sonunda çağrılır.
  Future<void> bitir() async {
    await t.pumpWidget(const SizedBox());
    await t.pump(const Duration(seconds: 130));
  }
}
