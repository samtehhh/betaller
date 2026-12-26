import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../l10n/app_localizations.dart';
import '../../providers/app_provider.dart';
import '../../utils/localized_data.dart';
import '../parcalar.dart';
import '../tema.dart';
import '../yollar.dart';
import 'bugun_alt_cizim.dart';
import 'yapraklar.dart';

int _al(Map<String, dynamic> g, String k, int yoksa) =>
    (g[k] as num?)?.toInt() ?? yoksa;
bool _bitti(Map<String, dynamic> g) => g['completed'] == true;

/// Günlük ve haftalık görevler: bitmeyenler önce, en çok üçü. Tamamı yaprakta.
class Gorevler extends StatelessWidget {
  const Gorevler({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.watch<AppProvider>();
    final l = p.activeChallenges;
    if (l.isEmpty) return const SizedBox.shrink();
    final sirali = [
      ...l.where((g) => !_bitti(g)),
      ...l.where(_bitti),
    ].take(3).toList();
    final kalan = l.where((g) => !_bitti(g)).length;
    final gunluk = l.any((g) => g['type'] == 'daily' && !_bitti(g));
    final aksam = DateTime.now().hour >= 18;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        BolumBasi(
          context.m('Görevler', 'Challenges'),
          alt: kalan == 0
              ? context.m('Hepsi bitti', 'All done')
              : aksam && gunluk
              ? context.m(
                  'Günlük olanlar bu gece bitiyor',
                  'The daily ones end tonight',
                )
              : _seviye(context, p),
          eylem: context.m('Tümü', 'All'),
          dokun: () => gorevYapragi(context),
        ),
        const SizedBox(height: 8),
        for (final (i, g) in sirali.indexed) GorevSatiri(g, cizgi: i > 0),
      ],
    );
  }
}

String _seviye(BuildContext context, AppProvider p) {
  final kalan = p.xpForNextLevel - p.totalXP;
  return kalan <= 0
      ? context.m('Seviye ${p.level}', 'Level {0}', [p.level])
      : context.m(
          'Seviye ${p.level}, sonrakine $kalan\u00A0XP',
          'Level {0}, {1}\u00A0XP to the next',
          [p.level, kalan],
        );
}

/// Bir görev: solda ilerleme, altında her adımı bir bölme olan cetvel.
class GorevSatiri extends StatelessWidget {
  final Map<String, dynamic> g;
  final bool cizgi;
  final double kenar;
  const GorevSatiri(
    this.g, {
    super.key,
    this.cizgi = false,
    this.kenar = Olcu.kenar,
  });

  VoidCallback _yap(BuildContext context) => switch (g['id']) {
    'daily_water' || 'weekly_water_5' => () => suYapragi(context),
    'daily_sleep_early' || 'weekly_sleep_5' => () => uykuYapragi(context),
    'weekly_measure' => () => olcAc(context),
    _ => () => sekmeyeGit(context, 2, plan: 0),
  };

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final id = g['id'] as String? ?? '';
    final bitti = _bitti(g);
    final hedef = _al(g, 'target', 1);
    final n = bitti ? hedef : _al(g, 'progress', 0).clamp(0, hedef);
    final haftalik = g['type'] == 'weekly';
    return Basilir(
      dokun: _yap(context),
      gomul: 1,
      etiket: localizedChallengeDesc(l, id),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: kenar),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 13),
          decoration: cizgi
              ? const BoxDecoration(
                  border: Border(top: BorderSide(color: Color(0x12FFECD6))),
                )
              : null,
          child: Row(
            children: [
              SizedBox(
                width: 69,
                child: bitti
                    ? const Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: Tik(acik: true, boy: 28),
                      )
                    : Padding(
                        padding: const EdgeInsetsDirectional.only(end: 10),
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          alignment: AlignmentDirectional.centerStart,
                          child: Row(
                            // "0 / 5" her dilde soldan sağa okunur.
                            textDirection: TextDirection.ltr,
                            crossAxisAlignment: CrossAxisAlignment.baseline,
                            textBaseline: TextBaseline.alphabetic,
                            children: [
                              Text('$n', style: dar(32)),
                              Text(
                                context.sayi(' / $hedef'),
                                style: yazi(14, k: 580, renk: Renk.ikinci),
                              ),
                            ],
                          ),
                        ),
                      ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.sayi(localizedChallengeDesc(l, id)),
                      style: yazi(
                        16,
                        k: 580,
                        sat: 1.22,
                        renk: bitti ? Renk.sonuk : Renk.kemik,
                        cizgi: bitti ? TextDecoration.lineThrough : null,
                      ),
                    ),
                    const SizedBox(height: 9),
                    TweenAnimationBuilder<double>(
                      tween: Tween(end: n / hedef),
                      duration: Hareket.uzun,
                      curve: Hareket.agir,
                      builder: (_, v, _) => Ayna(
                        child: CustomPaint(
                          size: const Size(double.infinity, 7),
                          painter: _BolmeBoya(v, hedef, bitti),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    context.sayi('+${_al(g, 'xpReward', 20)}\u00A0XP'),
                    style: yazi(
                      15,
                      k: 680,
                      renk: bitti ? Renk.sonuk : Renk.lila,
                      sat: 1.2,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    haftalik
                        ? context.m('bu hafta', 'this week')
                        : context.m('bugün', 'today'),
                    style: yazi(13, k: 520, renk: Renk.sonuk, sat: 1.2),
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

class _BolmeBoya extends CustomPainter {
  final double v;
  final int n;
  final bool bitti;
  const _BolmeBoya(this.v, this.n, this.bitti);
  @override
  void paint(Canvas c, Size s) {
    final ara = n > 10 ? 2.0 : 3.0;
    final en = (s.width - ara * (n - 1)) / n;
    for (var i = 0; i < n; i++) {
      final r = Rect.fromLTWH(i * (en + ara), 0, en, s.height);
      c.drawRect(r, Paint()..color = Renk.kemik.withValues(alpha: .14));
      final d = (v * n - i).clamp(0.0, 1.0);
      if (d > 0) {
        c.drawRect(
          Rect.fromLTWH(r.left, 0, en * d, s.height),
          Paint()..color = bitti ? Renk.sonuk : Renk.kemik,
        );
      }
    }
  }

  @override
  bool shouldRepaint(_BolmeBoya e) => e.v != v || e.n != n || e.bitti != bitti;
}

/// Beş görevin tamamı ve seviye.
Future<void> gorevYapragi(BuildContext context) => yaprakAc(
  context,
  ic: EdgeInsets.zero,
  yap: (c) {
    final l = AppLocalizations.of(c)!;
    final p = c.watch<AppProvider>();
    final g = p.activeChallenges;
    BoyaResim.yukle();
    Widget bolum(String ad, String tur) {
      final o = g.where((x) => x['type'] == tur).toList();
      if (o.isEmpty) return const SizedBox.shrink();
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 2),
            child: Text(context.sayi(ad), style: baslik(19)),
          ),
          for (final (i, x) in o.indexed) GorevSatiri(x, cizgi: i > 0),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text('${p.level}', style: dar(64, sat: .9)),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          c.m(
                            'Seviye: ${localizedLevelTitle(l, p.levelTitle)}',
                            'Level: {0}',
                            [localizedLevelTitle(l, p.levelTitle)],
                          ),
                          style: baslik(21),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          p.xpForNextLevel > p.totalXP
                              ? c.m(
                                  '${p.totalXP}\u00A0XP topladın, sonrakine ${p.xpForNextLevel - p.totalXP}',
                                  '{0}\u00A0XP so far, {1} to the next',
                                  [p.totalXP, p.xpForNextLevel - p.totalXP],
                                )
                              : c.sayi('${p.totalXP}\u00A0XP'),
                          style: ince(),
                        ),
                        const SizedBox(height: 4),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              CentikOlcek(oran: p.levelProgress, renk: Renk.kemik, bolme: 50),
            ],
          ),
        ),
        bolum(c.m('Bugün', 'Today'), 'daily'),
        bolum(c.m('Bu hafta', 'This week'), 'weekly'),
      ],
    );
  },
);
