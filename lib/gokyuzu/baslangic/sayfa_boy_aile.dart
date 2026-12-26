import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../utils/haptics.dart';
import '../ekranlar/olc_direk.dart';
import '../parcalar.dart';
import '../tema.dart';
import 'durum.dart';
import 'ortak.dart';
import 'sayfa_boy_direk.dart';

/// Annen, sen, baban: aynı ölçekte üç direk. Anne ile babanınki tutamağından
/// ya da altındaki düğmelerle uzar, kısalır.
class AileAleti extends StatelessWidget {
  final BaslangicDurum d;
  final Widget birim;
  const AileAleti(this.d, {super.key, required this.birim});

  void _adim(bool baba, int n) => d.inc
      ? d.ebeveynIncSec(baba: baba, toplam: (baba ? d.babaInc : d.anneInc) + n)
      : d.ebeveynSec(baba: baba, cm: (baba ? d.baba : d.anne) + n);

  @override
  Widget build(BuildContext context) {
    final l = d.l;
    final az = d.hareketAz;
    Widget yan(bool baba) {
      final ad = baba ? l.dadLabel : l.motherLabel;
      return Expanded(
        child: Column(
          children: [
            Semantics(
              container: true,
              explicitChildNodes: true,
              label: ad,
              value: d.boyYaz(baba ? d.baba : d.anne),
              child: LayoutBuilder(
                builder: (_, k) => ArtiEksi(
                  // Boşluklar adı düğmelerden ayırır.
                  deger: '\u00A0\u00A0$ad\u00A0\u00A0',
                  en: math.min(76, k.maxWidth - 90),
                  azalt: () => _adim(baba, -1),
                  artir: () => _adim(baba, 1),
                ),
              ),
            ),
            const SizedBox(height: 4),
            BilmiyorumSatiri(
              key: ValueKey('ebeveyn-bilinmiyor-${baba ? 'baba' : 'anne'}'),
              ad: l.obParentUnknown,
              secili: baba ? d.babaBilinmiyor : d.anneBilinmiyor,
              sec: (v) => d.ebeveynBilinmiyor(baba: baba, v: v),
            ),
          ],
        ),
      );
    }

    return Column(
      children: [
        Align(alignment: AlignmentDirectional.centerEnd, child: birim),
        const SizedBox(height: 4),
        Expanded(child: _AileSahnesi(d)),
        const SizedBox(height: 10),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [yan(false), const SizedBox(width: 12), yan(true)],
        ),
        AnimatedSize(
          duration: az ? Duration.zero : Hareket.kisa,
          curve: Hareket.agir,
          alignment: Alignment.topCenter,
          child: d.ebeveynEksik
              ? Padding(
                  padding: const EdgeInsets.only(top: 2, bottom: 6),
                  child: Text(
                    context.sayi(l.obParentUnknownHint),
                    style: ince(14.5),
                  ),
                )
              : const SizedBox(width: double.infinity),
        ),
      ],
    );
  }
}

class _AileSahnesi extends StatefulWidget {
  final BaslangicDurum d;
  const _AileSahnesi(this.d);
  @override
  State<_AileSahnesi> createState() => _AileSahnesiState();
}

class _AileSahnesiState extends State<_AileSahnesi>
    with SingleTickerProviderStateMixin {
  late final _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1000),
  );

  /// Anne, sen, baba; santim.
  late List<double> _son, _bas;
  int? _tut;
  double _parmak = 0;
  bool _ilk = true;

  List<double> _hedef() => [
    widget.d.anne.toDouble(),
    widget.d.boy.toDouble(),
    widget.d.baba.toDouble(),
  ];

  @override
  void initState() {
    super.initState();
    _son = _hedef();
    _bas = [for (final v in _son) v - 40];
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_ilk) return;
    _ilk = false;
    MediaQuery.disableAnimationsOf(context) ? _c.value = 1 : _c.forward();
  }

  double _deger(int i) {
    if (_tut == i) return _parmak;
    final t = Hareket.agir.transform(_c.value);
    return _bas[i] + (_son[i] - _bas[i]) * t;
  }

  @override
  void didUpdateWidget(_AileSahnesi e) {
    super.didUpdateWidget(e);
    final h = _hedef();
    if ([0, 1, 2].every((i) => h[i] == _son[i])) return;
    _bas = [for (var i = 0; i < 3; i++) _deger(i)];
    _son = h;
    if (_tut != null) return;
    _otur();
  }

  void _otur() {
    _c.duration = Hareket.kisa;
    MediaQuery.disableAnimationsOf(context)
        ? _c.value = 1
        : _c.forward(from: 0);
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  void _surukle(double dy) {
    final d = widget.d, i = _tut!;
    final enAz = d.inc ? kEbeveynInc.$1 * 2.54 : kEbeveynCm.$1;
    final enCok = d.inc ? kEbeveynInc.$2 * 2.54 : kEbeveynCm.$2;
    setState(
      () => _parmak = (_parmak - dy / 5.4).clamp(
        enAz.toDouble(),
        enCok.toDouble(),
      ),
    );
    final baba = i == 2;
    if (d.inc) {
      final v = BaslangicDurum.cmdenInc(_parmak);
      if (v == (baba ? d.babaInc : d.anneInc) && !_bilinmez(i)) return;
      Haptics.select();
      d.ebeveynIncSec(baba: baba, toplam: v);
    } else {
      final v = _parmak.round();
      if (v == (baba ? d.baba : d.anne) && !_bilinmez(i)) return;
      Haptics.select();
      d.ebeveynSec(baba: baba, cm: v);
    }
  }

  bool _bilinmez(int i) => switch (i) {
    0 => widget.d.anneBilinmiyor,
    2 => widget.d.babaBilinmiyor,
    _ => false,
  };

  void _birak() {
    final i = _tut;
    if (i == null) return;
    _bas = [for (var k = 0; k < 3; k++) _deger(k)];
    setState(() => _tut = null);
    _otur();
  }

  @override
  Widget build(BuildContext context) {
    final d = widget.d;
    final ters = Directionality.of(context) == TextDirection.rtl;
    int? kim(Offset o, double en) {
      final x = ters ? en - o.dx : o.dx;
      return x < en * .4
          ? 0
          : x > en * .6
          ? 2
          : null;
    }

    return ExcludeSemantics(
      child: LayoutBuilder(
        builder: (context, k) => GestureDetector(
          behavior: HitTestBehavior.opaque,
          onVerticalDragStart: (e) {
            final i = kim(e.localPosition, k.maxWidth);
            if (i == null) return;
            _parmak = _deger(i);
            setState(() => _tut = i);
          },
          onVerticalDragUpdate: (e) {
            if (_tut != null) _surukle(e.delta.dy);
          },
          onVerticalDragEnd: (_) => _birak(),
          onVerticalDragCancel: _birak,
          onTapUp: (e) {
            // Boş direğe dokunmak onu geri getirir.
            final i = kim(e.localPosition, k.maxWidth);
            if (i == null || !_bilinmez(i)) return;
            Haptics.select();
            d.ebeveynBilinmiyor(baba: i == 2, v: false);
          },
          child: RepaintBoundary(
            child: CustomPaint(
              size: Size(k.maxWidth, k.maxHeight),
              painter: _AileBoya(
                deger: _deger,
                bos: [for (var i = 0; i < 3; i++) _bilinmez(i)],
                yaz: (cm) => d.inc
                    ? BaslangicDurum.incYaz(BaslangicDurum.cmdenInc(cm))
                    : '${cm.round()}',
                sen: d.l.youLabel,
                inc: d.inc,
                ters: ters,
                c: _c,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _AileBoya extends CustomPainter {
  final double Function(int) deger;
  final List<bool> bos;
  final String Function(double cm) yaz;
  final String sen;
  final bool inc, ters;
  _AileBoya({
    required this.deger,
    required this.bos,
    required this.yaz,
    required this.sen,
    required this.inc,
    required this.ters,
    required Listenable c,
  }) : super(repaint: Listenable.merge([c, DirekResim.degisti]));

  @override
  void paint(Canvas c, Size z) {
    final v = [deger(0), deger(1), deger(2)];
    // En uzun kişi yer açar; olağan boylarda direkler yerinden oynamaz.
    final tepe = math.max(180.0, v.reduce(math.max));
    final kisa = math.min(158.0, v.reduce(math.min));
    const ust = 52.0;
    final cm = math.min(
      4.6,
      math.max(1.0, (z.height - ust - 56) / (tepe - kisa)),
    );
    double y(double b) => ust + (tepe - b) * cm;
    // Sütunlar altlarındaki düğmelerin ortasında.
    final yarim = (z.width - 12) / 2;
    final x = [yarim / 2, z.width / 2, z.width - yarim / 2];
    double xx(int i) => ters ? z.width - x[i] : x[i];
    const en = [66.0, 40.0, 66.0];

    // Senin boyun ikisinin yanında nereye geliyor.
    final by = y(v[1]);
    final p = Paint()
      ..color = Renk.lila.withValues(alpha: .85)
      ..strokeWidth = 1.8
      ..strokeCap = StrokeCap.round;
    for (var q = 3.0; q < z.width - 3; q += 7) {
      final dolu = [0, 2].any((i) {
        final u = y(v[i]);
        return (q - xx(i)).abs() < 42 && by > u - 56 && by < u + 14;
      });
      if (!dolu) c.drawLine(Offset(q, by), Offset(q + 1.6, by), p);
    }

    for (var i = 0; i < 3; i++) {
      final r = Rect.fromLTRB(
        xx(i) - en[i] / 2,
        y(v[i]),
        xx(i) + en[i] / 2,
        z.height,
      );
      if (bos[i]) {
        _bosDirek(c, r);
        continue;
      }
      direkGolgesi(c, r, g: .4);
      direkCiz(c, r, ustDeger: v[i], cm: cm, bant: inc ? 4 * 2.54 : 10);
    }
    final alt = Rect.fromLTRB(
      -Olcu.kenar,
      z.height - 78,
      z.width + Olcu.kenar,
      z.height + 1,
    );
    c.drawRect(
      alt,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0x000F131A), Color(0xB30F131A), Renk.zemin],
          stops: [0, .55, .96],
        ).createShader(alt),
    );
    for (var i = 0; i < 3; i++) {
      final yy = y(v[i]);
      if (i == 1) {
        c.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(xx(1) - 24, yy - 2, 48, 4),
            const Radius.circular(2),
          ),
          Paint()..color = Renk.mor2,
        );
        metinCiz(c, yaz(v[1]), xx(1), yy - 10, dar(26), yan: .5);
        metinCiz(
          c,
          sen,
          xx(1),
          z.height - 6,
          yazi(15, k: 700, sat: 1),
          yan: .5,
        );
        continue;
      }
      if (!bos[i]) {
        morTutamak(
          c,
          Rect.fromLTWH(xx(i) - 40, yy - 5, 80, 28),
          kose: 8,
          ok: .8,
        );
      }
      metinCiz(
        c,
        bos[i] ? '?' : yaz(v[i]),
        xx(i),
        yy - 14,
        dar(42, renk: bos[i] ? Renk.ikinci : Renk.kemik),
        yan: .5,
      );
    }
  }

  /// Boyu bilinmeyenin yeri kesik çizgiyle durur.
  void _bosDirek(Canvas c, Rect r) {
    final p = Paint()
      ..color = Renk.kemik.withValues(alpha: .6)
      ..strokeWidth = 1.7
      ..strokeCap = StrokeCap.round;
    for (var y = r.top; y < r.bottom; y += 10) {
      c.drawLine(Offset(r.left, y), Offset(r.left, y + 5), p);
      c.drawLine(Offset(r.right, y), Offset(r.right, y + 5), p);
    }
    for (var x = r.left + 5; x < r.right - 5; x += 10) {
      c.drawLine(Offset(x, r.top), Offset(x + 5, r.top), p);
    }
  }

  @override
  bool shouldRepaint(_AileBoya e) => true;
}
