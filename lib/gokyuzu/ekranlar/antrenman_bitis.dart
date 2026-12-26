import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/app_provider.dart';
import '../eylem.dart';
import '../gun.dart';
import '../parcalar.dart';
import '../sahne.dart';
import '../tema.dart';
import 'antrenman_motor.dart';
import 'plan_parca.dart';

/// Antrenmanın sonu: yapılan süre göğe yazılır, hareketler direğe boyanır.
class AntrenmanBitis extends StatefulWidget {
  final String baslik;
  final AntrenmanMotoru motor;
  final int seriBas;
  final bool hakHarcandi;
  final VoidCallback kapat;
  const AntrenmanBitis({
    super.key,
    required this.baslik,
    required this.motor,
    required this.seriBas,
    required this.hakHarcandi,
    required this.kapat,
  });

  @override
  State<AntrenmanBitis> createState() => _AntrenmanBitisState();
}

class _AntrenmanBitisState extends State<AntrenmanBitis>
    with SingleTickerProviderStateMixin {
  late final _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1500),
  )..forward();

  @override
  void initState() {
    super.initState();
    Doku.yukle();
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = context.watch<AppProvider>();
    final m = widget.motor;
    final s = GokSahne.olcek(context);
    final ust = MediaQuery.viewPaddingOf(context).top;
    final kay = ust - 54 * s;
    final now = DateTime.now();
    final gun = Gun.icin(p.profile, p.latestHeight, now);
    final (a, b, f) = gun.gok(gun.dakika(now));
    const ad = ['sabah', 'ogle', 'ikindi', 'gece'];
    final vakit = ad[f > .5 ? b : a];
    final sn = m.gecen.round();
    final dkMi = sn >= 60;
    final sayi = dkMi ? (sn / 60).round() : sn;
    final n = m.biten.length;
    final hepsi = m.hepsiBitti;
    final kapanir = p.isPremium && p.canCompleteProgramDay(p.currentProgramDay);
    final kalanAliskanlik = bugunAliskanliklar(
      p,
    ).where((r) => !r.completed).length;
    final antrenman = BugunAntrenman.oku(p);
    final seriArtti = p.streak > widget.seriBas && p.streak >= 2;

    final satirlar = <String>[
      if (seriArtti)
        context.m('${p.streak} gün üst üste', '{0} days in a row', [p.streak])
      else if (antrenman.bitti && kalanAliskanlik > 0)
        context.m(
          'Günün tam olmasına $kalanAliskanlik alışkanlık kaldı',
          kalanAliskanlik == 1
              ? '1 habit left to finish your day'
              : '{0} habits left to finish your day',
          [kalanAliskanlik],
        ),
      if (widget.hakHarcandi)
        context.m(
          'Bu haftanın ücretsiz antrenmanı buydu',
          'That was this week\'s free workout',
        ),
    ];

    final kareEn =
        (math.min(MediaQuery.sizeOf(context).width, Olcu.enGenis) -
                2 * Olcu.kenar) /
            m.hareketler.length -
        3;

    final kiz = context.read<AppProvider>().profile?.gender == 'female';
    Widget kat(String on, double dy) => Positioned(
      left: -23 * s,
      top: math.min(0, -6 * s + kay) + dy,
      width: 434 * s,
      height: 494 * s,
      child: Image.asset(
        on == 'kisi'
            ? SahneResimleri.kisiYolu(vakit, kiz: kiz)
            : 'assets/gokyuzu/$on-$vakit.webp',
        fit: BoxFit.fill,
        cacheWidth: math.min(
          1300,
          (434 * s * MediaQuery.devicePixelRatioOf(context)).ceil(),
        ),
        gaplessPlayback: true,
        excludeFromSemantics: true,
      ),
    );

    return LayoutBuilder(
      builder: (context, kutu) => SingleChildScrollView(
        physics: const ClampingScrollPhysics(),
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: kutu.maxHeight),
          child: IntrinsicHeight(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(
                  height: 392 * s + kay,
                  child: Center(
                    child: SizedBox(
                      width: math.min(kutu.maxWidth, 393 * s),
                      child: AnimatedBuilder(
                        animation: _c,
                        builder: (context, _) {
                          double e(double x, double y) =>
                              Hareket.agir.transform(
                                ((_c.value - x) / (y - x)).clamp(0.0, 1.0),
                              );
                          final g = e(0, .62);
                          return Stack(
                            clipBehavior: Clip.hardEdge,
                            children: [
                              kat('gok', 0),
                              Positioned(
                                left: 18 * s,
                                right: 20 * s,
                                top: 98 * s + kay + 46 * (1 - g),
                                height: 140 * s,
                                child: Opacity(
                                  opacity: g,
                                  child: FittedBox(
                                    fit: BoxFit.scaleDown,
                                    alignment: AlignmentDirectional.centerStart,
                                    child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          '${(sayi * g).round()}',
                                          textScaler: TextScaler.noScaling,
                                          style: yazi(
                                            187 * s,
                                            k: 850,
                                            g: 64,
                                            sat: .75,
                                          ),
                                        ),
                                        SizedBox(width: 8 * s),
                                        Text(
                                          dkMi
                                              ? context.m('dk', 'min')
                                              : context.m('sn', 's'),
                                          textScaler: TextScaler.noScaling,
                                          style: dar(46 * s, g: 66),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              kat('kisi', 12 * (1 - g)),
                              Positioned(
                                left: 0,
                                right: 0,
                                bottom: 0,
                                height: 170 * s,
                                child: const DecoratedBox(
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      begin: Alignment.topCenter,
                                      end: Alignment.bottomCenter,
                                      colors: [
                                        Color(0x000F131A),
                                        Color(0x8C0F131A),
                                        Color(0xED0F131A),
                                        Renk.zemin,
                                      ],
                                      stops: [0, .4, .74, .96],
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                    ),
                  ),
                ),
                Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: Olcu.enGenis),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: Olcu.kenar,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            hepsi
                                ? context.m(
                                    '${widget.baslik} bitti',
                                    '{0} done',
                                    [widget.baslik],
                                  )
                                : context.m(
                                    '${m.buOturum.length} hareket yaptın',
                                    m.buOturum.length == 1
                                        ? 'You did 1 move'
                                        : 'You did {0} moves',
                                    [m.buOturum.length],
                                  ),
                            style: dar(40, g: 68, sat: 1.04),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            hepsi && n == 1
                                ? context.m(
                                    '1 hareket, ${m.yapilanSet} set',
                                    m.yapilanSet == 1
                                        ? '1 move, 1 set'
                                        : '1 move, {0} sets',
                                    [m.yapilanSet],
                                  )
                                : hepsi
                                ? context.m(
                                    '$n hareketin hepsi, ${m.yapilanSet} set',
                                    'All {0} moves, {1} sets',
                                    [n, m.yapilanSet],
                                  )
                                : context.m(
                                    '${m.yapilanSet} set. ${m.hareketler.length - n} hareket seni bekliyor.',
                                    '{0} sets. {1} still to go.',
                                    [m.yapilanSet, m.hareketler.length - n],
                                  ),
                            style: ince(16, const Color(0xFFD2CDC4)),
                          ),
                          const SizedBox(height: 20),
                          if (m.hareketler.length <= 8) ...[
                            Row(
                              children: [
                                for (final h in m.hareketler)
                                  Expanded(
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 1.5,
                                      ),
                                      child: _Kare(
                                        h.routineId,
                                        m.biten.contains(h.routineId),
                                        kareEn,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                            const SizedBox(height: 8),
                          ],
                          AnimatedBuilder(
                            animation: _c,
                            builder: (context, _) => CustomPaint(
                              size: const Size(double.infinity, 34),
                              painter: _HareketDiregi(
                                [
                                  for (final h in m.hareketler)
                                    m.biten.contains(h.routineId),
                                ],
                                Hareket.agir.transform(
                                  ((_c.value - .35) / .65).clamp(0.0, 1.0),
                                ),
                              ),
                            ),
                          ),
                          for (final (i, x) in satirlar.indexed)
                            Padding(
                              padding: EdgeInsets.only(top: i == 0 ? 20 : 6),
                              child: Text(
                                context.sayi(x),
                                style: i == 0
                                    ? yazi(18, k: 700, sat: 1.25)
                                    : ince(16),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
                const Spacer(),
                DipAlan(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (kapanir) ...[
                        AnaDugme(
                          context.m(
                            '${p.currentProgramDay + 1}. günü kapat',
                            'Close day {0}',
                            [p.currentProgramDay + 1],
                          ),
                          dokun: () {
                            if (gunuTamamla(context)) widget.kapat();
                          },
                        ),
                        const SizedBox(height: 4),
                        VazgecDugmesi(
                          yazi_: context.m('Sonra', 'Later'),
                          dokun: widget.kapat,
                        ),
                      ] else
                        AnaDugme(
                          context.m('Tamam', 'Done'),
                          dokun: widget.kapat,
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Yapılan hareketin karesi; yapılmayan karanlıkta kalır.
class _Kare extends StatelessWidget {
  final String id;
  final bool bitti;
  final double en;
  const _Kare(this.id, this.bitti, this.en);
  @override
  Widget build(BuildContext context) => Stack(
    children: [
      // Az hareketli oturumda kare genişler; basık kalıp başı kesmesin.
      HareketKare(
        id,
        en: en,
        boy: (en * .46).clamp(96.0, 170.0),
        kose: 6,
        hiza: const Alignment(0, -.2),
      ),
      if (!bitti)
        Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: const Color(0xC70F131A),
              borderRadius: BorderRadius.circular(6),
            ),
          ),
        ),
    ],
  );
}

/// Her hareket direğin bir bandı; yapılanlar soldan sağa boyanır.
class _HareketDiregi extends CustomPainter {
  final List<bool> biten;
  final double v;
  _HareketDiregi(this.biten, this.v) : super(repaint: Doku.degisti);

  @override
  void paint(Canvas canvas, Size s) {
    final n = biten.length;
    if (n == 0) return;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(2, 10, s.width - 10, s.height - 4),
        const Radius.circular(4),
      ),
      Paint()
        ..color = const Color(0x99000000)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 7),
    );
    canvas.save();
    canvas.clipRRect(
      RRect.fromRectAndRadius(Offset.zero & s, const Radius.circular(4)),
    );
    final w = s.width / n;
    for (var i = 0; i < n; i++) {
      yatayBant(
        canvas,
        Rect.fromLTWH(i * w, 0, w + .5, s.height),
        i,
        boya: biten[i] ? (v * n - i).clamp(0.0, 1.0) : 0,
      );
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(_HareketDiregi e) => e.v != v || e.biten != biten;
}
