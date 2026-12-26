import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../tema.dart';

// Kendi hareketinin simgesi. Saklanan değer eskisiyle aynı emoji'dir;
// ekranda onun tek kalınlıkta çizgi hâli durur.

/// Türe göre önce gelenler; kalanı arkadan sıralanır.
const _tureGore = <String, List<String>>{
  'exercise': ['💪', '🏃', '🏀', '🦘', '🧗', '🏊', '🚴', '🤸', '🔥', '⚡'],
  'nutrition': ['🥗', '🥛', '🍎', '🥚', '🐟', '🥜'],
  'sleep': ['🌙', '🌅', '🧠', '🌟'],
  'posture': ['🧘', '🦴', '🐍', '❤️'],
};

List<String> rutinSimgeleri(String tur) => [
  ...?_tureGore[tur],
  for (final e in _tureGore.entries)
    if (e.key != tur) ...e.value,
];

/// Emoji'nin çizgi hâli; tanınmayan emoji için halter.
class RutinSimge extends StatelessWidget {
  final String emoji;
  final double boy;
  final Color renk;
  final double kalin;
  const RutinSimge(
    this.emoji, {
    super.key,
    this.boy = 26,
    this.renk = Renk.kemik,
    this.kalin = 1.8,
  });

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: CustomPaint(
      size: Size.square(boy),
      painter: _RutinBoya(emoji, renk, kalin),
    ),
  );
}

class _RutinBoya extends CustomPainter {
  final String e;
  final Color renk;
  final double kalin;
  const _RutinBoya(this.e, this.renk, this.kalin);

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 24);
    final p = Paint()
      ..color = renk
      ..style = PaintingStyle.stroke
      ..strokeWidth = kalin
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    void c(List<double> n, {bool kapa = false}) {
      final y = Path()..moveTo(n[0], n[1]);
      for (var i = 2; i < n.length; i += 2) {
        y.lineTo(n[i], n[i + 1]);
      }
      if (kapa) y.close();
      canvas.drawPath(y, p);
    }

    void o(double x, double y, double r) =>
        canvas.drawCircle(Offset(x, y), r, p);
    void nokta(double x, double y, double r) =>
        canvas.drawCircle(Offset(x, y), r, Paint()..color = renk);
    void yay(double x, double y, double r, double b, double d) =>
        canvas.drawArc(
          Rect.fromCircle(center: Offset(x, y), radius: r),
          b * math.pi / 180,
          d * math.pi / 180,
          false,
          p,
        );
    void yol(double x, double y, List<List<double>> l, {bool kapa = false}) {
      final q = Path()..moveTo(x, y);
      for (final k in l) {
        q.cubicTo(k[0], k[1], k[2], k[3], k[4], k[5]);
      }
      if (kapa) q.close();
      canvas.drawPath(q, p);
    }

    void dalga(double y) => yol(3, y, [
      [5, y - 1.8, 7, y - 1.8, 9, y],
      [11, y + 1.8, 13, y + 1.8, 15, y],
      [17, y - 1.8, 19, y - 1.8, 21, y],
    ]);

    switch (e) {
      case '🏃':
        nokta(15, 4.6, 2);
        c([13.6, 8.4, 11, 14, 14.4, 16.4, 13.6, 21]);
        c([11, 14, 8.8, 17.6, 4.6, 17.4]);
        c([13.6, 8.4, 9.4, 8.6, 7.4, 12]);
        c([13.6, 8.4, 16, 11.4, 19.4, 11]);
      case '🧘':
        nokta(12, 4.8, 2.1);
        c([12, 8.6, 12, 14.4]);
        c([12, 9.2, 7.6, 12.6, 5, 16]);
        c([12, 9.2, 16.4, 12.6, 19, 16]);
        c([12, 14.4, 5.4, 18.6, 13.6, 20]);
        c([12, 14.4, 18.6, 18.6, 10.4, 20]);
      case '🦘':
        nokta(12, 4.4, 2);
        c([12, 8, 12, 13]);
        c([12, 8.6, 8, 8, 6.4, 4.4]);
        c([12, 8.6, 16, 8, 17.6, 4.4]);
        c([12, 13, 8.4, 14.8, 9.6, 18.2]);
        c([12, 13, 15.6, 14.8, 14.4, 18.2]);
        c([6, 21.4, 18, 21.4]);
      case '🌅':
        c([3, 18.5, 21, 18.5]);
        yay(12, 18.5, 5.5, 180, 180);
        c([12, 5, 12, 8]);
        c([4.6, 9.2, 6.5, 11.1]);
        c([19.4, 9.2, 17.5, 11.1]);
      case '🌙':
        canvas.drawPath(
          Path()
            ..moveTo(19.6, 14.4)
            ..arcToPoint(
              const Offset(9.6, 4.4),
              radius: const Radius.circular(8.2),
              largeArc: true,
            )
            ..arcToPoint(
              const Offset(19.6, 14.4),
              radius: const Radius.circular(7),
              clockwise: false,
            )
            ..close(),
          p,
        );
      case '🥗':
        c([3, 12, 21, 12]);
        yay(12, 12, 8.4, 0, 180);
        yol(9.4, 12, [
          [6, 9.4, 6.4, 5.6, 9.2, 3.6],
          [11.8, 5.8, 12.4, 9.2, 11.6, 12],
        ]);
        yol(13.6, 9, [
          [14.4, 6.6, 16.4, 5.8, 18.6, 6.2],
          [18.8, 8.6, 18.2, 10.6, 16.6, 12],
        ]);
      case '🥛':
        c([6, 3.6, 18, 3.6, 16.4, 20.4, 7.6, 20.4], kapa: true);
        c([6.7, 10.4, 17.3, 10.4]);
      case '🍎':
        yol(12, 8, [
          [9.4, 5.8, 4.4, 6.8, 4.4, 12.4],
          [4.4, 17.6, 8, 20.8, 10, 20.8],
          [11, 20.8, 11.2, 20.2, 12, 20.2],
          [12.8, 20.2, 13, 20.8, 14, 20.8],
          [16, 20.8, 19.6, 17.6, 19.6, 12.4],
          [19.6, 6.8, 14.6, 5.8, 12, 8],
        ]);
        yol(12, 8, [
          [12, 5.4, 13, 3.6, 15, 2.8],
        ]);
      case '🥚':
        yol(12, 3, [
          [15.8, 3, 18.8, 9, 18.8, 13.6],
          [18.8, 18, 15.8, 21, 12, 21],
          [8.200, 21, 5.2, 18, 5.2, 13.6],
          [5.2, 9, 8.2, 3, 12, 3],
        ], kapa: true);
      case '🐟':
        yol(16, 12, [
          [13.400, 6.600, 6.600, 6.400, 2.800, 12],
          [6.6, 17.6, 13.4, 17.4, 16, 12],
        ]);
        c([16, 12, 21, 7.4, 21, 16.6], kapa: true);
        nokta(7, 11, 1.1);
      case '🥜':
        yol(14.8, 3.200, [
          [18.600, 2.600, 21.200, 5.600, 20.200, 8.800],
          [19.400, 11.400, 16, 11.600, 14.800, 14],
          [13.600, 16.800, 13.400, 20.200, 9.400, 20.800],
          [5.200, 21.200, 2.800, 17.600, 4, 14.200],
          [5.200, 11.200, 8.800, 11.200, 10, 8.800],
          [11, 6.6, 11.6, 3.8, 14.8, 3.2],
        ], kapa: true);
        c([15.4, 6.6, 15.4, 6.7]);
        c([8.4, 16.4, 8.4, 16.5]);
      case '🏀':
        o(12, 12, 8.8);
        c([3.2, 12, 20.8, 12]);
        c([12, 3.2, 12, 20.8]);
        yay(1.2, 12, 7, -54, 108);
        yay(22.8, 12, 7, 126, 108);
      case '🏊':
        nokta(17.6, 8.8, 2.1);
        c([4.4, 13.4, 9.8, 7.4, 14.6, 12.8]);
        dalga(16.6);
        dalga(20.8);
      case '🚴':
        o(5.8, 16.2, 3.8);
        o(18.2, 16.2, 3.8);
        c([5.8, 16.2, 9.4, 9, 15.6, 9, 11.8, 16.2], kapa: true);
        c([9.4, 9, 11.8, 16.2]);
        c([18.2, 16.2, 15, 6, 17.6, 6]);
        c([7.8, 6.6, 10.8, 6.6]);
        c([9.4, 9, 9, 6.6]);
      case '🧗':
        c([3, 3.6, 21, 3.6]);
        c([8.4, 3.6, 10.4, 10.6, 12, 11, 13.6, 10.6, 15.6, 3.6]);
        nokta(12, 7.4, 1.9);
        c([12, 11, 12, 16]);
        c([12, 16, 10, 21.4]);
        c([12, 16, 14, 21.4]);
      case '🤸':
        nokta(17.8, 6.8, 2);
        yol(10, 14, [
          [10, 11.4, 11.4, 9.4, 14.6, 9],
        ]);
        c([10, 14, 7, 21.2]);
        c([10, 14, 13.6, 21.2]);
        yol(14.6, 9, [
          [14.4, 5.4, 16.4, 3, 20.6, 2.8],
        ]);
        c([13.2, 9.6, 15.6, 13.2]);
      case '🧠':
        yol(12, 4.4, [
          [9.6, 2.6, 6.8, 4, 6.8, 6.4],
          [4.2, 7, 3.4, 10, 5, 11.8],
          [3.4, 14, 4.4, 17, 7, 17.4],
          [7.6, 20.4, 10.8, 21, 12, 19],
        ]);
        yol(12, 4.4, [
          [14.4, 2.6, 17.2, 4, 17.2, 6.4],
          [19.8, 7, 20.6, 10, 19, 11.8],
          [20.6, 14, 19.6, 17, 17, 17.4],
          [16.4, 20.4, 13.2, 21, 12, 19],
        ]);
        c([12, 4.4, 12, 19]);
        c([8.8, 9.2, 8.8, 12, 12, 13.4]);
        c([15.2, 9.2, 15.2, 12, 12, 13.4]);
      case '🔥':
        yol(12.6, 2.8, [
          [13.4, 7, 18.8, 9.4, 18.8, 14.4],
          [18.8, 18.4, 15.8, 21.2, 12, 21.2],
          [8.2, 21.2, 5.2, 18.4, 5.2, 14.4],
          [5.2, 11.8, 6.6, 10, 8.2, 8.6],
          [8.6, 10.4, 9.4, 11.4, 10.4, 11.8],
          [10, 8, 10.6, 5, 12.6, 2.8],
        ], kapa: true);
      case '⚡':
        c([
          13.4,
          2.8,
          5.8,
          13.6,
          11.4,
          13.6,
          10.400,
          21.2,
          18.4,
          10,
          12.6,
          10,
        ], kapa: true);
      case '🌟':
        final q = Path();
        for (var i = 0; i < 10; i++) {
          final r = i.isEven ? 9.6 : 4.2;
          final a = -math.pi / 2 + i * math.pi / 5;
          final n = Offset(12 + r * math.cos(a), 12.8 + r * math.sin(a));
          i == 0 ? q.moveTo(n.dx, n.dy) : q.lineTo(n.dx, n.dy);
        }
        canvas.drawPath(q..close(), p);
      case '🐍':
        nokta(18, 6.4, 2.1);
        yol(3, 18.4, [
          [9, 18.4, 13.6, 18.8, 16.4, 10.4],
        ]);
        c([15.600, 12.6, 18.8, 18.4]);
        c([3, 21.4, 21, 21.4]);
      case '🦴':
        for (var i = 0; i < 4; i++) {
          canvas.drawRRect(
            RRect.fromRectAndRadius(
              Rect.fromLTWH(8.2, 2.8 + i * 4.8, 7.6, 3),
              const Radius.circular(1.4),
            ),
            p,
          );
          c([5.4, 4.3 + i * 4.8, 5.5, 4.3 + i * 4.8]);
          c([18.5, 4.3 + i * 4.8, 18.6, 4.3 + i * 4.8]);
        }
      case '❤️':
        yol(12, 20.4, [
          [5.6, 15.6, 3.2, 12.4, 3.2, 8.8],
          [3.2, 5.8, 5.4, 3.8, 7.8, 3.8],
          [9.6, 3.8, 11.2, 4.8, 12, 6.6],
          [12.8, 4.8, 14.4, 3.8, 16.2, 3.8],
          [18.6, 3.8, 20.8, 5.8, 20.8, 8.8],
          [20.8, 12.4, 18.4, 15.6, 12, 20.4],
        ], kapa: true);
      default:
        c([8, 12, 16, 12]);
        c([7.4, 6.6, 7.4, 17.4]);
        c([16.6, 6.6, 16.6, 17.4]);
        c([3.8, 9, 3.8, 15]);
        c([20.2, 9, 20.2, 15]);
    }
  }

  @override
  bool shouldRepaint(_RutinBoya x) =>
      x.e != e || x.renk != renk || x.kalin != kalin;
}
