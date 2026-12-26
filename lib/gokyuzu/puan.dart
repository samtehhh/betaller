import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../utils/num_format.dart';
import 'tema.dart';

/// App Store'daki genel puan. Mağazadan okunduğu tarih: 2026-12.
/// Puan değişince yalnız burası değişir.
const double kPuan = 4.8;

/// "4,8" / "4.8", uygulamanın dilinde.
String puanYaz([double v = kPuan]) => v.fixedL(1);

/// Mağaza puanı: iri dar rakam, yanında direğin kemik boyasıyla yıldızlar.
/// [canli] ise yıldızlar soldan sağa dolar, rakam da onlarla akar.
class PuanLevhasi extends StatefulWidget {
  final double yildiz;
  final bool canli;
  const PuanLevhasi({super.key, this.yildiz = 42, this.canli = false});
  @override
  State<PuanLevhasi> createState() => _PuanLevhasiState();
}

class _PuanLevhasiState extends State<PuanLevhasi>
    with SingleTickerProviderStateMixin {
  late final _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1300),
  );
  bool _basladi = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_basladi) return;
    _basladi = true;
    if (!widget.canli || MediaQuery.disableAnimationsOf(context)) {
      _c.value = 1;
    } else {
      _c.forward();
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ad = context.m('App Store puanımız', 'Our App Store rating');
    final y = widget.yildiz;
    // Rakamın boyu, yanındaki yıldız ve yazının toplam boyuna eşittir.
    final rakam = dar(y * 2.42, k: 840, g: 64, sat: 1);
    return Semantics(
      container: true,
      label: '$ad ${puanYaz()}',
      child: ExcludeSemantics(
        child: FittedBox(
          fit: BoxFit.scaleDown,
          alignment: AlignmentDirectional.centerStart,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Son hâlin yeri baştan ayrılır; sayı akarken yıldız oynamaz.
              Stack(
                children: [
                  Opacity(
                    opacity: 0,
                    child: Text(
                      puanYaz(),
                      textScaler: TextScaler.noScaling,
                      style: rakam,
                    ),
                  ),
                  AnimatedBuilder(
                    animation: _c,
                    builder: (_, _) => Text(
                      puanYaz(_dolan(_c.value)),
                      textScaler: TextScaler.noScaling,
                      style: rakam,
                    ),
                  ),
                ],
              ),
              SizedBox(width: y * .34),
              Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomPaint(
                    size: Size(y * 5.55, y),
                    painter: _YildizBoya(
                      _c,
                      ters: Directionality.of(context) == TextDirection.rtl,
                    ),
                  ),
                  const SizedBox(height: 7),
                  Text(
                    context.sayi(ad),
                    style: yazi(
                      16,
                      k: 600,
                      renk: const Color(0xFFE3DCCF),
                      sat: 1.2,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// [i]. yıldızın doluluğu; yıldızlar sırayla dolar, beşincisi puanda durur.
double _yildizDolu(double c, int i) =>
    Hareket.agir.transform(((c - i * .12) / .52).clamp(0.0, 1.0)) *
    (kPuan - i).clamp(0.0, 1.0);

/// Yıldızların toplam doluluğu: rakam bunu yazar, ikisi hep aynı anı gösterir.
double _dolan(double c) {
  var t = 0.0;
  for (var i = 0; i < 5; i++) {
    t += _yildizDolu(c, i);
  }
  return t;
}

/// Beş yıldız, direğin kemik boyasıyla; başlangıç yönünden dolar.
class _YildizBoya extends CustomPainter {
  final Animation<double> c;
  final bool ters;
  _YildizBoya(this.c, {this.ters = false}) : super(repaint: c);

  @override
  void paint(Canvas canvas, Size z) {
    if (ters) {
      canvas
        ..translate(z.width, 0)
        ..scale(-1, 1);
    }
    final r = z.height / 2;
    for (var i = 0; i < 5; i++) {
      final t = _yildizDolu(c.value, i);
      final m = Offset(r + i * (z.width - 2 * r) / 4, r + 1);
      final yol = Path();
      for (var k = 0; k < 10; k++) {
        final u = (k.isEven ? r : r * .46) * .94;
        final a = -math.pi / 2 + k * math.pi / 5;
        final o = m + Offset(math.cos(a), math.sin(a)) * u;
        k == 0 ? yol.moveTo(o.dx, o.dy) : yol.lineTo(o.dx, o.dy);
      }
      yol.close();
      final kenar = Paint()
        ..style = PaintingStyle.stroke
        ..strokeJoin = StrokeJoin.round
        ..strokeWidth = 3;
      if (t < 1) {
        canvas
          ..drawPath(yol, Paint()..color = Renk.kemik.withValues(alpha: .16))
          ..drawPath(yol, kenar..color = Renk.kemik.withValues(alpha: .34));
      }
      if (t <= 0) continue;
      final alan = Rect.fromCircle(center: m, radius: r);
      final boya = Paint()
        ..shader = const LinearGradient(
          begin: Alignment(.7, -1),
          end: Alignment(-.5, 1),
          colors: [Color(0xFFFFFBF2), Color(0xFFE2D8C5)],
        ).createShader(alan);
      canvas.save();
      canvas.clipRect(
        Rect.fromLTRB(
          alan.left - 2,
          -2,
          alan.left - 2 + (2 * r + 4) * t,
          z.height + 4,
        ),
      );
      canvas.drawPath(yol, boya);
      canvas.drawPath(
        yol,
        boya
          ..style = PaintingStyle.stroke
          ..strokeJoin = StrokeJoin.round
          ..strokeWidth = 3,
      );
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(_YildizBoya e) => e.ters != ters;
}
