import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/app_provider.dart';
import '../../utils/daily_targets.dart';
import '../gun.dart';
import '../parcalar.dart';
import '../tema.dart';
import '../yollar.dart';
import 'plan_beslenme.dart';
import 'plan_bugun.dart';
import 'plan_parca.dart';
import 'plan_program.dart';
import 'ben_yazi.dart';

/// Plan sekmesi: Bugün, Program, Beslenme. Başlığın fotoğrafı bölümle
/// değişir, seçici sayfa kayınca üstte kalır.
class PlanSayfa extends StatefulWidget {
  const PlanSayfa({super.key});
  @override
  State<PlanSayfa> createState() => _PlanSayfaState();
}

class _PlanSayfaState extends State<PlanSayfa>
    with SingleTickerProviderStateMixin {
  final _k = ScrollController();
  final _y = ValueNotifier<double>(0);
  late final _gec = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 300),
    reverseDuration: const Duration(milliseconds: 110),
    value: 1,
  );

  /// Çizilen bölüm; [planSekmesi] değişince eskisi sönünce yenisi gelir.
  int _bolum = planSekmesi.value;

  @override
  void initState() {
    super.initState();
    Doku.yukle();
    _k.addListener(() => _y.value = _k.offset);
    planSekmesi.addListener(_degisti);
  }

  @override
  void dispose() {
    planSekmesi.removeListener(_degisti);
    _k.dispose();
    _y.dispose();
    _gec.dispose();
    super.dispose();
  }

  Future<void> _degisti() async {
    setState(() {}); // seçici hemen yerine geçer
    await _gec.reverse();
    if (!mounted) return;
    setState(() => _bolum = planSekmesi.value);
    // Aşağıdan gelen yeni bölümün başını görsün.
    if (_k.hasClients) {
      final en = _basYuk(context) - _dar(context);
      if (_k.offset > en) _k.jumpTo(en);
    }
    await _gec.forward();
  }

  double _basYuk(BuildContext c) =>
      MediaQuery.viewPaddingOf(c).top +
      89 +
      MediaQuery.textScalerOf(c).scale(82);
  double _dar(BuildContext c) => MediaQuery.viewPaddingOf(c).top + 58;

  @override
  Widget build(BuildContext context) {
    final alt = MediaQuery.viewPaddingOf(context).bottom;
    final p = context.watch<AppProvider>();
    final cumle = switch (planSekmesi.value) {
      0 => gunAyHafta(context, DateTime.now()).ilkBuyuk(context),
      1 => context.m(
        '$kProgramDays gün, 10 seviye. Gittikçe zorlaşır.',
        '{0} days, 10 levels. It gets harder as you go.',
        [kProgramDays],
      ),
      _ => context.m(
        '${p.profile?.age ?? 16} yaşına ve kilona göre bir gün',
        'A day built for age {0} and your weight',
        [p.profile?.age ?? 16],
      ),
    };
    return Stack(
      children: [
        _Fon(y: _y, bolum: planSekmesi.value),
        GestureDetector(
          onHorizontalDragEnd: (d) {
            final v = d.primaryVelocity ?? 0;
            if (v.abs() < 320) return;
            planSekmesi.value = (planSekmesi.value + (v < 0 ? 1 : -1)).clamp(
              0,
              2,
            );
          },
          child: CustomScrollView(
            controller: _k,
            slivers: [
              SliverPersistentHeader(
                pinned: true,
                delegate: _Bas(
                  enCok: _basYuk(context),
                  enAz: _dar(context),
                  ad: context.m('Plan', 'Plan'),
                  cumle: cumle,
                  secili: planSekmesi.value,
                  adlar: [
                    context.m('Bugün', 'Today'),
                    context.m('Program', 'Program'),
                    context.m('Beslenme', 'Food'),
                  ],
                ),
              ),
              SliverFadeTransition(
                opacity: CurvedAnimation(parent: _gec, curve: Curves.easeOut),
                sliver: SliverMainAxisGroup(
                  key: ValueKey(_bolum),
                  slivers: [
                    for (final w in switch (_bolum) {
                      0 => planBugun(context),
                      1 => planProgram(context),
                      _ => planBeslenme(context),
                    })
                      SliverToBoxAdapter(
                        child: Center(
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(
                              maxWidth: Olcu.enGenis,
                            ),
                            child: w,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              SliverToBoxAdapter(
                child: SizedBox(height: Olcu.sekme + alt + 28),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _Bas extends SliverPersistentHeaderDelegate {
  final double enCok, enAz;
  final String ad, cumle;
  final int secili;
  final List<String> adlar;
  const _Bas({
    required this.enCok,
    required this.enAz,
    required this.ad,
    required this.cumle,
    required this.secili,
    required this.adlar,
  });

  @override
  double get maxExtent => enCok;
  @override
  double get minExtent => enAz;

  @override
  Widget build(BuildContext context, double kay, bool ustune) {
    final ust = enAz - 58;
    final yol = enCok - enAz;
    final v = (kay / yol).clamp(0.0, 1.0);
    final perde = yumusak(kay, yol * .55, yol);
    final kenar =
        math.max(0.0, (MediaQuery.sizeOf(context).width - Olcu.enGenis) / 2) +
        Olcu.kenar;
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Positioned(
          left: 0,
          right: 0,
          top: 0,
          bottom: -14,
          child: IgnorePointer(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Renk.zemin.withValues(alpha: perde),
                    Renk.zemin.withValues(alpha: perde),
                    Renk.zemin.withValues(alpha: 0),
                  ],
                  stops: const [0, .82, 1],
                ),
              ),
            ),
          ),
        ),
        Positioned(
          left: kenar,
          right: kenar,
          top: ust + 14 - kay * .8,
          child: IgnorePointer(
            child: Opacity(
              opacity: 1 - yumusak(v, .1, .7),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(context.sayi(ad), style: dar(54)),
                  const SizedBox(height: 6),
                  TekSatir(cumle, yazi(16, k: 560, sat: 1.3)),
                ],
              ),
            ),
          ),
        ),
        Positioned(
          left: kenar,
          right: kenar,
          bottom: 7,
          child: Align(
            alignment: AlignmentDirectional.centerStart,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Parcali(
                genis: true,
                secenekler: adlar,
                secili: secili,
                sec: (i) => planSekmesi.value = i,
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  bool shouldRebuild(_Bas e) =>
      e.enCok != enCok ||
      e.enAz != enAz ||
      e.secili != secili ||
      e.cumle != cumle ||
      e.ad != ad;
}

/// Bölümün fotoğrafı; sayfadan yavaş kayar, dibi zemine karışır.
class _Fon extends StatelessWidget {
  final ValueNotifier<double> y;
  final int bolum;
  const _Fon({required this.y, required this.bolum});

  @override
  Widget build(BuildContext context) {
    final ust = MediaQuery.viewPaddingOf(context).top;
    final boylar = [ust + 330, ust + 700, ust + 420];
    const yollar = [
      'assets/gokyuzu/ufuk-pota.webp',
      'assets/gokyuzu/levha-ikindi.webp',
      'assets/gokyuzu/ufuk-yemek.webp',
    ];
    const hiza = [Alignment(-1, 0), Alignment(0, -1), Alignment(.35, -.6)];
    const orta = [Color(0x660F131A), Color(0x3D0F131A), Color(0x8F0F131A)];
    return ValueListenableBuilder<double>(
      valueListenable: y,
      builder: (_, v, resim) => Positioned(
        left: 0,
        right: 0,
        top: -v * .62 - (v < 0 ? v * .2 : 0),
        child: Visibility(visible: v < 900, child: resim!),
      ),
      child: IgnorePointer(
        child: Stack(
          children: [
            for (var i = 0; i < 3; i++)
              AnimatedOpacity(
                opacity: i == bolum ? 1 : 0,
                duration: Hareket.orta,
                child: SizedBox(
                  height: boylar[i],
                  width: double.infinity,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      // Potanın çemberi seçicinin arkasına gelsin diye ilk
                      // fotoğraf biraz yukarıdan başlar.
                      Positioned(
                        left: 0,
                        right: 0,
                        top: i == 0 ? -126 : 0,
                        // Zemine karışan perdenin altından sızmasın.
                        bottom: 3,
                        child: Image.asset(
                          yollar[i],
                          fit: BoxFit.cover,
                          alignment: hiza[i],
                          cacheWidth: 1179,
                          gaplessPlayback: true,
                          excludeFromSemantics: true,
                        ),
                      ),
                      Positioned.fill(
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                const Color(0x590F131A),
                                orta[i],
                                const Color(0xD90F131A),
                                Renk.zemin,
                              ],
                              stops: const [0, .45, .82, .985],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
