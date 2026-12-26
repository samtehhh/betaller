import 'dart:async';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import '../sahne.dart' show SahneResimleri;
import '../tema.dart';

// Boyalı ölçüm direği: Ölç, Boyum, Ölçümler ve aile raporunun ortak çizimi.

/// Direğin çözülmüş boyası. Bir kez yüklenir, hep bellekte kalır.
class DirekResim {
  DirekResim._();
  static ui.Image? boya, golge, parla, yatay;
  static final degisti = ValueNotifier<int>(0);
  static Future<void>? _is;

  static Future<void> yukle() => _is ??= _yukle();

  static Future<void> _yukle() async {
    try {
      final r = await Future.wait([
        SahneResimleri.coz('assets/gokyuzu/direk-boya.webp', 372),
        SahneResimleri.coz('assets/gokyuzu/direk-golge.png', 372),
        SahneResimleri.coz('assets/gokyuzu/direk-parla.png', 372),
        SahneResimleri.coz('assets/gokyuzu/direk-yatay.webp', 1062),
      ]);
      boya = r[0];
      golge = r[1];
      parla = r[2];
      yatay = r[3];
      degisti.value++;
    } catch (e) {
      _is = null;
      debugPrint('Direk görseli açılmadı: $e');
    }
  }
}

void resimCiz(
  Canvas c,
  ui.Image im,
  Rect r, {
  double saydam = 1,
  ColorFilter? suz,
}) => c.drawImageRect(
  im,
  Rect.fromLTWH(0, 0, im.width.toDouble(), im.height.toDouble()),
  r,
  Paint()
    ..filterQuality = FilterQuality.medium
    ..colorFilter = suz
    ..color = Color.fromRGBO(0, 0, 0, saydam),
);

/// [n]. bandın (alttan sayılan) rengi: tek bantlar mavi, çiftler kemik.
bool maviBant(int n) => n.isEven;

/// Dikey direk parçası. [ustDeger] kutunun tepesindeki cm, [cm] bir
/// santimin kaç piksel olduğu, [bant] bir boya bandının kaç cm olduğu.
void direkCiz(
  Canvas c,
  Rect r, {
  required double ustDeger,
  required double cm,
  double bant = 1,
}) {
  final boya = DirekResim.boya;
  c.save();
  c.clipRect(r);
  if (boya == null) {
    c.drawRect(r, Paint()..color = const Color(0xFF2A4C86));
    c.restore();
    return;
  }
  final n = (ustDeger / bant).ceil();
  final ust = ((n + 5) / 6).floor() * 6 + 1;
  final h = cm * bant * 6;
  for (var y = r.top - (ust * bant - ustDeger) * cm; y < r.bottom; y += h) {
    if (y + h > r.top) {
      resimCiz(c, boya, Rect.fromLTWH(r.left, y, r.width, h + .4));
    }
  }
  resimCiz(c, DirekResim.golge!, r);
  resimCiz(c, DirekResim.parla!, r);
  c.restore();
}

/// Soldan sağa uzanan direk. [cm] bir bandın eni.
/// [suz] renkleri soldurmak için.
void yatayDirekCiz(
  Canvas c,
  Rect r, {
  required double cm,
  double kay = 0,
  ColorFilter? suz,
}) {
  final im = DirekResim.yatay;
  if (r.width <= 0) return;
  c.save();
  c.clipRRect(
    RRect.fromRectAndCorners(
      r,
      topRight: const Radius.circular(3),
      bottomRight: const Radius.circular(3),
    ),
  );
  if (im == null) {
    c.drawRect(r, Paint()..color = const Color(0xFF2A4C86));
  } else {
    final en = cm * im.width / 180;
    // Sağdan sola: parçaların birleştiği yerde ince çizgi kalmasın.
    for (var i = (r.width / (6 * cm)).ceil(); i >= 0; i--) {
      final x = r.left - kay + i * 6 * cm;
      if (x < r.right) {
        // Resim altı banttan az kısa; son bandın boyası uzatılır.
        final son = im.width.toDouble();
        c.drawImageRect(
          im,
          Rect.fromLTWH(son - 24, 0, 24, im.height.toDouble()),
          Rect.fromLTRB(x + en - 2, r.top, x + 6 * cm + .8, r.bottom),
          Paint()
            ..filterQuality = FilterQuality.medium
            ..colorFilter = suz,
        );
        resimCiz(c, im, Rect.fromLTWH(x, r.top, en, r.height), suz: suz);
      }
    }
  }
  c.restore();
}

/// Direğin arkasına düşen yumuşak gölge.
void direkGolgesi(Canvas c, Rect r, {double g = .55, double bul = 9}) =>
    c.drawRect(
      r.shift(Offset(-bul * .7, bul * .9)),
      Paint()
        ..color = Color.fromRGBO(0, 0, 0, g)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, bul),
    );

final _metin = <(String, TextStyle, double?), TextPainter>{};

/// Ölçülmüş metin. Aynı yazı ve biçim tekrar çizilirken yeniden dizilmez.
TextPainter metin(String s, TextStyle st, {double? enCok}) {
  final k = (s, st, enCok);
  if (_metin.length > 400) _metin.clear();
  return _metin.putIfAbsent(
    k,
    () => TextPainter(
      text: TextSpan(text: s, style: st),
      textDirection: yaziYonu(s),
      maxLines: enCok == null ? 1 : 3,
    )..layout(maxWidth: enCok ?? double.infinity),
  );
}

/// [yan]: 0 sola, .5 ortaya, 1 sağa yaslı. [y] yazının taban çizgisi.
/// Çizilen kutu döner; etiketler çakışmasın diye kullanılır.
Rect metinCiz(
  Canvas c,
  String s,
  double x,
  double y,
  TextStyle st, {
  double yan = 0,
  double saydam = 1,
}) {
  final renk = st.color ?? Renk.kemik;
  final tp = metin(
    s,
    saydam >= 1
        ? st
        : st.copyWith(
            // Saydamlık adımlı: her kare yeni metin dizilmesin.
            color: renk.withValues(
              alpha: renk.a * (saydam.clamp(0.0, 1.0) * 20).round() / 20,
            ),
          ),
  );
  final t = tp.computeDistanceToActualBaseline(TextBaseline.alphabetic);
  final o = Offset(x - tp.width * yan, y - t);
  if (saydam > .02) tp.paint(c, o);
  return o & tp.size;
}

/// Sayacın duraktan durağa dönen hâli. Her onda birde bir durak var;
/// arada yalnız değişen haneler döner.
class Makara {
  /// Duraktaki değerin yazılışı.
  final String Function(int adim) yaz;
  final double punto;

  /// Bir rakamın yeri; ötekiler (virgül, ayak, inç işareti) kendi eninde.
  final double hane;
  const Makara({required this.yaz, required this.punto, required this.hane});

  static bool _sayi(String c) {
    final k = c.codeUnitAt(0);
    return k >= 48 && k <= 57;
  }

  TextStyle get _st => yazi(punto, k: 850, g: 64, sat: 1);
  TextStyle get _kucuk => yazi(punto * .79, k: 850, g: 64, sat: 1);

  double _en(String c) =>
      _sayi(c) ? hane : math.max(hane * .4, metin(c, _kucuk).width * .92);

  double genislik(String s) => s.split('').fold(0, (t, c) => t + _en(c));

  /// [deger] durak cinsinden (167,43 cm → 1674,3).
  void ciz(Canvas c, Offset o, double deger, {double enCok = double.infinity}) {
    final taban = deger.floor();
    final e = yumusak(deger - taban, .3, .7);
    final a = yaz(taban), b = yaz(taban + 1);
    final yuk = punto * .82;
    final en = genislik(e < .5 ? a : b);
    final olc = math.min(1.0, enCok / en);
    c.save();
    c.translate(o.dx, o.dy);
    if (olc < 1) {
      c.translate(0, yuk * (1 - olc) * .6);
      c.scale(olc);
    }
    if (e <= 0 || e >= 1 || a.length != b.length) {
      _dizi(c, e < .5 ? a : b, yuk);
      c.restore();
      return;
    }
    var x = 0.0;
    c.clipRect(Rect.fromLTWH(-4, -yuk * .1, en + 8, yuk * 1.34));
    for (var i = 0; i < a.length; i++) {
      final w = _en(a[i]);
      if (a[i] == b[i]) {
        _harf(c, a[i], x, 0, yuk, 1);
      } else {
        _harf(c, a[i], x, -e * yuk * .92, yuk, 1 - e);
        _harf(c, b[i], x, (1 - e) * yuk * .92, yuk, e);
      }
      x += w;
    }
    c.restore();
  }

  void _dizi(Canvas c, String s, double yuk) {
    var x = 0.0;
    for (final h in s.split('')) {
      _harf(c, h, x, 0, yuk, 1);
      x += _en(h);
    }
  }

  void _harf(Canvas c, String h, double x, double dy, double yuk, double g) {
    final sayi = _sayi(h);
    final st = sayi ? _st : _kucuk;
    final s = g >= 1
        ? st
        : st.copyWith(
            color: Renk.kemik.withValues(alpha: (g * 12).round() / 12),
          );
    final tp = metin(h, s);
    final ust = sayi || h == "'" || h == '"';
    tp.paint(
      c,
      Offset(
        x + (_en(h) - tp.width) / 2,
        (ust ? yuk / 2 - tp.height / 2 : yuk * .62 - tp.height / 2) + dy,
      ),
    );
  }
}

/// Boya fırçasıyla çekilmiş yatay çizgi: uçları hafif kaçar, [f] kadarı
/// çekilmiş olur.
void fircaCizgisi(
  Canvas c,
  double x0,
  double x1,
  double y, {
  required Color renk,
  double kalin = 3.4,
  double f = 1,
}) {
  if (f <= 0) return;
  final x = x0 + (x1 - x0) * f;
  final yol = Path()..moveTo(x0, y - kalin * .5);
  const n = 9;
  double k(int i) => math.sin(i * 2.4) * kalin * .09;
  for (var i = 1; i <= n; i++) {
    yol.lineTo(x0 + (x - x0) * i / n, y - kalin * .5 + k(i));
  }
  yol.quadraticBezierTo(x + kalin * .5, y, x - kalin * .2, y + kalin * .5);
  for (var i = n - 1; i >= 0; i--) {
    yol.lineTo(x0 + (x - x0) * i / n, y + kalin * .5 + k(i + 3));
  }
  c.drawPath(yol..close(), Paint()..color = renk);
}
