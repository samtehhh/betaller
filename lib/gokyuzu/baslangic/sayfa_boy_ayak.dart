import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../utils/num_format.dart';
import '../ekranlar/olc_direk.dart';
import '../parcalar.dart';
import '../tema.dart';
import 'durum.dart';
import 'ortak.dart';

/// Ayakkabı numarası. Boyalı direk yere yatmış, tabanın izi üstünde: numara
/// değiştikçe iz gerçek boyuyla uzar, mor çizgi parmak ucunda durur.
class AyakAleti extends StatelessWidget {
  final BaslangicDurum d;
  const AyakAleti(this.d, {super.key});

  static String _no(double v) =>
      v == v.roundToDouble() ? '${v.round()}' : v.fixedL(1);

  @override
  Widget build(BuildContext context) {
    final l = d.l;
    final kisa = kisaEkran(context);
    final sinir = d.ayakEu ? kAyakEu : kAyakUs;
    final ham = d.ayakNo.clamp(sinir.$1, sinir.$2);
    final no = d.ayakEu ? ham.roundToDouble() : ham;
    final uzunluk = d.ayakEu
        ? '${d.ayakCm.fixedL(1)}\u00A0${birimL('cm')}'
        : '${(d.ayakCm / 2.54).fixedL(1)}\u00A0in';
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                context.sayi(l.obFootLength(uzunluk)),
                style: yazi(17, k: 650, sat: 1.2),
              ),
            ),
            const SizedBox(width: 12),
            Parcali(
              secenekler: const ['US', 'EU'],
              secili: d.ayakEu ? 1 : 0,
              sec: (i) => d.ayakBirimSec(i == 1),
            ),
          ],
        ),
        Expanded(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 230),
              child: TweenAnimationBuilder<double>(
                tween: Tween(begin: d.ayakCm - 3, end: d.ayakCm),
                duration: d.hareketAz ? Duration.zero : Hareket.uzun,
                curve: Hareket.agir,
                builder: (context, cm, _) => ExcludeSemantics(
                  child: RepaintBoundary(
                    child: CustomPaint(
                      size: Size.infinite,
                      painter: _AyakBoya(
                        cm,
                        !d.ayakEu,
                        '${d.ayakEu ? 'EU' : 'US'} ${_no(no)}',
                        Directionality.of(context) == TextDirection.rtl,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        BuyukDeger(_no(no), punto: kisa ? 76 : 104),
        SizedBox(height: kisa ? 10 : 16),
        TamEn(
          yuk: 84,
          child: SayiCetveli(
            etiket: l.footSizeLabel,
            okunan: '${d.ayakEu ? 'EU' : 'US'} ${_no(no)}',
            deger: no,
            enAz: sinir.$1,
            enCok: sinir.$2,
            adim: sinir.$3,
            buyuk: d.ayakEu ? 1 : 2,
            orta: null,
            px: d.ayakEu ? 44 : 30,
            yaz: _no,
            sec: d.ayakSec,
          ),
        ),
      ],
    );
  }
}

class _AyakBoya extends CustomPainter {
  final double cm;
  final bool inc;
  final String damga;
  final bool ters;
  _AyakBoya(this.cm, this.inc, this.damga, this.ters)
    : super(repaint: DirekResim.degisti);

  /// Taban: x topuktan burna, y iç kenardan dış kenara; birim kare.
  static Path _taban(double w, double h) {
    final p = Path()..moveTo(0, .5 * h);
    void k(double a, double b, double c, double d, double e, double f) =>
        p.cubicTo(a * w, b * h, c * w, d * h, e * w, f * h);
    k(0, .22, .06, .13, .15, .13);
    k(.28, .13, .36, .27, .49, .25);
    k(.61, .23, .68, .02, .82, .03);
    k(.94, .04, 1, .24, 1, .44);
    k(1, .72, .9, .93, .74, .95);
    k(.6, .97, .5, .84, .36, .83);
    k(.26, .82, .2, .88, .13, .86);
    k(.04, .83, 0, .72, 0, .5);
    return p..close();
  }

  @override
  void paint(Canvas c, Size z) {
    // Bütün en 37 cm: en büyük numara da sığar.
    const pay = 6.0;
    final px = (z.width - 2 * pay) / 37;
    final uz = cm * px;
    final h = math.min(uz * .38, z.height - 92);
    const dirY = 34.0;
    final ust = (z.height - h - 18 - dirY - 30) / 2;
    final yDir = ust + h + 18;

    c.save();
    if (ters) {
      c.translate(z.width, 0);
      c.scale(-1, 1);
    }
    c.save();
    c.translate(pay, ust);
    final taban = _taban(uz, h);
    // Kenar çizgisi ve içindeki dişler: yere boyayla basılmış iz.
    c.drawPath(
      taban,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3
        ..color = Renk.kemik,
    );
    c.clipPath(_taban(uz - 14, h - 14).shift(const Offset(7, 7)));
    final dis = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = uz * .027
      ..color = Renk.kemik;
    void sira(double a, double b, double kivrim) {
      const ara = .0465;
      for (var x = a; x < b; x += ara) {
        final q = x * uz;
        c.drawPath(
          Path()
            ..moveTo(q - kivrim, 0)
            ..quadraticBezierTo(q + kivrim, h / 2, q - kivrim, h),
          dis,
        );
      }
    }

    sira(.02, .27, uz * .018);
    sira(.56, 1.04, uz * .035);
    c.restore();

    // Yatay direk ve gerçek santimleri.
    final r = Rect.fromLTWH(0, yDir, z.width, dirY);
    c.drawRect(
      r.shift(const Offset(-4, 7)),
      Paint()
        ..color = const Color(0x66000000)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 7),
    );
    final birim = inc ? 2.54 * px : px;
    final bant = inc ? 2 : 5;
    yatayDirekCiz(c, r, cm: birim * bant, kay: birim * bant - pay);
    final p = Paint();
    final n = ((z.width - pay) / birim).floor();
    for (var i = 0; i <= n; i++) {
      final buyuk = i % bant == 0;
      p.color = Renk.kemik.withValues(alpha: buyuk ? .9 : .45);
      c.drawRect(
        Rect.fromLTWH(pay + i * birim - .8, r.bottom + 5, 1.6, buyuk ? 12 : 7),
        p,
      );
    }
    final uc = pay + uz;
    c.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTRB(uc - 2.5, ust + h * .2, uc + 2.5, r.bottom + 14),
        const Radius.circular(2.5),
      ),
      Paint()..color = Renk.mor2,
    );
    c.restore();

    double x(double v) => ters ? z.width - v : v;
    metinCiz(
      c,
      damga,
      x(pay + uz * .42),
      ust + h * .54 + 5,
      dar(math.min(17, uz * .062), g: 75),
      yan: .5,
    );
    for (var i = bant; i <= n; i += bant) {
      final q = pay + i * birim;
      metinCiz(
        c,
        i + bant > n ? '$i ${birimL(inc ? 'in' : 'cm')}' : '$i',
        x(q),
        r.bottom + 32,
        yazi(13, k: 600, renk: Renk.ikinci, sat: 1),
        yan: .5,
      );
    }
  }

  @override
  bool shouldRepaint(_AyakBoya e) =>
      e.cm != cm || e.inc != inc || e.damga != damga || e.ters != ters;
}
