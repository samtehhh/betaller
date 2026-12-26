import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:intl/intl.dart' hide TextDirection;
import 'package:provider/provider.dart';

import '../../l10n/app_localizations.dart';
import '../../providers/app_provider.dart';
import '../../utils/constants.dart' show levelThresholds;
import '../../utils/localized_data.dart';
import '../gun.dart';
import '../parcalar.dart';
import '../sahne.dart';
import '../tema.dart';
import '../yollar.dart';

String _binlik(num n) =>
    NumberFormat.decimalPattern(Intl.defaultLocale ?? 'en').format(n);

/// Seviye: yatan boyalı direk toplam puanında biter, altındaki cetvel iki
/// seviyenin gerçek eşikleridir.
class SeviyeBolumu extends StatelessWidget {
  const SeviyeBolumu({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.watch<AppProvider>();
    final l = AppLocalizations.of(context)!;
    final son = p.level >= levelThresholds.length;
    final kalan = p.xpForNextLevel - p.totalXP;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(Olcu.kenar, 30, Olcu.kenar, 0),
          child: Row(
            children: [
              Text('${p.level}', style: dar(70, k: 850, g: 64, sat: .82)),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.m('Seviyen: ', 'Level: ') +
                          localizedLevelTitle(l, p.levelTitle),
                      style: baslik(22),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      son
                          ? context.m(
                              'En üst seviyedesin',
                              'You\'re at the top level',
                            )
                          : context.m(
                              '${p.level + 1}. seviyeye ${_binlik(kalan)}\u00A0puan',
                              '{0}\u00A0points to level {1}',
                              [_binlik(kalan), p.level + 1],
                            ),
                      style: ince(),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        _SeviyeCetveli(
          puan: p.totalXP.toDouble(),
          alt: p.xpForCurrentLevel,
          ust: son ? p.xpForCurrentLevel + 1000 : p.xpForNextLevel,
          seviye: p.level,
          son: son,
        ),
      ],
    );
  }
}

class _SeviyeCetveli extends StatefulWidget {
  final double puan;
  final int alt, ust, seviye;
  final bool son;
  const _SeviyeCetveli({
    required this.puan,
    required this.alt,
    required this.ust,
    required this.seviye,
    required this.son,
  });
  @override
  State<_SeviyeCetveli> createState() => _SeviyeCetveliState();
}

class _SeviyeCetveliState extends State<_SeviyeCetveli> {
  static ui.Image? _boya;

  @override
  void initState() {
    super.initState();
    if (_boya == null) {
      SahneResimleri.coz('assets/gokyuzu/direk-yatay.webp', 1062)
          .then((r) {
            _boya = r;
            if (mounted) setState(() {});
          })
          .catchError((_) {});
    }
  }

  @override
  Widget build(BuildContext context) => Semantics(
    label: '${_binlik(widget.puan.round())} / ${_binlik(widget.ust)}',
    child: TweenAnimationBuilder<double>(
      tween: Tween(begin: widget.alt.toDouble(), end: widget.puan),
      duration: const Duration(milliseconds: 1000),
      curve: Hareket.agir,
      builder: (context, v, _) => CustomPaint(
        size: const Size(double.infinity, 96),
        painter: _SeviyeBoya(
          v,
          widget.alt,
          widget.ust,
          widget.seviye,
          widget.son,
          _boya,
          context.m('puan', 'points'),
        ),
      ),
    ),
  );
}

class _SeviyeBoya extends CustomPainter {
  final double puan;
  final int alt, ust, seviye;
  final bool son;
  final ui.Image? boya;
  final String birim;
  const _SeviyeBoya(
    this.puan,
    this.alt,
    this.ust,
    this.seviye,
    this.son,
    this.boya,
    this.birim,
  );

  @override
  void paint(Canvas canvas, Size s) {
    final ara = (ust - alt).toDouble();
    final x0 = s.width * .1, x1 = s.width * .9;
    double x(double v) => x0 + (v - alt) / ara * (x1 - x0);
    final uc = x(puan);
    const py = 26.0, ph = 24.0;

    // Boru: direğin gideceği yer, ekranın iki kenarından taşar.
    final boru = Rect.fromLTWH(-10, py + 5, s.width + 20, ph - 10);
    canvas.drawRect(
      boru,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF4B5666), Color(0xFF2B333F), Color(0xFF171C24)],
          stops: [0, .45, 1],
        ).createShader(boru),
    );
    final d = Rect.fromLTRB(-10, py, uc, py + ph);
    canvas.drawRect(
      d.shift(const Offset(-3, 9)),
      Paint()
        ..color = const Color(0x8C000000)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6),
    );
    final im = boya;
    if (im != null) {
      final en = ph * im.width / im.height;
      canvas.save();
      canvas.clipRRect(
        RRect.fromRectAndCorners(
          d,
          topRight: const Radius.circular(3),
          bottomRight: const Radius.circular(3),
        ),
      );
      for (var sag = d.right; sag > d.left; sag -= en) {
        canvas.drawImageRect(
          im,
          Offset.zero & Size(im.width.toDouble(), im.height.toDouble()),
          Rect.fromLTWH(sag - en, py, en + .5, ph),
          Paint()..filterQuality = FilterQuality.medium,
        );
      }
      canvas.restore();
    } else {
      canvas.drawRect(d, Paint()..color = Renk.kemik);
    }

    // Cetvel: aralık gerçek puandır, sayısı yuvarlak olsun diye seçilir.
    final adim = [
      5,
      10,
      20,
      25,
      50,
      100,
      200,
      250,
      500,
      1000,
    ].firstWhere((a) => a / ara * (x1 - x0) >= 7, orElse: () => 1000);
    final p = Paint();
    final y0 = py + ph + 9;
    final bas = ((alt - x0 / (x1 - x0) * ara) / adim).ceil() * adim;
    for (var v = math.max(0, bas); x(v.toDouble()) < s.width; v += adim) {
      final buyuk = v % (adim * 5) == 0;
      p.color = Renk.kemik.withValues(alpha: v <= puan ? .85 : .3);
      canvas.drawRect(
        Rect.fromLTWH(x(v.toDouble()) - .75, y0, 1.5, buyuk ? 11 : 6),
        p,
      );
    }
    for (final (v, n) in [(alt, seviye), if (!son) (ust, seviye + 1)]) {
      final px = x(v.toDouble());
      p.color = Renk.kemik;
      canvas.drawRect(Rect.fromLTWH(px - 1.25, y0, 2.5, 18), p);
      final t = _t('$n', dar(20, renk: v <= puan ? Renk.kemik : Renk.ikinci));
      t.paint(canvas, Offset(px + 6, y0 + 13));
      t.dispose();
    }
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(uc - 2, py - 4, 4, ph + 26),
        const Radius.circular(2),
      ),
      Paint()..color = Renk.mor2,
    );
    final t = _t('${_binlik(puan.round())} $birim', yazi(14, k: 700, sat: 1.1));
    t.paint(
      canvas,
      Offset(
        (uc - t.width / 2).clamp(Olcu.kenar, s.width - Olcu.kenar - t.width),
        0,
      ),
    );
    t.dispose();
  }

  static TextPainter _t(String s, TextStyle st) => TextPainter(
    text: TextSpan(text: s, style: st),
    textDirection: yaziYonu(s),
  )..layout();

  @override
  bool shouldRepaint(_SeviyeBoya e) =>
      e.puan != puan || e.alt != alt || e.ust != ust || e.boya != boya;
}

/// Seri: kaç gün, en uzunu ve son 28 günün her birinde planın ne kadarı bitti.
class SeriKarti extends StatelessWidget {
  const SeriKarti({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.watch<AppProvider>();
    final n = DateTime.now();
    final gunler = [
      for (var i = 27; i >= 0; i--)
        p.dayCompletionRatio(DateTime(n.year, n.month, n.day - i)),
    ];
    final bugunBitti = p.allRoutinesCompleted;
    return Kart(
      dokun: () => seriAc(context),
      etiket: context.m('${p.streak} gün üst üste', '{0} days in a row', [
        p.streak,
      ]),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text('${p.streak}', style: dar(48, k: 850)),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  context.m(
                    'gün üst üste',
                    p.streak == 1 ? 'day in a row' : 'days in a row',
                  ),
                  style: yazi(16, k: 600),
                ),
              ),
              if (p.bestStreak > 0)
                Text(
                  context.m('en uzunu ${p.bestStreak}', 'best {0}', [
                    p.bestStreak,
                  ]),
                  style: yazi(15, k: 560, renk: Renk.ikinci),
                ),
            ],
          ),
          const SizedBox(height: 14),
          TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: 1),
            duration: const Duration(milliseconds: 900),
            curve: Hareket.agir,
            builder: (_, v, _) => Ayna(
              child: CustomPaint(
                size: const Size(double.infinity, 48),
                painter: _GunlerBoya(gunler, v),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Text(
                gunAy(context, DateTime(n.year, n.month, n.day - 27)),
                style: yazi(13, k: 560, renk: Renk.sonuk),
              ),
              const Spacer(),
              Text(
                bugunBitti
                    ? context.m('Bugün tamam', 'Today is done')
                    : context.m(
                        'Bugünü bitirince ${p.streak + 1}',
                        'Finish today for {0}',
                        [p.streak + 1],
                      ),
                style: yazi(13, k: 650, renk: Renk.kemik),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _GunlerBoya extends CustomPainter {
  final List<double> g;
  final double v;
  const _GunlerBoya(this.g, this.v);
  @override
  void paint(Canvas canvas, Size s) {
    final ad = s.width / g.length;
    final en = math.min(8.0, ad - 3);
    for (var i = 0; i < g.length; i++) {
      final bugun = i == g.length - 1;
      final x = i * (s.width - en) / (g.length - 1);
      final t = ((v * 1.6 - i / g.length * .6)).clamp(0.0, 1.0);
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(x, 0, en, s.height),
          const Radius.circular(2),
        ),
        Paint()..color = const Color(0xFF12161D),
      );
      final h = s.height * g[i].clamp(0.0, 1.0) * t;
      if (h > 0) {
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(x, s.height - h, en, h),
            const Radius.circular(2),
          ),
          Paint()
            ..color = bugun
                ? Renk.mor2
                : g[i] >= .999
                ? Renk.kemik
                : const Color(0xFF5B6675),
        );
      }
      if (bugun) {
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(x, 0, en, s.height).deflate(.75),
            const Radius.circular(2),
          ),
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1.5
            ..color = Renk.mor2,
        );
      }
    }
  }

  @override
  bool shouldRepaint(_GunlerBoya e) => e.v != v || e.g != g;
}
