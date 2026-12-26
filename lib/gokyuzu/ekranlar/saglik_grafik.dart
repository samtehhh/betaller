import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../utils/haptics.dart';
import '../gun.dart';
import '../parcalar.dart';
import '../tema.dart';
import 'saglik_isaret.dart';
import '../../utils/num_format.dart';
import 'ben_yazi.dart';

/// Bir günün üç kaydı. Girilmeyen null.
class SaglikGunu {
  final DateTime tarih;
  final int? mg;
  final int? stres;
  final int? hava;
  final String not;
  const SaglikGunu(this.tarih, this.mg, this.stres, this.hava, this.not);

  bool get bos => mg == null && stres == null && hava == null;
}

/// Gün gün üç kayıt aynı sütunda: üstte hava, ortada stres, altta kafein
/// ve sınırı. Dokunulan günün değerleri altta yazar.
class SaglikGrafik extends StatefulWidget {
  final List<SaglikGunu> gunler;
  final int sinir;
  const SaglikGrafik({super.key, required this.gunler, required this.sinir});

  @override
  State<SaglikGrafik> createState() => _SaglikGrafikState();
}

class _SaglikGrafikState extends State<SaglikGrafik> {
  late int _sec = widget.gunler.length - 1;

  @override
  void didUpdateWidget(SaglikGrafik e) {
    super.didUpdateWidget(e);
    if (e.gunler.length != widget.gunler.length) {
      _sec = widget.gunler.length - 1;
    }
  }

  static const sol = 62.0;

  void _dokun(double x, double en) {
    final n = widget.gunler.length;
    final i = ((x - sol) / ((en - sol) / n)).floor().clamp(0, n - 1);
    if (i == _sec) return;
    Haptics.select();
    setState(() => _sec = i);
  }

  @override
  Widget build(BuildContext context) {
    final g = widget.gunler[_sec];
    final parcalar = [
      if (g.mg != null)
        context.sayi(
          '${g.mg}\u00A0${birimL('mg')} ${context.m('kafein', 'caffeine')}',
        ),
      if (g.stres != null) adKucuk(context, stresAdi(context, g.stres!)),
      if (g.hava != null)
        context.m(
          'hava ${havaAdi(context, g.hava!).toLowerCase()}',
          '{0} mood',
          [adKucuk(context, havaAdi(context, g.hava!))],
        ),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        LayoutBuilder(
          builder: (_, c) => Ayna(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTapDown: (e) => _dokun(e.localPosition.dx, c.maxWidth),
              onHorizontalDragUpdate: (e) =>
                  _dokun(e.localPosition.dx, c.maxWidth),
              child: TweenAnimationBuilder<double>(
                key: ValueKey(widget.gunler.length),
                tween: Tween(begin: 0, end: 1),
                duration: const Duration(milliseconds: 800),
                curve: Hareket.agir,
                builder: (context, v, _) => CustomPaint(
                  size: const Size(double.infinity, 216),
                  painter: _GrafikBoya(
                    l: widget.gunler,
                    sinir: widget.sinir,
                    sec: _sec,
                    gir: v,
                    adlar: [
                      context.m('Hava', 'Mood'),
                      context.m('Stres', 'Stress'),
                      context.m('Kafein', 'Caffeine'),
                    ],
                    gunAdi: [
                      for (final x in widget.gunler)
                        widget.gunler.length > 7
                            ? '${x.tarih.day}'
                            : _kisaGun(context, x.tarih.weekday),
                    ],
                    ters: Ayna.ters(context),
                  ),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 10),
        Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: '${gunAyHafta(context, g.tarih).ilkBuyuk(context)}\n',
                style: yazi(15, k: 680, sat: 1.4),
              ),
              TextSpan(
                text: g.bos
                    ? context.m('O gün kayıt yok', 'Nothing logged that day')
                    : [
                        context.sayi(parcalar.join(virgul(context))),
                        if (g.not.isNotEmpty) '"${g.not}"',
                      ].join('\n'),
                style: ince(15),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Üç harfte Pazar ile Pazartesi, Cuma ile Cumartesi karışmasın.
String _kisaGun(BuildContext c, int gun) => haftaGunuKisa(c, gun);

class _GrafikBoya extends CustomPainter {
  final List<SaglikGunu> l;
  final int sinir;
  final int sec;
  final double gir;
  final List<String> adlar;
  final List<String> gunAdi;
  final bool ters;
  const _GrafikBoya({
    required this.l,
    required this.sinir,
    required this.sec,
    required this.gir,
    required this.adlar,
    required this.gunAdi,
    required this.ters,
  });

  static final _onbellek = <String, TextPainter>{};
  static TextPainter _tp(String s, double boy, double k, Color r) =>
      _onbellek.putIfAbsent(
        '$s|$boy|$k|${r.toARGB32()}',
        () => TextPainter(
          text: TextSpan(
            text: s,
            style: yazi(boy, k: k, renk: r, sat: 1),
          ),
          textDirection: yaziYonu(s),
        )..layout(),
      );

  @override
  void paint(Canvas canvas, Size z) {
    const sol = _SaglikGrafikState.sol;
    final n = l.length;
    final en = (z.width - sol) / n;
    double cx(int i) => sol + en * (i + .5);
    const hava = 16.0; // hava satırının ortası
    const s1 = 44.0, s5 = 88.0; // stres 5 üstte, 1 altta
    const k0 = 190.0, kUst = 108.0; // kafein tabanı ve tavanı
    final p = Paint();

    // seçili gün
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(sol + en * sec + 1, 0, en - 2, z.height),
        const Radius.circular(8),
      ),
      p..color = const Color(0x1FF1EADD),
    );

    for (final (i, y) in [(0, hava), (1, (s1 + s5) / 2), (2, k0 - 10)]) {
      var t = _tp(adlar[i], 14, 580, Renk.ikinci);
      if (t.width > sol - 6) {
        t = _tp(
          adlar[i],
          math.max(9.5, 14 * (sol - 6) / t.width),
          580,
          Renk.ikinci,
        );
      }
      aynadaYaz(canvas, t, Offset(0, y - t.height / 2), ters);
    }

    // kafein ölçeği: sınır her zaman görünür
    final enCok = l.fold<double>(
      sinir * 1.15,
      (a, g) => (g.mg ?? 0) > a ? g.mg!.toDouble() : a,
    );
    double ky(double v) => k0 - (k0 - kUst) * v / enCok;

    Offset? once;
    for (var i = 0; i < n; i++) {
      final g = l[i];
      final u = ((gir * 1.6) - i / n * .6).clamp(0.0, 1.0);
      if (g.hava != null) {
        final b = n > 7 ? 18.0 : 25.0;
        canvas.save();
        canvas.translate(cx(i) - b / 2, hava - b / 2);
        HavaBoya(
          g.hava!,
          Renk.kemik.withValues(alpha: u * (i == sec ? 1 : .8)),
          n > 7 ? 2 : 1.8,
        ).paint(canvas, Size.square(b));
        canvas.restore();
      }
      if (g.stres != null) {
        final o = Offset(cx(i), s5 - (s5 - s1) * (g.stres! - 1) / 4);
        if (once != null && u > 0) {
          canvas.drawLine(
            once,
            Offset.lerp(once, o, u)!,
            Paint()
              ..color = const Color(0x66F1EADD)
              ..strokeWidth = 1.6,
          );
        }
        canvas.drawCircle(o, (i == sec ? 4.6 : 3.4) * u, p..color = Renk.kemik);
        once = o;
      } else {
        once = null;
      }
      final w = (en * .5).clamp(6.0, 18.0);
      if ((g.mg ?? 0) > 0) {
        final h = (k0 - ky(g.mg!.toDouble())) * u;
        final r = Rect.fromLTWH(cx(i) - w / 2, k0 - h, w, h);
        canvas.drawRRect(
          RRect.fromRectAndCorners(
            r,
            topLeft: const Radius.circular(2.5),
            topRight: const Radius.circular(2.5),
          ),
          p..color = g.mg! > sinir ? Renk.kizil : Renk.toprak,
        );
      }
      canvas.drawRect(
        Rect.fromLTWH(cx(i) - w / 2, k0, w, 1.6),
        p..color = Renk.kemik.withValues(alpha: g.mg == null ? .2 : .5),
      );
      final bugun = i == n - 1;
      final t = _tp(
        gunAdi[i],
        n > 7 ? 11.5 : 13,
        i == sec ? 700 : 560,
        bugun
            ? Renk.lila
            : i == sec
            ? Renk.kemik
            : Renk.sonuk,
      );
      aynadaYaz(canvas, t, Offset(cx(i) - t.width / 2, 200), ters);
    }

    // sınır çizgisi
    final y = ky(sinir.toDouble());
    canvas.drawRect(
      Rect.fromLTRB(sol, y - .6, sol + (z.width - sol) * gir, y + .6),
      p..color = Renk.kemik.withValues(alpha: .5),
    );
    final t = _tp('$sinir\u00A0${birimL('mg')}', 12, 600, Renk.ikinci);
    aynadaYaz(canvas, t, Offset(sol - 8 - t.width, y - t.height / 2), ters);
  }

  @override
  bool shouldRepaint(_GrafikBoya e) =>
      e.sec != sec || e.gir != gir || e.l != l || e.sinir != sinir;
}

/// Kafeinin yatay cetveli: dolan çentikler mg, uzun kemik çizgi sınır.
class KafeinCetveli extends StatelessWidget {
  final int mg;
  final int sinir;
  final String sinirAd;
  const KafeinCetveli({
    super.key,
    required this.mg,
    required this.sinir,
    required this.sinirAd,
  });

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: mg.toDouble()),
      duration: Hareket.uzun,
      curve: Hareket.agir,
      builder: (_, v, _) => CustomPaint(
        size: const Size(double.infinity, 66),
        painter: _KafeinBoya(v, mg, sinir, sinirAd),
      ),
    ),
  );
}

class _KafeinBoya extends CustomPainter {
  final double v;
  final int mg, sinir;
  final String ad;
  const _KafeinBoya(this.v, this.mg, this.sinir, this.ad);

  @override
  void paint(Canvas canvas, Size z) {
    // Çentik aralığı: 45'te 1 mg, 100'de 2 mg, 400'de 10 mg.
    final kucuk = sinir <= 50
        ? 1
        : sinir <= 100
        ? 2
        : 10;
    final orta = kucuk * 5;
    final buyuk = sinir <= 50
        ? 15
        : sinir <= 100
        ? 50
        : 200;
    var son = (sinir * 1.6 / buyuk).ceil() * buyuk;
    while (son < mg) {
      son += buyuk;
    }
    final adim = son / kucuk > 130 ? orta : kucuk;
    double x(num m) => (z.width - 2) * m / son;
    final p = Paint();
    const ust = 24.0;
    for (var m = 0; m <= son; m += adim) {
      final b = m % buyuk == 0, o = m % orta == 0;
      final dolu = m <= v && v > 0;
      p.color = dolu
          ? (m > sinir ? Renk.kizil : Renk.toprak)
          : Renk.kemik.withValues(alpha: .26);
      final h = b
          ? 20.0
          : o
          ? 15.0
          : 10.0;
      canvas.drawRect(Rect.fromLTWH(x(m), ust + 20 - h, 1.8, h), p);
      if (b && x(m) < z.width - 24 || m == 0) {
        _yaz(canvas, '$m', x(m), 52, z.width, .7);
      }
    }
    p.color = Renk.kemik;
    canvas.drawRect(Rect.fromLTWH(x(sinir) - .2, ust - 7, 2.2, 29), p);
    _yaz(canvas, ad, x(sinir), 0, z.width, 1);
  }

  void _yaz(Canvas c, String s, double x, double y, double en, double a) {
    final t = TextPainter(
      text: TextSpan(
        text: s,
        style: yazi(13, k: 600, renk: Renk.kemik.withValues(alpha: a), sat: 1),
      ),
      textDirection: yaziYonu(s),
    )..layout();
    t.paint(c, Offset((x - t.width / 2).clamp(0.0, en - t.width), y));
  }

  @override
  bool shouldRepaint(_KafeinBoya e) =>
      e.v != v || e.sinir != sinir || e.mg != mg || e.ad != ad;
}
