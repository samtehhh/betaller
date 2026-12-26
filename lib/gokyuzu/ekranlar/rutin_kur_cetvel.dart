import 'package:flutter/material.dart';

import '../../utils/haptics.dart';
import '../tema.dart';

/// Yatay dakika cetveli: sürükleyince kayar, 5 dakikanın üstüne oturur.
/// Ortadaki mor çizgi seçilen süre.
class DakikaCetveli extends StatefulWidget {
  final int dakika;
  final ValueChanged<int> sec;
  static const enAz = 5, enCok = 120, adim = 5;
  const DakikaCetveli({super.key, required this.dakika, required this.sec});

  @override
  State<DakikaCetveli> createState() => _DakikaCetveliState();
}

class _DakikaCetveliState extends State<DakikaCetveli>
    with SingleTickerProviderStateMixin {
  static const _px = 4.6; // bir dakikanın eni
  late final AnimationController _c = AnimationController.unbounded(
    vsync: this,
    value: widget.dakika.toDouble(),
  );
  late int _son = widget.dakika;
  bool _tut = false;

  @override
  void didUpdateWidget(DakikaCetveli e) {
    super.didUpdateWidget(e);
    if (!_tut && widget.dakika != _son) {
      _son = widget.dakika;
      _git(_son.toDouble());
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  void _git(double v) =>
      _c.animateTo(v, duration: Hareket.orta, curve: Hareket.agir);

  int _oturt(double v) =>
      ((v / DakikaCetveli.adim).round() * DakikaCetveli.adim).clamp(
        DakikaCetveli.enAz,
        DakikaCetveli.enCok,
      );

  void _yaz(int v) {
    if (v == _son) return;
    _son = v;
    Haptics.select();
    widget.sec(v);
  }

  @override
  Widget build(BuildContext context) => Semantics(
    slider: true,
    label: context.m('Süre', 'Time'),
    value: '${widget.dakika} ${context.m('dakika', 'minutes')}',
    increasedValue: '${_oturt(widget.dakika + 5.0)}',
    decreasedValue: '${_oturt(widget.dakika - 5.0)}',
    onIncrease: () => widget.sec(_oturt(widget.dakika + 5.0)),
    onDecrease: () => widget.sec(_oturt(widget.dakika - 5.0)),
    child: GestureDetector(
      behavior: HitTestBehavior.opaque,
      onHorizontalDragStart: (_) {
        _tut = true;
        _c.stop();
      },
      onHorizontalDragUpdate: (e) {
        _c.value = (_c.value - e.delta.dx / _px).clamp(
          DakikaCetveli.enAz - 3.0,
          DakikaCetveli.enCok + 3.0,
        );
        _yaz(_oturt(_c.value));
      },
      onHorizontalDragEnd: (e) {
        _tut = false;
        final v = _oturt(_c.value - e.velocity.pixelsPerSecond.dx / _px * .16);
        _git(v.toDouble());
        _yaz(v);
      },
      onHorizontalDragCancel: () {
        _tut = false;
        _git(_son.toDouble());
      },
      onTapUp: (e) {
        final kutu = context.findRenderObject() as RenderBox;
        final v = _oturt(
          _c.value + (e.localPosition.dx - kutu.size.width / 2) / _px,
        );
        _git(v.toDouble());
        _yaz(v);
      },
      child: RepaintBoundary(
        child: CustomPaint(
          size: const Size(double.infinity, 74),
          painter: _CetvelBoya(_c),
        ),
      ),
    ),
  );
}

class _CetvelBoya extends CustomPainter {
  final AnimationController c;
  _CetvelBoya(this.c) : super(repaint: c);

  static final _tp = <int, TextPainter>{};

  @override
  void paint(Canvas canvas, Size z) {
    const px = _DakikaCetveliState._px;
    final o = z.width / 2;
    final p = Paint();
    canvas.clipRect(Offset.zero & z);
    for (var m = 0; m <= DakikaCetveli.enCok; m++) {
      final x = o + (m - c.value) * px;
      if (x < -20 || x > z.width + 20) continue;
      final u =
          (1 - ((x - o).abs() / (o * 1.12)) * ((x - o).abs() / (o * 1.12)))
              .clamp(0.0, 1.0);
      final uc = m % 15 == 0, bes = m % 5 == 0;
      p.color = Renk.kemik.withValues(
        alpha:
            u *
            (uc
                ? .95
                : bes
                ? .7
                : .32),
      );
      final h = uc
          ? 28.0
          : bes
          ? 19.0
          : 9.0;
      canvas.drawRect(Rect.fromLTWH(x - .8, 0, 1.6, h), p);
      if (uc) {
        final t = _tp.putIfAbsent(
          m,
          () => TextPainter(
            text: TextSpan(text: '$m', style: yazi(15, k: 650, sat: 1)),
            textDirection: TextDirection.ltr,
          )..layout(),
        );
        if (u > .25) t.paint(canvas, Offset(x - t.width / 2, 38));
      }
    }
    p.color = Renk.mor2;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(o - 2, 0, 4, 34),
        const Radius.circular(2),
      ),
      p,
    );
  }

  @override
  bool shouldRepaint(_CetvelBoya e) => false;
}
