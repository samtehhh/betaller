// Mağaza karelerinin çekimleri: her dil ve cihazda dokuz ekran ve üstüne
// büyütülecek parçaların yerleri (yer.json). OUT verilmezse hiçbir şey yapmaz.
//
// flutter test --no-pub test/gokyuzu/magaza_test.dart --dart-define=OUT=<klasör>
//   --dart-define=DIL=en_US,tr --dart-define=CIHAZ=iphone --dart-define=YAZI=<yazılar>
import 'dart:convert';
import 'dart:io';

import 'package:boyuzatma_app/gokyuzu/depo.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/beslenme_parca.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/boyum_bolum.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/boyum_giris.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/olc_sahne.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/plan_hafta.dart';
import 'package:boyuzatma_app/gokyuzu/gun.dart';
import 'package:boyuzatma_app/gokyuzu/kabuk.dart';
import 'package:boyuzatma_app/gokyuzu/olcek.dart';
import 'package:boyuzatma_app/gokyuzu/sahne.dart';
import 'package:boyuzatma_app/gokyuzu/tema.dart';
import 'package:boyuzatma_app/gokyuzu/yollar.dart';
import 'package:boyuzatma_app/providers/app_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'cekim.dart';

const _acik = bool.hasEnvironment('OUT');
const _dil = String.fromEnvironment('DIL', defaultValue: 'en_US');
const _cihaz = String.fromEnvironment('CIHAZ', defaultValue: 'iphone');
const _yaziYeri = String.fromEnvironment('YAZI');

/// Kız profiliyle deneme çekimi.
const _kiz = bool.hasEnvironment('KIZ');

const _boylar = {
  'iphone': (Size(440, 956), EdgeInsets.only(top: 62, bottom: 34), 3.0),
  'ipad': (Size(1032, 1376), EdgeInsets.only(top: 24, bottom: 20), 3.0),
};

/// Ailedeki ağabey ve kız kardeş, çocuğun kendi işi.
const _adlar = {
  'tr': ('Emre', 'Elif', 'Basketbol'),
  'de': ('Leon', 'Mia', 'Basketball'),
  'fr': ('Lucas', 'Emma', 'Basket'),
  'es': ('Hugo', 'Lucía', 'Baloncesto'),
  'it': ('Leo', 'Giulia', 'Basket'),
  'pt': ('Pedro', 'Ana', 'Basquete'),
  'nl': ('Daan', 'Emma', 'Basketbal'),
  'pl': ('Kuba', 'Zosia', 'Koszykówka'),
  'sv': ('Hugo', 'Alva', 'Basket'),
  'ru': ('Марк', 'Соня', 'Баскетбол'),
  'ar': ('عمر', 'ليلى', 'كرة السلة'),
  'hi': ('अर्जुन', 'अनन्या', 'बास्केटबॉल'),
  'id': ('Raka', 'Putri', 'Basket'),
  'ms': ('Adam', 'Aina', 'Bola keranjang'),
  'vi': ('Minh', 'Linh', 'Bóng rổ'),
  'th': ('ต้น', 'มายด์', 'บาสเกตบอล'),
  'ja': ('蓮', '葵', 'バスケ'),
  'ko': ('민준', '서연', '농구'),
  'zh': ('子轩', '小雨', '篮球'),
  'zh_Hant': ('子軒', '小雨', '籃球'),
};

Future<void> _yaziYukle(String dil) async {
  const yazi = {
    'ar': 'SegoeUI',
    'hi': 'NirmalaUI',
    'th': 'Leelawadee',
    'ja': 'YuGothic',
    'ko': 'Malgun',
    'zh': 'YaHei',
    'zh_Hant': 'JhengHei',
  };
  final y = yazi[dil];
  yaziYedek = ['Inter', if (y != null) 'Yedek-$dil'];
  if (y == null) return;
  final f = FontLoader('Yedek-$dil');
  for (final k in ['Regular', 'Bold']) {
    final b = File('$_yaziYeri/$y-$k.ttf').readAsBytesSync();
    f.addFont(Future.value(ByteData.view(b.buffer)));
  }
  await f.load();
}

/// Deneme hesabını mağaza hikâyesine çeker: bu sabah 167,9.
Future<void> _hikaye(AppProvider p, String dil, Locale yer, bool fit) async {
  final (agabey, kardes, is_) = _adlar[dil] ?? ('Leo', 'Mia', 'Basketball');
  final prefs = await SharedPreferences.getInstance();
  final j = Map<String, dynamic>.from(
    jsonDecode(prefs.getString('glowup_app_data')!) as Map,
  );
  final r = (j['heightRecords'] as List).cast<Map<String, dynamic>>();
  r.last['height'] = 167.9;
  (j['profile'] as Map)['currentHeight'] = 167.9;
  if (_kiz) (j['profile'] as Map)['gender'] = 'female';
  (j['customRoutines'] as List).first['title'] = is_;
  // Bugünün fotoğrafı da bu sabahın boyunu yazar.
  (j['progressPhotos'] as List).cast<Map<String, dynamic>>().last['height'] =
      167.9;
  if (fit) j['volumeUnitPref'] = 'oz';
  await prefs.setString('glowup_app_data', jsonEncode(j));
  await p.loadData();
  Depo.i.kardeslerYaz([
    {'ad': agabey, 'boy': 170.0, 'yas': 17},
    {'ad': kardes, 'boy': 151.0, 'yas': 12},
  ]);
  p
    ..setLocale(yer)
    ..setUseImperial(fit)
    ..setPremium(true)
    ..markV3TourSeen()
    ..clearAchievementNotices();
}

void main() {
  if (!_acik) {
    test('mağaza çekimi OUT ile çalışır', () {});
    return;
  }
  setUpAll(cekimHazirla);
  final (boy, pay, oran) = _boylar[_cihaz]!;

  for (final ad in _dil.split(',')) {
    // en_US ayak ve inç, öteki bütün yereller santim.
    final fit = ad == 'en_US';
    final dil = fit ? 'en' : ad;
    final yer = dil == 'zh_Hant'
        ? const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant')
        : Locale(dil);

    testWidgets('mağaza $ad $_cihaz', (t) async {
      await t.runAsync(() => _yaziYukle(dil));
      t.platformDispatcher.alwaysUse24HourFormatTestValue = !fit;
      addTearDown(t.platformDispatcher.clearAllTestValues);
      final c = await Cekim.kur(
        t,
        cihaz: (boy, pay),
        dil: yer,
        o: oran,
        hazirla: (p) => _hikaye(p, dil, yer, fit),
      );
      final n = find.byType(Kabuk).evaluate().first;
      final kutular = <String, Object>{};
      Future<void> cek(String e) => c.cek('$ad/$_cihaz/$e');
      List<double> px(Rect r) => [
        for (final v in [r.left, r.top, r.width, r.height]) v * oran,
      ];
      void kutu(String k, Finder f) => kutular[k] = px(t.getRect(f.first));

      /// Bulunan parçanın tepesini ekranın [y] dp'sine getirir.
      Future<void> getir(Finder f, double y) async {
        final s = t.state<ScrollableState>(
          find.ancestor(of: f, matching: find.byType(Scrollable)).first,
        );
        s.position.jumpTo(
          (s.position.pixels + t.getTopLeft(f).dy - y).clamp(
            0,
            s.position.maxScrollExtent,
          ),
        );
        await c.bekle(kez: 4);
      }

      Future<void> sekmeAc(int i, {int plan = 0}) async {
        planSekmesi.value = plan;
        sekme.value = i;
        await c.bekle();
      }

      // Ana ekran: önce bu sabahın ölçümü (gök çekimin saatini gösterir, o
      // yüzden çekim gündüz koşulur), sonra parmak cetveli gece yatışa götürür.
      await sekmeAc(0);
      await cek('sabah');
      final gun = Gun.icin(c.p.profile, 167.9, DateTime.now());
      final g = await t.startGesture(
        t.getRect(find.byType(GokSahne)).topCenter +
            Offset(0, 300 * (boy.width / ekranOlcek).clamp(0, 620) / 393),
      );
      final adim =
          .62 *
          ekranOlcek *
          (boy.width / ekranOlcek).clamp(0, 620) /
          393 /
          1.15;
      await g.moveBy(const Offset(30, 0));
      await g.moveBy(Offset(1500 * adim, 0));
      await c.bekle();
      await g.moveBy(Offset(-((gun.yatis - gun.kalkis) % 1440) * adim, 0));
      await c.bekle();
      await cek('gece');
      await g.up();
      await c.bekle(kez: 12);

      await sekmeAc(1);
      await cek('boyum');
      for (final (k, f, y) in [
        ('aile', find.byType(AileBolumu), boy.height * .3),
        ('olcumler', find.byType(SonOlcumler), pay.top + 60),
      ]) {
        for (var i = 0; i < 12 && f.evaluate().isEmpty; i++) {
          await c.kaydir(boy.height * .5);
        }
        await getir(f, y);
        await c.bekle(kez: 12);
        await cek(k);
        kutu(k, f);
      }

      await sekmeAc(2);
      await cek('plan');
      kutu('plan', find.byType(HaftaDiregi));

      beslenmeAc(n);
      await c.bekle();
      await cek('beslen');
      kutu('beslen', find.byType(ProteinCetveli));
      Navigator.of(n).popUntil((r) => r.isFirst);
      await c.bekle(kez: 2);

      durusAc(n);
      await c.bekle(kez: 18);
      await cek('durus');
      Navigator.of(n).popUntil((r) => r.isFirst);
      await c.bekle(kez: 2);

      // Kare "uyanınca ölç" der: ekran da sabahı gösterir.
      final saat = Kabuk.saat;
      final b0 = DateTime.now();
      Kabuk.saat = () => DateTime(b0.year, b0.month, b0.day, 7, 10);
      addTearDown(() => Kabuk.saat = saat);
      olcAc(n);
      await c.bekle(kez: 10);
      await cek('olc');
      final sahne = t.widget<OlcSahne>(find.byType(OlcSahne));
      final r = t.getRect(find.byType(OlcSahne));
      // Büyük iPad'de arayüz büyür; yerler ekran pikseline çevrilir.
      final b = ekranOlcek * oran;
      final y = OlcYeri.icin(r.size / ekranOlcek, pay.top / ekranOlcek);
      final d = sahne.d;
      kutular['direk'] = {
        'x': r.left * oran + y.x(20) * b,
        'en': 116 * y.s * b,
        'bas': r.top * oran + y.y(304) * b,
        'birim': OlcDenetci.px * y.s * b,
        's': y.s * b,
        'deger': d.v,
        'inc': d.birim.inc,
        'etiket': {
          for (var k = d.v.floor() - 4; k < d.v + 16; k++)
            '$k': d.birim.etiket(k),
        },
      };
      Navigator.of(n).popUntil((r) => r.isFirst);
      Kabuk.saat = saat;

      await t.runAsync(
        () => File(
          '$cikti/$ad/$_cihaz/yer.json',
        ).writeAsString(jsonEncode(kutular)),
      );
      await c.bitir();
    }, timeout: const Timeout(Duration(minutes: 6)));
  }
}
