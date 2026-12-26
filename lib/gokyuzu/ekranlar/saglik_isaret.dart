import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../utils/haptics.dart';
import '../parcalar.dart';
import '../tema.dart';

/// Ruh hâli havayla söylenir: 1 fırtınalı, 5 açık. Saklanan değer eskisi
/// gibi 1-5'tir.
String havaAdi(BuildContext c, int n) => switch (n) {
  1 => c.m('Fırtınalı', 'Stormy'),
  2 => c.m('Yağmurlu', 'Rainy'),
  3 => c.m('Bulutlu', 'Cloudy'),
  4 => c.m('Parçalı', 'Fair'),
  5 => c.m('Açık', 'Clear§clear sky'),
  _ => '',
};

String stresAdi(BuildContext c, int n) => switch (n) {
  1 => c.m('Çok sakin', 'Very calm'),
  2 => c.m('Sakin', 'Calm'),
  3 => c.m('Normal', 'Normal'),
  4 => c.m('Stresli', 'Stressed'),
  5 => c.m('Çok stresli', 'Very stressed'),
  _ => '',
};

class HavaIsareti extends StatelessWidget {
  final int hava;
  final double boy;
  final Color renk;
  final double kalin;
  const HavaIsareti(
    this.hava, {
    super.key,
    this.boy = 34,
    this.renk = Renk.kemik,
    this.kalin = 1.7,
  });
  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: CustomPaint(
      size: Size.square(boy),
      painter: HavaBoya(hava, renk, kalin),
    ),
  );
}

class HavaBoya extends CustomPainter {
  final int hava;
  final Color renk;
  final double kalin;
  const HavaBoya(this.hava, this.renk, this.kalin);

  /// Bulut: 24'lük ızgarada tabanı [y], ortası [x].
  static Path _bulut(double x, double y, double o) => Path()
    ..moveTo(x - 6.2 * o, y)
    ..cubicTo(x - 9.6 * o, y, x - 10 * o, y - 5.2 * o, x - 6.4 * o, y - 5.6 * o)
    ..cubicTo(
      x - 6 * o,
      y - 10 * o,
      x + .6 * o,
      y - 11 * o,
      x + 2.4 * o,
      y - 7.4 * o,
    )
    ..cubicTo(
      x + 6 * o,
      y - 9 * o,
      x + 9.4 * o,
      y - 5.8 * o,
      x + 7.8 * o,
      y - 3.4 * o,
    )
    ..cubicTo(x + 9.4 * o, y - 1.6 * o, x + 8 * o, y, x + 5.8 * o, y)
    ..close();

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 24);
    final p = Paint()
      ..color = renk
      ..style = PaintingStyle.stroke
      ..strokeWidth = kalin
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    void cizgi(double a, double b, double c, double d) =>
        canvas.drawLine(Offset(a, b), Offset(c, d), p);
    void gunes(double x, double y, double r, double u) {
      canvas.drawCircle(Offset(x, y), r, p);
      for (var i = 0; i < 8; i++) {
        final a = i * math.pi / 4;
        cizgi(
          x + math.cos(a) * (r + 2.4),
          y + math.sin(a) * (r + 2.4),
          x + math.cos(a) * (r + 2.4 + u),
          y + math.sin(a) * (r + 2.4 + u),
        );
      }
    }

    switch (hava) {
      case 1:
        canvas.drawPath(_bulut(12, 14.4, 1), p);
        canvas.drawPath(
          Path()
            ..moveTo(13.4, 12.4)
            ..lineTo(9.8, 17.8)
            ..lineTo(13.6, 17.8)
            ..lineTo(10.8, 22.4),
          p,
        );
      case 2:
        canvas.drawPath(_bulut(12, 14, 1), p);
        cizgi(8, 17.4, 6.8, 21);
        cizgi(12.4, 17.4, 11.2, 21);
        cizgi(16.8, 17.4, 15.6, 21);
      case 3:
        canvas.drawPath(_bulut(12, 18.4, 1.06), p);
      case 4:
        canvas.save();
        canvas.clipPath(
          Path.combine(
            PathOperation.difference,
            Path()..addRect(const Rect.fromLTWH(-2, -2, 28, 28)),
            _bulut(13.4, 20.4, .92),
          ),
        );
        gunes(8.6, 9, 4, 1.9);
        canvas.restore();
        canvas.drawPath(_bulut(13.4, 20.4, .92), p);
      default:
        gunes(12, 12, 4.6, 2.4);
    }
  }

  @override
  bool shouldRepaint(HavaBoya e) =>
      e.hava != hava || e.renk != renk || e.kalin != kalin;
}

/// Beş hava, yan yana. Seçilen kemik taş olur.
class HavaSecici extends StatelessWidget {
  final int secili;
  final ValueChanged<int> sec;
  const HavaSecici({super.key, required this.secili, required this.sec});

  @override
  Widget build(BuildContext context) => Row(
    children: [
      for (var n = 1; n <= 5; n++)
        Expanded(
          child: Padding(
            padding: EdgeInsetsDirectional.only(start: n == 1 ? 0 : 6),
            child: _Tas(
              secili: secili == n,
              etiket: havaAdi(context, n),
              dokun: () => sec(n),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  HavaIsareti(
                    n,
                    renk: secili == n ? Renk.murekkep : Renk.kemik,
                  ),
                  const SizedBox(height: 8),
                  FittedBox(
                    child: Text(
                      context.sayi(havaAdi(context, n)),
                      maxLines: 1,
                      style: yazi(
                        13,
                        k: 620,
                        sat: 1.1,
                        renk: secili == n ? Renk.murekkep : Renk.kemik,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
    ],
  );
}

class _Tas extends StatelessWidget {
  final bool secili;
  final String etiket;
  final VoidCallback dokun;
  final Widget child;
  final double yuk;
  const _Tas({
    required this.secili,
    required this.etiket,
    required this.dokun,
    required this.child,
    this.yuk = 86,
  });
  @override
  Widget build(BuildContext context) => Basilir(
    dokun: dokun,
    etiket: etiket,
    secili: secili,
    titre: false,
    child: CustomPaint(
      painter: YuzeyBoya(
        renkler: secili
            ? const [Color(0xFFFBF6EC), Color(0xFFE9E0CF)]
            : const [Color(0xFF2E3643), Renk.tus],
        duraklar: null,
        kose: 14,
        isik: secili ? .9 : .18,
        golge: secili ? .3 : 0,
        altKoyu: .18,
      ),
      child: Container(
        height: yuk,
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 5),
        child: child,
      ),
    ),
  );
}

/// Stresin beş hâli: düz çizgiden sık ve yüksek dalgaya.
class StresSecici extends StatelessWidget {
  final int secili;
  final ValueChanged<int> sec;
  const StresSecici({super.key, required this.secili, required this.sec});

  @override
  Widget build(BuildContext context) => Row(
    children: [
      for (var n = 1; n <= 5; n++)
        Expanded(
          child: Padding(
            padding: EdgeInsetsDirectional.only(start: n == 1 ? 0 : 7),
            child: _Tas(
              yuk: 64,
              secili: secili == n,
              etiket: stresAdi(context, n),
              dokun: () {
                Haptics.select();
                sec(n);
              },
              child: Center(
                child: CustomPaint(
                  size: const Size(48, 40),
                  painter: _DalgaBoya(
                    n,
                    secili == n ? Renk.murekkep : Renk.kemik,
                  ),
                ),
              ),
            ),
          ),
        ),
    ],
  );
}

class _DalgaBoya extends CustomPainter {
  final int n;
  final Color renk;
  const _DalgaBoya(this.n, this.renk);
  @override
  void paint(Canvas canvas, Size z) {
    final g = const [1.2, 5.0, 9.0, 13.0, 17.0][n - 1];
    final kez = const [1.0, 1.5, 2.5, 3.5, 5.5][n - 1];
    final y = Path();
    const m = 90;
    for (var i = 0; i <= m; i++) {
      final t = i / m;
      final zarf = math.sin(math.pi * t);
      final v = math.sin(t * kez * 2 * math.pi) * g * (.35 + .65 * zarf);
      final o = Offset(2 + t * (z.width - 4), z.height / 2 - v);
      i == 0 ? y.moveTo(o.dx, o.dy) : y.lineTo(o.dx, o.dy);
    }
    canvas.drawPath(
      y,
      Paint()
        ..color = renk
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.2
        ..strokeJoin = StrokeJoin.round
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(_DalgaBoya e) => e.n != n || e.renk != renk;
}

enum Icecek { kahve, cay, kola, enerji }

/// İçeceğin kabı ve içindeki sıvı.
class KapBoya extends CustomPainter {
  final Icecek i;
  const KapBoya(this.i);

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 24);
    final p = Paint()
      ..color = Renk.kemik
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final (Path kap, double seviye, Color sivi) = switch (i) {
      Icecek.kahve => (
        Path()
          ..moveTo(4, 7)
          ..lineTo(4, 17.4)
          ..quadraticBezierTo(4, 20.4, 7, 20.4)
          ..lineTo(13.4, 20.4)
          ..quadraticBezierTo(16.4, 20.4, 16.4, 17.4)
          ..lineTo(16.4, 7)
          ..close(),
        10.0,
        const Color(0xFF9A6236),
      ),
      Icecek.cay => (
        Path()
          ..moveTo(7.4, 2.8)
          ..cubicTo(7.6, 7, 10, 9, 8.6, 13)
          ..cubicTo(7.4, 16.4, 7.8, 20.6, 10, 20.6)
          ..lineTo(14, 20.6)
          ..cubicTo(16.2, 20.6, 16.6, 16.4, 15.4, 13)
          ..cubicTo(14, 9, 16.4, 7, 16.6, 2.8)
          ..close(),
        5.8,
        const Color(0xFFB9502C),
      ),
      Icecek.kola => (
        Path()
          ..moveTo(5.8, 4)
          ..lineTo(7.6, 20.6)
          ..lineTo(16.4, 20.6)
          ..lineTo(18.2, 4)
          ..close(),
        7.6,
        const Color(0xFF6B3A2A),
      ),
      Icecek.enerji => (
        Path()
          ..moveTo(8.6, 2.8)
          ..lineTo(15.4, 2.8)
          ..lineTo(16.8, 5)
          ..lineTo(16.8, 19)
          ..lineTo(15.4, 21.2)
          ..lineTo(8.6, 21.2)
          ..lineTo(7.2, 19)
          ..lineTo(7.2, 5)
          ..close(),
        9.4,
        const Color(0xFF3E83CC),
      ),
    };
    canvas.save();
    canvas.clipPath(kap);
    canvas.drawRect(Rect.fromLTWH(0, seviye, 24, 24), Paint()..color = sivi);
    canvas.restore();
    canvas.drawPath(kap, p);
    if (i == Icecek.kahve) {
      canvas.drawArc(
        Rect.fromCircle(center: const Offset(16.4, 12.6), radius: 3.6),
        -math.pi / 2,
        math.pi,
        false,
        p,
      );
    } else if (i == Icecek.kola) {
      canvas.drawLine(const Offset(13, 8), const Offset(15.4, 1.6), p);
    }
  }

  @override
  bool shouldRepaint(KapBoya e) => e.i != i;
}
