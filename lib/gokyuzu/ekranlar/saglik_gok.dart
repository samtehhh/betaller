import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import '../../utils/saat.dart';
import '../gun.dart';
import '../sahne.dart';
import '../tema.dart';

/// Yatıştan bu kadar dakika önce son kahve.
const kafeinArasi = 6 * 60;

/// Günün gök çizgisi: kalkıştan ertesi kalkışa bütün gün tek panoramada.
/// Güneşin yolu, son kahve ve yatış saati üstünde; dipte saat cetveli, mor
/// çizgi şimdi.
class GunGogu extends StatefulWidget {
  final Gun gun;
  final DateTime simdi;
  const GunGogu({super.key, required this.gun, required this.simdi});

  @override
  State<GunGogu> createState() => _GunGoguState();
}

class _GunGoguState extends State<GunGogu> with SingleTickerProviderStateMixin {
  late final _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1100),
  )..forward();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    SahneResimleri.yukle(
      math.min(
        900,
        (MediaQuery.sizeOf(context).width *
                MediaQuery.devicePixelRatioOf(context))
            .ceil(),
      ),
      widget.gun.gok(widget.gun.dakika(widget.simdi)).$1,
    );
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: Stack(
      fit: StackFit.expand,
      children: [
        RepaintBoundary(
          child: CustomPaint(painter: _GokBoya(widget.gun), isComplex: true),
        ),
        RepaintBoundary(
          child: CustomPaint(
            painter: _CizgiBoya(
              gun: widget.gun,
              simdi: widget.gun.dakika(widget.simdi),
              gir: CurvedAnimation(parent: _c, curve: Hareket.agir),
              kahve: context.m('Son kahve', 'Last coffee'),
              yatis: context.m('Yatış', 'Bedtime'),
            ),
          ),
        ),
      ],
    ),
  );
}

const _kenar = Olcu.kenar;

/// Cetvelin sayfa dibinden yüksekliği.
const _cetvel = 34.0;

double _x(double d, double en) => _kenar + (en - 2 * _kenar) * d / 1440;

/// Dört gök fotoğrafı, saatine göre birbirine geçerek yan yana.
class _GokBoya extends CustomPainter {
  final Gun gun;
  _GokBoya(this.gun) : super(repaint: SahneResimleri.degisti);

  @override
  void paint(Canvas canvas, Size z) {
    final r = Offset.zero & z;
    canvas.drawRect(r, Paint()..color = const Color(0xFF10182A));
    if (SahneResimleri.gok.every((e) => e == null)) return;
    const n = 48;
    final agirlik = List.generate(4, (_) => List.filled(n + 1, 0.0));
    for (var i = 0; i <= n; i++) {
      final d = ((i / n * z.width - _kenar) / (z.width - 2 * _kenar) * 1440)
          .clamp(0.0, 1440.0);
      final (a, b, f) = gun.gok(d);
      agirlik[a][i] += 1 - f;
      agirlik[b][i] += f;
    }
    // Vakitler yan yana sert durmasın: her ağırlık komşularıyla yumuşar.
    for (var k = 0; k < 4; k++) {
      for (var tur = 0; tur < 2; tur++) {
        final e = List.of(agirlik[k]);
        for (var i = 0; i <= n; i++) {
          var t = 0.0;
          for (var j = -3; j <= 3; j++) {
            t += e[(i + j).clamp(0, n)];
          }
          agirlik[k][i] = t / 7;
        }
      }
    }
    final duraklar = [for (var i = 0; i <= n; i++) i / n];
    canvas.saveLayer(r, Paint());
    for (var k = 0; k < 4; k++) {
      final im = SahneResimleri.gok[k];
      if (im == null || agirlik[k].every((e) => e == 0)) continue;
      canvas.saveLayer(r, Paint()..blendMode = BlendMode.plus);
      final h = z.width * im.height / im.width;
      final boy = math.max(h, z.height + 30);
      canvas.drawImageRect(
        im,
        Rect.fromLTWH(0, 0, im.width.toDouble(), im.height.toDouble()),
        Rect.fromLTWH(0, z.height - boy + 30, z.width, boy),
        Paint()..filterQuality = FilterQuality.medium,
      );
      canvas.drawRect(
        r,
        Paint()
          ..blendMode = BlendMode.dstIn
          ..shader = ui.Gradient.linear(Offset.zero, Offset(z.width, 0), [
            for (final w in agirlik[k])
              Color.fromRGBO(255, 255, 255, w.clamp(0, 1)),
          ], duraklar),
      );
      canvas.restore();
    }
    canvas.restore();
    // Yazının ve cetvelin altı koyulur.
    canvas.drawRect(
      r,
      Paint()
        ..shader = ui.Gradient.linear(
          Offset.zero,
          Offset(0, z.height),
          const [
            Color(0x800F131A),
            Color(0x4D0F131A),
            Color(0x1F0F131A),
            Color(0x7A0F131A),
            Renk.zemin,
          ],
          const [0, .34, .56, .78, .97],
        ),
    );
  }

  @override
  bool shouldRepaint(_GokBoya e) => e.gun != gun;
}

class _CizgiBoya extends CustomPainter {
  final Gun gun;
  final double simdi;
  final Animation<double> gir;
  final String kahve, yatis;
  _CizgiBoya({
    required this.gun,
    required this.simdi,
    required this.gir,
    required this.kahve,
    required this.yatis,
  }) : super(repaint: gir);

  /// Güneşin ufka göre yüksekliği, -1..1.
  double _gunes(double d) {
    final t = (d + gun.kalkis) % 1440;
    final gunduz = gun.batis - gun.dogus;
    if (t >= gun.dogus && t <= gun.batis) {
      return math.sin(math.pi * (t - gun.dogus) / gunduz);
    }
    final gece = 1440 - gunduz;
    final u = (t - gun.batis) % 1440;
    return -math.sin(math.pi * u / gece) * gece / gunduz;
  }

  TextPainter _tp(String s, TextStyle st) => TextPainter(
    text: TextSpan(text: s, style: st),
    textDirection: yaziYonu(s),
  )..layout();

  @override
  void paint(Canvas canvas, Size z) {
    final g = gir.value;
    final dip = z.height - _cetvel;
    final ufuk = dip - 46;
    const yuk = 62.0;
    final p = Paint()..isAntiAlias = true;

    // güneşin yolu
    final yol = Path();
    for (var i = 0; i <= 144; i++) {
      final d = i * 10.0;
      final o = Offset(_x(d, z.width), ufuk - _gunes(d) * yuk);
      i == 0 ? yol.moveTo(o.dx, o.dy) : yol.lineTo(o.dx, o.dy);
    }
    canvas.save();
    canvas.clipRect(Rect.fromLTRB(0, 0, z.width * g, dip - 6));
    canvas.drawPath(
      yol,
      Paint()
        ..color = Renk.kemik.withValues(alpha: .55)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.6,
    );
    canvas.restore();

    // saat cetveli
    final kal = gun.kalkis;
    for (var m = (kal / 30).ceil() * 30; m <= kal + 1440; m += 30) {
      final x = _x((m - kal).toDouble(), z.width);
      if (x > z.width * g + 1) break;
      final t = m % 1440;
      final uc = t % 180 == 0, tam = t % 60 == 0;
      p.color = Renk.kemik.withValues(
        alpha: uc
            ? .95
            : tam
            ? .6
            : .34,
      );
      canvas.drawRect(
        Rect.fromLTWH(
          x - .6,
          dip,
          1.2,
          uc
              ? 13
              : tam
              ? 9
              : 5,
        ),
        p,
      );
      if (uc) {
        final tp = _tp(
          saatBasi(t ~/ 60),
          yazi(12.5, k: 600, renk: const Color(0xD9F1EADD), sat: 1),
        );
        final bas = (x - tp.width / 2).clamp(2.0, z.width - tp.width - 2);
        tp.paint(canvas, Offset(bas, dip + 17));
      }
    }

    // son kahve ve yatış
    var dolu = Rect.zero;
    void isaret(int dk, String ad, double a) {
      final x = _x(((dk - kal) % 1440).toDouble(), z.width);
      final u = yumusak(g, a, a + .25);
      if (u <= 0) return;
      final s = _tp(
        saatGoster(dk),
        dar(22, k: 800, g: 70, renk: Renk.kemik.withValues(alpha: u)),
      );
      final t = _tp(
        ad,
        yazi(13.5, k: 620, renk: Renk.kemik.withValues(alpha: u * .9), sat: 1),
      );
      final ust = ufuk - yuk - 48;
      p.color = Renk.kemik.withValues(alpha: .8 * u);
      canvas.drawRect(Rect.fromLTRB(x - .7, ust, x + .7, dip), p);
      // Yazı çizginin soluna, sığmıyorsa sağına.
      final en = math.max(s.width, t.width);
      var sol = x - en - 8 > 4;
      // İki saat yakınsa ikinci yazı çizginin öbür yanına geçer.
      if (sol && x - 7 - en < dolu.right + 6 && x + 7 + en < z.width - 4) {
        sol = false;
      }
      dolu = Rect.fromLTWH(sol ? x - 7 - en : x + 7, 0, en, 1);
      t.paint(canvas, Offset(sol ? x - 7 - t.width : x + 7, ust));
      s.paint(canvas, Offset(sol ? x - 7 - s.width : x + 7, ust + 16));
    }

    isaret((gun.yatis - kafeinArasi + 1440) % 1440, kahve, .5);
    isaret(gun.yatis, yatis, .7);

    // şimdi
    final sx = _x(simdi, z.width);
    if (g > .6) {
      final u = yumusak(g, .6, .95);
      final y = ufuk - _gunes(simdi) * yuk;
      if (y < dip - 8) {
        canvas.drawCircle(
          Offset(sx, y),
          7 * u,
          Paint()
            ..color = _gunes(simdi) >= 0
                ? const Color(0xFFFFF4DC)
                : const Color(0xFFC9CEDA),
        );
      }
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(sx - 2, dip - 6, 4, 20 * u),
          const Radius.circular(2),
        ),
        Paint()..color = Renk.mor2,
      );
    }
  }

  @override
  bool shouldRepaint(_CizgiBoya e) =>
      e.gun != gun || e.simdi != simdi || e.kahve != kahve;
}
