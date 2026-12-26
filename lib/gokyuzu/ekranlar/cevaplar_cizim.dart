import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../gun.dart';
import '../parcalar.dart';
import '../tema.dart';
import 'bildirim_saat.dart';

/// Haftanın yedi günü, sütun boyu o günün gerçek antrenman dakikası.
/// Cevap değişince sütunlar eski boylarından yenisine gider.
class HaftaCizimi extends StatefulWidget {
  /// Pazartesiden başlayarak dakikalar.
  final List<int> dk;
  const HaftaCizimi(this.dk, {super.key});
  @override
  State<HaftaCizimi> createState() => _HaftaCizimiState();
}

class _HaftaCizimiState extends State<HaftaCizimi>
    with SingleTickerProviderStateMixin {
  late final _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 800),
  )..forward();
  late List<double> _bas = List.filled(7, 0);
  late List<double> _son = [for (final d in widget.dk) d.toDouble()];

  double _d(int i) =>
      _bas[i] + (_son[i] - _bas[i]) * Hareket.agir.transform(_c.value);

  @override
  void didUpdateWidget(HaftaCizimi e) {
    super.didUpdateWidget(e);
    for (var i = 0; i < 7; i++) {
      if (_son[i] != widget.dk[i]) {
        _bas = [for (var k = 0; k < 7; k++) _d(k)];
        _son = [for (final d in widget.dk) d.toDouble()];
        _c.forward(from: 0);
        return;
      }
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Semantics(
    label: [
      for (var g = 1; g <= 7; g++)
        '${haftaGunu(context, g)} ${widget.dk[g - 1]} ${context.m('dakika', 'minutes')}',
    ].join(virgul(context)),
    child: RepaintBoundary(
      child: CustomPaint(
        size: const Size(double.infinity, 158),
        painter: _HaftaBoya(
          _d,
          _c,
          DateTime.now().weekday,
          [for (var g = 1; g <= 7; g++) GunSecici.kisa(context, g)],
          context.m('dk', 'min'),
          Ayna.ters(context),
        ),
      ),
    ),
  );
}

class _HaftaBoya extends CustomPainter {
  final double Function(int) d;
  final int bugun;
  final List<String> adlar;
  final String birim;
  final bool ters;
  _HaftaBoya(
    this.d,
    Listenable c,
    this.bugun,
    this.adlar,
    this.birim,
    this.ters,
  ) : super(repaint: c);

  @override
  void paint(Canvas canvas, Size s) {
    const alt = 24.0, ust = 24.0;
    final taban = s.height - alt;
    final v = [for (var i = 0; i < 7; i++) d(i)];
    final enCok = math.max(20.0, v.reduce(math.max));
    final olcek = (taban - ust) / enCok;
    final ara = s.width / 7;
    const w = 34.0;
    canvas.drawRect(
      Rect.fromLTWH(0, taban, s.width, 1.5),
      Paint()..color = Renk.kemik.withValues(alpha: .28),
    );
    for (var i = 0; i < 7; i++) {
      final x = ara * (ters ? 6 - i : i) + ara / 2;
      final b = i + 1 == bugun;
      final h = math.max(2.0, v[i] * olcek);
      final r = Rect.fromLTRB(x - w / 2, taban - h, x + w / 2, taban);
      canvas.drawRect(
        r.shift(const Offset(-6, 5)),
        Paint()
          ..color = const Color(0x59000000)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6),
      );
      canvas.drawRRect(
        RRect.fromRectAndCorners(
          r,
          topLeft: const Radius.circular(4),
          topRight: const Radius.circular(4),
        ),
        Paint()
          ..shader = LinearGradient(
            colors: b
                ? const [
                    Color(0xFF5E1FC2),
                    Color(0xFF7F3FEE),
                    Color(0xFF6D28D9),
                  ]
                : const [
                    Color(0xFFCFC5B1),
                    Color(0xFFF6EFE2),
                    Color(0xFFDDD3C0),
                  ],
            stops: const [0, .68, 1],
          ).createShader(r),
      );
      // Kuşaklar beş dakikada bir: sütunu sayarak okuyabilirsin.
      for (var m = 5; m < v[i] - .5; m += 5) {
        final y = taban - m * olcek;
        canvas.drawRect(
          Rect.fromLTWH(r.left, y - .6, w, 1.2),
          Paint()
            ..color = (b ? Renk.kemik : Renk.murekkep).withValues(alpha: .28),
        );
      }
      _yaz(canvas, '${v[i].round()}', x, taban - h - 5, dar(19), alttan: true);
      _yaz(
        canvas,
        adlar[i],
        x,
        taban + 7,
        yazi(
          13.5,
          k: b ? 750 : 560,
          renk: b ? Renk.kemik : Renk.ikinci,
          sat: 1.1,
        ),
      );
    }
    _yaz(
      canvas,
      birim,
      ters ? 8 : s.width - 8,
      0,
      yazi(12.5, k: 560, renk: Renk.ikinci, sat: 1),
    );
  }

  static void _yaz(
    Canvas c,
    String m,
    double x,
    double y,
    TextStyle st, {
    bool alttan = false,
  }) {
    final t = TextPainter(
      text: TextSpan(text: m, style: st),
      textDirection: yaziYonu(m),
    )..layout();
    t.paint(c, Offset(x - t.width / 2, alttan ? y - t.height : y));
    t.dispose();
  }

  @override
  bool shouldRepaint(_HaftaBoya e) => true;
}

/// Cevaplardan çıkan gün: göğün üstünde uyku, öğünler ve antrenman.
class GunSeridi extends StatefulWidget {
  final int yatis, kalkis, antrenman;
  final List<int> ogunler;
  const GunSeridi({
    super.key,
    required this.yatis,
    required this.kalkis,
    required this.antrenman,
    required this.ogunler,
  });
  @override
  State<GunSeridi> createState() => _GunSeridiState();
}

class _GunSeridiState extends State<GunSeridi> {
  @override
  void initState() {
    super.initState();
    GunGogu.yukle();
  }

  @override
  Widget build(BuildContext context) => RepaintBoundary(
    child: CustomPaint(
      size: const Size(double.infinity, 104),
      painter: _SeritBoya(
        widget,
        context.m('Uyku', 'Sleep'),
        context.m('Antrenman', 'Workout'),
        context.m('Öğün', 'Meals'),
      ),
    ),
  );
}

class _SeritBoya extends CustomPainter {
  final GunSeridi g;
  final String uyku, antrenman, ogun;
  _SeritBoya(this.g, this.uyku, this.antrenman, this.ogun)
    : super(repaint: GunGogu.degisti);

  // Şerit sabah 05'te başlar ki uyku ikiye bölünmesin.
  static const _bas = 5 * 60;

  @override
  void paint(Canvas canvas, Size s) {
    final im = GunGogu.resim;
    final w = s.width;
    double x(int dk) => ((dk - _bas) % 1440) / 1440 * w;
    if (im != null) {
      final p = Paint()..filterQuality = FilterQuality.medium;
      for (final o in [-1, 0]) {
        canvas.drawImageRect(
          im,
          Offset.zero & Size(im.width.toDouble(), im.height.toDouble()),
          Rect.fromLTWH((-_bas / 1440 - o) * w, 0, w, s.height),
          p,
        );
      }
    }
    final a = Offset.zero & s;
    canvas.drawRect(
      a,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0x330F131A), Color(0x4D0F131A), Color(0xD91B212B)],
          stops: [0, .5, 1],
        ).createShader(a),
    );
    final p = Paint();
    // Saat çentikleri
    for (var h = 0; h < 24; h++) {
      p.color = Renk.kemik.withValues(alpha: h % 6 == 0 ? .8 : .35);
      canvas.drawRect(
        Rect.fromLTWH(
          x(h * 60) - .75,
          s.height - (h % 6 == 0 ? 12 : 7),
          1.5,
          12,
        ),
        p,
      );
    }
    // Uyku: yatıştan kalkışa uzanan kuşak
    final u0 = x(g.yatis);
    var u1 = x(g.kalkis);
    final parca = <(double, double)>[];
    if (u1 < u0) {
      parca.addAll([(u0, w), (0, u1)]);
      u1 = w;
    } else {
      parca.add((u0, u1));
    }
    for (final (l, r) in parca) {
      canvas.drawRect(
        Rect.fromLTRB(l, s.height - 32, r, s.height - 24),
        p..color = Renk.lila,
      );
    }
    final gen = (parca.first.$2 - parca.first.$1);
    _yaz(
      canvas,
      uyku,
      parca.first.$1 + math.min(gen, 120) / 2,
      s.height - 52,
      w,
    );
    for (final (i, o) in g.ogunler.indexed) {
      final ox = x(o);
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(ox - 2, s.height - 36, 4, 16),
          const Radius.circular(2),
        ),
        p..color = Renk.toprak,
      );
      if (i == 0) _yaz(canvas, ogun, ox, s.height - 55, w);
    }
    final ax = x(g.antrenman);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(ax - 2.5, s.height - 58, 5, 38),
        const Radius.circular(2.5),
      ),
      p..color = Renk.kemik,
    );
    _yaz(canvas, antrenman, ax, s.height - 78, w);
  }

  static void _yaz(Canvas c, String m, double x, double y, double en) {
    final t = TextPainter(
      text: TextSpan(
        text: m,
        style: yazi(13.5, k: 700, sat: 1.1).copyWith(
          shadows: const [Shadow(color: Color(0xB30F131A), blurRadius: 6)],
        ),
      ),
      textDirection: yaziYonu(m),
    )..layout();
    t.paint(c, Offset((x - t.width / 2).clamp(12.0, en - t.width - 12), y));
    t.dispose();
  }

  @override
  bool shouldRepaint(_SeritBoya e) => true;
}
