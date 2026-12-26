import 'package:flutter/widgets.dart';

import '../ekranlar/rutin_kur_simge.dart';
import '../parcalar.dart';
import '../tema.dart';

/// Neden, engel ve ilk iş seçeneklerinin sade çizgi simgesi. Uygulamanın
/// öteki simgeleriyle aynı ızgara ve kalınlık.
Widget nedenSimgesi(String id, {Color renk = Renk.kemik, double boy = 23}) {
  Widget s(Cizim c) => Simge(c, boy: boy, renk: renk);
  Widget r(String e) => RutinSimge(e, boy: boy, renk: renk, kalin: 1.9);
  Widget k(_Ek e) =>
      CustomPaint(size: Size.square(boy), painter: _EkBoya(e, renk));
  return switch (id) {
    'confidence' => s(Cizim.durus),
    'impression' => s(Cizim.ben),
    'sports' => r('🏀'),
    'clothes' || 'wardrobe' => k(_Ek.aski),
    'photos' => s(Cizim.kamera),
    'potential' => s(Cizim.boyum),
    'stopped' => k(_Ek.durdu),
    'still' => k(_Ek.telefon),
    'first' => s(Cizim.bugun),
    'forget' => s(Cizim.zil),
    'time' => s(Cizim.saat),
    'exercises' => k(_Ek.video),
    'motivation' => r('🔥'),
    'bedtime' => s(Cizim.uyku),
    'meals' => s(Cizim.tabak),
    'muscle' => r('💪'),
    'team' => k(_Ek.forma),
    _ => s(Cizim.yuz),
  };
}

enum _Ek { aski, durdu, telefon, video, forma }

class _EkBoya extends CustomPainter {
  final _Ek e;
  final Color renk;
  const _EkBoya(this.e, this.renk);

  @override
  void paint(Canvas c, Size z) {
    c.scale(z.width / 24);
    final p = Paint()
      ..color = renk
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.9
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    void yol(List<double> n, {bool kapa = false}) {
      final y = Path()..moveTo(n[0], n[1]);
      for (var i = 2; i < n.length; i += 2) {
        y.lineTo(n[i], n[i + 1]);
      }
      if (kapa) y.close();
      c.drawPath(y, p);
    }

    void kutu(double l, double t, double w, double h, double r) => c.drawRRect(
      RRect.fromRectAndRadius(Rect.fromLTWH(l, t, w, h), Radius.circular(r)),
      p,
    );
    switch (e) {
      case _Ek.aski:
        c.drawPath(
          Path()
            ..moveTo(9.4, 6.4)
            ..cubicTo(9.4, 2.8, 14.8, 2.8, 14.6, 6.4)
            ..cubicTo(14.5, 8.2, 12, 8.2, 12, 10.6)
            ..lineTo(21, 17)
            ..quadraticBezierTo(21.6, 19.2, 19.4, 19.2)
            ..lineTo(4.6, 19.2)
            ..quadraticBezierTo(2.4, 19.2, 3, 17)
            ..lineTo(12, 10.6),
          p,
        );
      case _Ek.durdu:
        c.drawCircle(const Offset(12, 12), 8.6, p);
        yol([9.8, 9, 9.8, 15]);
        yol([14.2, 9, 14.2, 15]);
      case _Ek.telefon:
        kutu(6.4, 2.8, 11.2, 18.4, 2.6);
        yol([10.8, 18, 13.2, 18]);
      case _Ek.video:
        kutu(3, 5, 18, 14, 3);
        yol([10.2, 9.2, 14.8, 12, 10.2, 14.8], kapa: true);
      case _Ek.forma:
        c.drawPath(
          Path()
            ..moveTo(8, 3.4)
            ..cubicTo(8.4, 8.4, 6.8, 9.6, 5.2, 10.4)
            ..lineTo(5.2, 20.6)
            ..lineTo(18.8, 20.6)
            ..lineTo(18.8, 10.4)
            ..cubicTo(17.2, 9.6, 15.6, 8.4, 16, 3.4)
            ..moveTo(8, 3.4)
            ..lineTo(9.6, 3.4)
            ..cubicTo(9.8, 7.4, 14.2, 7.4, 14.4, 3.4)
            ..lineTo(16, 3.4),
          p,
        );
        yol([10.8, 13, 12.4, 12, 12.4, 17]);
    }
  }

  @override
  bool shouldRepaint(_EkBoya o) => o.e != e || o.renk != renk;
}

/// Yazıların ortak puntosu: en uzun kelime satıra, tamamı üç satıra ve
/// [yuk]'e sığana kadar küçülür (Almancada tek kelime satırı aşabiliyor).
double siganPunto(
  BuildContext context,
  List<String> metinler, {
  required double en,
  required TextStyle Function(double punto) stil,
  double yuk = double.infinity,
  double buyuk = 16.5,
}) {
  final t = TextPainter(
    textDirection: Directionality.of(context),
    textScaler: MediaQuery.textScalerOf(context),
  );
  var p = buyuk;
  for (; p > 9; p -= .25) {
    final s = stil(p);
    final sigar = metinler.every((m) {
      t
        ..text = TextSpan(text: m, style: s)
        ..layout(maxWidth: en);
      return t.minIntrinsicWidth <= en &&
          t.height <= yuk &&
          t.computeLineMetrics().length <= 3;
    });
    if (sigar) break;
  }
  t.dispose();
  return p;
}
