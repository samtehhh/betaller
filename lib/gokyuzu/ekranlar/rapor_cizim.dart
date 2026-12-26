import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../utils/num_format.dart';
import '../../utils/units.dart';
import '../parcalar.dart';
import '../tema.dart';
import 'fotograf_parca.dart';

/// Yatay boy cetveli: ilk ölçümden bugüne boyalı, tahmine kadar boş.
/// Çentikler gerçek santim (ya da inç) aralığıdır.
class BoyCetveli extends StatelessWidget {
  final double bas, simdi, tahmin;
  final UnitPrefs birim;
  const BoyCetveli({
    super.key,
    required this.bas,
    required this.simdi,
    required this.tahmin,
    required this.birim,
  });

  @override
  Widget build(BuildContext context) {
    Dokular.yukle();
    final o = math.min(MediaQuery.textScalerOf(context).scale(14) / 14, 1.3);
    return Semantics(
      label: context.m(
        'İlk ölçüm ${birim.formatHeight(bas)}, şimdi ${birim.formatHeight(simdi)}, tahmin ${birim.formatHeight(tahmin)}',
        'First reading {0}, now {1}, estimate {2}',
        [
          birim.formatHeight(bas),
          birim.formatHeight(simdi),
          birim.formatHeight(tahmin),
        ],
      ),
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: 1),
        duration: const Duration(milliseconds: 900),
        curve: Hareket.agir,
        builder: (_, v, _) => CustomPaint(
          size: Size(double.infinity, 62 + 38 * o),
          painter: _CetvelBoya(this, v, o),
        ),
      ),
    );
  }
}

class _CetvelBoya extends CustomPainter {
  final BoyCetveli g;
  final double v, o;
  _CetvelBoya(this.g, this.v, this.o) : super(repaint: Dokular.degisti);

  TextPainter _yaz(String s, TextStyle t) => TextPainter(
    text: TextSpan(text: s, style: t),
    textDirection: yaziYonu(s),
  )..layout();

  @override
  void paint(Canvas canvas, Size s) {
    final u = g.birim;
    final inc = u.imperialHeight;
    final a = u.heightNumber(math.min(g.bas, g.simdi));
    final n = u.heightNumber(g.simdi);
    final z = math.max(u.heightNumber(g.tahmin), n);
    final lo = (a - (inc ? .5 : 1)).floorToDouble();
    final hi = math.max(
      (z + (inc ? .5 : 1)).ceilToDouble(),
      lo + (inc ? 3 : 6),
    );
    double x(double d) => s.width * (d - lo) / (hi - lo);

    final ust = 24.0 * o;
    const kal = 26.0;
    final boru = Rect.fromLTWH(0, ust, s.width, kal);
    canvas.save();
    canvas.clipRRect(RRect.fromRectAndRadius(boru, const Radius.circular(6)));
    canvas.drawRect(
      boru,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFF2A313B),
            Color(0xFF5C646F),
            Color(0xFF353C46),
            Color(0xFF171B22),
          ],
          stops: [0, .3, .62, 1],
        ).createShader(boru),
    );
    // İlk ölçümden bugüne boya.
    final x0 = x(a), x1 = x(a + (n - a) * v);
    if (x1 > x0 + .5) {
      final r = Rect.fromLTRB(x0, ust, x1, ust + kal);
      final im = Dokular.yatay;
      if (im == null) {
        canvas.drawRect(r, Paint()..color = const Color(0xFF1B55A6));
      } else {
        canvas.drawImageRect(
          im,
          Rect.fromLTWH(4, 0, 172, im.height + 0),
          r,
          Paint()..filterQuality = FilterQuality.medium,
        );
      }
    }
    canvas.restore();

    // Çentikler: santimde her 1 cm, inçte her yarım inç.
    final adim = inc ? .5 : 1.0;
    final buyuk = inc ? 1.0 : (hi - lo > 26 ? 10.0 : 5.0);
    final p = Paint()..strokeWidth = 1.4;
    for (var d = lo; d <= hi + .001; d += adim) {
      final b = (d % buyuk).abs() < .001;
      final px = x(d);
      if (px < 1 || px > s.width - 1) continue;
      p.color = Renk.kemik.withValues(alpha: b ? .75 : .34);
      canvas.drawLine(
        Offset(px, ust + kal + 5),
        Offset(px, ust + kal + (b ? 15 : 10)),
        p,
      );
      if (b) {
        final t = _yaz(
          inc
              ? u.formatHeightAxis(u.heightFromNumber(d))
              : d.round().toString(),
          yazi(12.5 * o, k: 560, renk: Renk.sonuk),
        );
        t.paint(
          canvas,
          Offset(
            (px - t.width / 2).clamp(0.0, s.width - t.width),
            ust + kal + 18,
          ),
        );
      }
    }

    // Tahmin çizgisi ve yazısı, sonra bugünün mor işareti.
    final tx = x(z), nx = x(n);
    final tt = _yaz(u.formatHeight(u.heightFromNumber(z)), dar(17 * o));
    final nt = _yaz(u.formatHeight(g.simdi), dar(17 * o));
    if (z - n > .05) {
      canvas.drawLine(
        Offset(tx, ust - 3),
        Offset(tx, ust + kal + 4),
        Paint()
          ..color = Renk.kemik
          ..strokeWidth = 2,
      );
    }
    final nl = (nx - nt.width / 2).clamp(0.0, s.width - nt.width);
    nt.paint(canvas, Offset(nl, 0));
    if (z - n > .05) {
      final tl = (tx - tt.width / 2).clamp(0.0, s.width - tt.width);
      if (tl > nl + nt.width + 10) tt.paint(canvas, Offset(tl, 0));
    }
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTRB(nx - 2.5, ust - 4, nx + 2.5, ust + kal + 5),
        const Radius.circular(2.5),
      ),
      Paint()..color = Renk.mor2,
    );
  }

  @override
  bool shouldRepaint(_CetvelBoya e) =>
      e.v != v ||
      e.o != o ||
      e.g.simdi != g.simdi ||
      e.g.tahmin != g.tahmin ||
      e.g.birim != g.birim;
}

/// Haftanın bir hedefi: hedef kaçsa o kadar boyanacak parça.
class HedefSatiri extends StatelessWidget {
  final String ad, sonuc;
  final int yapilan, hedef;
  final VoidCallback? dokun;
  const HedefSatiri({
    super.key,
    required this.ad,
    required this.sonuc,
    required this.yapilan,
    required this.hedef,
    this.dokun,
  });

  @override
  Widget build(BuildContext context) {
    final tamam = yapilan >= hedef;
    final w = Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Expanded(child: Text(context.sayi(ad), style: yazi(16, k: 620))),
              const SizedBox(width: 10),
              Text(
                context.sayi(sonuc),
                style: yazi(
                  14.5,
                  k: 560,
                  renk: tamam ? Renk.kemik : Renk.ikinci,
                ),
              ),
            ],
          ),
          const SizedBox(height: 9),
          Row(
            children: [
              for (var i = 0; i < hedef; i++) ...[
                if (i > 0) const SizedBox(width: 4),
                Expanded(
                  child: _Parca(dolu: i < yapilan, mavi: i.isEven),
                ),
              ],
            ],
          ),
        ],
      ),
    );
    return dokun == null
        ? w
        : Basilir(dokun: dokun, etiket: '$ad, $sonuc', child: w);
  }
}

class _Parca extends StatelessWidget {
  final bool dolu, mavi;
  const _Parca({required this.dolu, required this.mavi});
  @override
  Widget build(BuildContext context) => Container(
    height: 14,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(3),
      gradient: LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: !dolu
            ? const [Color(0xFF20262F), Color(0xFF39414C), Color(0xFF232932)]
            : mavi
            ? const [Color(0xFF17468C), Color(0xFF3B7FD6), Color(0xFF123770)]
            : const [Color(0xFFB9B0A0), Color(0xFFF6F0E4), Color(0xFFA39A8A)],
        stops: const [0, .34, 1],
      ),
    ),
  );
}

/// Başlık, haftanın ortalaması ve (bu haftaysa) bugünün düğmesi.
class GrafikBasi extends StatelessWidget {
  final String ad, alt;
  final String? eylem;
  final VoidCallback? dokun;
  const GrafikBasi({
    super.key,
    required this.ad,
    required this.alt,
    this.eylem,
    this.dokun,
  });

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(Olcu.kenar, 30, Olcu.kenar, 12),
    child: Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(context.sayi(ad), style: baslik(22)),
              const SizedBox(height: 4),
              Text(context.sayi(alt), style: ince(15)),
            ],
          ),
        ),
        if (eylem != null) ...[
          const SizedBox(width: 12),
          IkinciDugme(eylem!, dokun: dokun),
        ],
      ],
    ),
  );
}

/// Boy miktarı: "0,4 cm".
String boyFarkYaz(UnitPrefs u, double cm) =>
    '${u.heightNumber(cm.abs()).fixedL(1)}\u00A0${u.heightLabel}';
