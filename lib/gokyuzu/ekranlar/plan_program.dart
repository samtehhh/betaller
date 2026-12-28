import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../l10n/app_localizations.dart';
import '../../providers/app_provider.dart';
import '../../utils/daily_targets.dart';
import '../../widgets/program_widgets.dart' show ProgressionTable;
import '../eylem.dart';
import '../kilit.dart';
import '../parcalar.dart';
import '../tema.dart';
import 'plan_gun.dart';
import 'plan_parca.dart';
import 'plan_seviye.dart';

/// Plan > Program bölümünün parçaları, yukarıdan aşağı.
List<Widget> planProgram(BuildContext context) => const [
  SeviyeDiregi(),
  _SeviyeGunleri(),
  _BugunkuAdim(),
  _DozYolu(),
];

String programGunAlt(BuildContext context, ProgramDay d) =>
    '${planKindLabel(AppLocalizations.of(context)!, d.kind)}, ${hareketDakika(context, d.moves)}';

Future<void> programGunuYapragi(BuildContext context, ProgramDay d) {
  final p = context.read<AppProvider>();
  final bitti = p.completedProgramDays.contains(d.index);
  return gunYapragi(
    context,
    baslik_: context.m('${d.index + 1}. gün', 'Day {0}', [d.index + 1]),
    alt: programGunAlt(context, d),
    hareketler: d.moves,
    biten: bitti
        ? {for (final m in d.moves) m.routineId}
        : p.programChecksFor(d.index),
  );
}

// ── Seviyenin yedi günü ────────────────────────────────────────────────

/// Yedi günün süresi yan yana: çubuğun boyu dakikadır.
class _SeviyeGunleri extends StatelessWidget {
  const _SeviyeGunleri();

  @override
  Widget build(BuildContext context) {
    final p = context.watch<AppProvider>();
    if (p.currentProgramDay >= kProgramDays) return const SizedBox.shrink();
    final simdi = p.todayProgramDay;
    // Uzun programda bir seviye birkaç hafta sürer; burada içinde olunan
    // hafta durur, seviyenin bütün günleri direğin yaprağında.
    final bas = simdi ~/ kProgramLevelDays * kProgramLevelDays;
    final hafta =
        (bas - programDaysOfLevel(programLevelOf(simdi)).first) ~/
            kProgramLevelDays +
        1;
    final cokHafta =
        programDaysOfLevel(programLevelOf(simdi)).length > kProgramLevelDays;
    final gunler = [
      for (var i = bas; i < bas + 7 && i < kProgramDays; i++)
        p.weeklyPlan.programDay(i),
    ];
    final enCok = gunler.fold(1, (a, g) => g.minutes > a ? g.minutes : a);
    final toplam = gunler.fold(0, (a, g) => a + g.minutes);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        BolumBasi(
          cokHafta
              ? context.m(
                  'Seviyenin $hafta. haftası',
                  'Week {0} of this level',
                  [hafta],
                )
              : context.m('Bu seviyenin günleri', 'The days of this level'),
          alt: context.m(
            '${gunler.length} günde ${dakikaYaz(context, toplam)}, üstte günün dakikası',
            '{0} over {1} days, minutes on top',
            [dakikaYaz(context, toplam), gunler.length],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(Olcu.kenar, 14, Olcu.kenar, 0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              for (final (i, g) in gunler.indexed) ...[
                if (i > 0) const SizedBox(width: 5),
                Expanded(child: _gun(context, p, g, simdi, enCok)),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _gun(
    BuildContext context,
    AppProvider p,
    ProgramDay g,
    int simdi,
    int enCok,
  ) {
    final bitti = p.completedProgramDays.contains(g.index);
    final bugun = g.index == simdi;
    final oran = bitti
        ? 1.0
        : g.moves.isEmpty
        ? 0.0
        : p.programChecksFor(g.index).length / g.moves.length;
    return Basilir(
      gomul: 1,
      dokun: () => programGunuYapragi(context, g),
      etiket: context.m('${g.index + 1}. gün', 'Day {0}', [g.index + 1]),
      child: ColoredBox(
        color: const Color(0x00000000),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Text(
              '${g.minutes}',
              style: yazi(
                14,
                k: bugun ? 750 : 560,
                sat: 1,
                renk: bugun ? Renk.kemik : Renk.ikinci,
              ),
            ),
            const SizedBox(height: 6),
            TweenAnimationBuilder<double>(
              tween: Tween(end: oran.clamp(0, 1)),
              duration: Hareket.uzun,
              curve: Hareket.agir,
              builder: (_, v, _) => CustomPaint(
                size: Size(double.infinity, 24 + 92 * g.minutes / enCok),
                painter: _GunBoya(v, g.dayInLevel, bugun),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              context.sayi('${g.index + 1}'),
              style: dar(
                19,
                k: bugun ? 850 : 700,
                g: 74,
                renk: bugun
                    ? Renk.kemik
                    : bitti
                    ? const Color(0xFFD2CDC4)
                    : Renk.sonuk,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _GunBoya extends CustomPainter {
  final double v;
  final int n;
  final bool bugun;
  _GunBoya(this.v, this.n, this.bugun) : super(repaint: Doku.degisti);

  @override
  void paint(Canvas canvas, Size s) {
    canvas.save();
    canvas.clipRRect(
      RRect.fromRectAndRadius(Offset.zero & s, const Radius.circular(4)),
    );
    dikeyBant(canvas, Offset.zero & s, n, boya: v);
    canvas.restore();
    if (bugun) {
      final y = s.height * (1 - v);
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(
            center: Offset(s.width / 2, y.clamp(2.0, s.height - 2)),
            width: s.width + 5,
            height: 4,
          ),
          const Radius.circular(2),
        ),
        Paint()..color = Renk.mor2,
      );
    }
  }

  @override
  bool shouldRepaint(_GunBoya e) => e.v != v || e.bugun != bugun || e.n != n;
}

// ── Bugünkü adım ───────────────────────────────────────────────────────

class _BugunkuAdim extends StatelessWidget {
  const _BugunkuAdim();

  /// Program işareti. Hareket Bugün'ün listesinde de varsa ikisi birlikte
  /// değişir.
  void _isaret(BuildContext context, ProgramDay g, String id) {
    final p = context.read<AppProvider>();
    final vardi = p.programChecksFor(g.index).contains(id);
    if (!vardi && !kapidanGec(context, Ozellik.program)) return;
    final es = p.todayPlanRoutines.where((r) => r.id == id).firstOrNull;
    if (es != null && es.completed == vardi) p.toggleRoutine(id);
    // Bugün'ün tiki programı kendisi güncellediyse ikinci kez çevrilmez.
    if (p.programChecksFor(g.index).contains(id) == vardi) {
      p.toggleProgramMove(g.index, id);
    }
  }

  @override
  Widget build(BuildContext context) {
    final p = context.watch<AppProvider>();
    if (p.currentProgramDay >= kProgramDays && !p.programDayDoneToday) {
      return Padding(
        padding: const EdgeInsets.fromLTRB(Olcu.kenar, 26, Olcu.kenar, 0),
        child: Text(
          context.m(
            '$kProgramDays günün hepsini bitirdin. Bugün sekmesi son seviyenin dozuyla sürüyor.',
            'You finished all {0} days. The Today tab goes on at the last level.',
            [kProgramDays],
          ),
          style: yazi(17, k: 560, sat: 1.4),
        ),
      );
    }
    final kapandi = p.programDayDoneToday;
    final sonGun = kapandi && p.currentProgramDay >= kProgramDays;
    // Gün kapandıysa kart yarın açılacak güne geçer.
    final g = p.weeklyPlan.programDay(p.currentProgramDay);
    final tikler = p.programChecksFor(g.index);
    final acik = acikMi(context, Ozellik.program);
    final n = g.moves.length;
    final biten = g.moves.where((m) => tikler.contains(m.routineId)).length;
    final tamam = p.canCompleteProgramDay(g.index);

    if (sonGun) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        BolumBasi(
          kapandi
              ? context.m('Yarın ${g.index + 1}. gün', 'Tomorrow, day {0}', [
                  g.index + 1,
                ])
              : context.m('Bugün ${g.index + 1}. gün', 'Today, day {0}', [
                  g.index + 1,
                ]),
          alt: kapandi
              ? context.m(
                  '${g.index}. günü kapattın, sıradaki yarın açılıyor',
                  'Day {0} is closed. The next one opens tomorrow',
                  [g.index],
                )
              : biten > 0
              ? context.m(
                  '$n hareketten $biten tanesi tamam',
                  '{0} of {1} moves done',
                  [biten, n],
                )
              : programGunAlt(context, g),
        ),
        Kart(
          ic: const EdgeInsets.fromLTRB(18, 8, 18, 18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final (i, m) in g.moves.indexed)
                HareketSatiri(
                  m,
                  biten: tikler.contains(m.routineId),
                  isaret: kapandi
                      ? null
                      : () => _isaret(context, g, m.routineId),
                  cizgi: i > 0,
                ),
              if (!kapandi) ...[
                const SizedBox(height: 14),
                if (tamam)
                  AnaDugme(
                    context.m('Günü tamamla', 'Complete the day'),
                    dokun: () => gunuTamamla(context),
                  )
                else ...[
                  AnaDugme(
                    biten > 0
                        ? context.m('Devam et', 'Continue')
                        : context.m('Başla', 'Start'),
                    simge: acik ? null : const Simge(Cizim.kilit, boy: 18),
                    dokun: () => programGunuBaslat(context, g),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    acik
                        ? context.m(
                            'Hareketlerin hepsi işaretlenince günü tamamlarsın.',
                            'Tick every move and you can complete the day.',
                          )
                        : context.m(
                            'Günlük program Pro\'da. Hareketler haftada kaç gün ve nerede çalıştığına göre seçildi.',
                            'The daily program is part of Pro. The moves were picked by how often and where you train.',
                          ),
                    style: ince(15),
                  ),
                ],
              ],
            ],
          ),
        ),
      ],
    );
  }
}

// ── Doz yolu ───────────────────────────────────────────────────────────

/// Her hareketin seviye 1'den 10'a dozu. Çentiğin boyu o seviyenin işidir.
class _DozYolu extends StatelessWidget {
  const _DozYolu();

  @override
  Widget build(BuildContext context) {
    final p = context.watch<AppProvider>();
    final simdi = currentProgramLevel(p.completedProgramDays);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        BolumBasi(
          context.m('Nereden nereye', 'Where it goes'),
          alt: context.m(
            'Seviye 1, senin yerin ve seviye 10. Çubuk uzadıkça iş artar.',
            'Level 1, where you are, and level 10. A taller bar is more work.',
          ),
        ),
        for (final id in ProgressionTable.defaultIds)
          _satir(context, id, simdi),
      ],
    );
  }

  Widget _satir(BuildContext context, String id, int simdi) {
    final d = [
      for (var i = 0; i < kProgramLevelCount; i++) moveDose(id, level: i),
    ].whereType<MoveDose>().toList();
    if (d.length < kProgramLevelCount) return const SizedBox.shrink();
    final acik = acikMi(context, Ozellik.antrenman);
    return Basilir(
      gomul: 1,
      dokun: () => hareketDetay(context, d[simdi]),
      etiket: hareketAdi(context, id),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(Olcu.kenar, 20, Olcu.kenar, 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: Text(
                    context.sayi(hareketAdi(context, id)),
                    style: yazi(17, k: 680, sat: 1.2),
                  ),
                ),
                if (acik)
                  Text(
                    context.sayi(dozYaz(context, d[simdi])),
                    style: yazi(16, k: 700, sat: 1.2),
                  )
                else
                  const Simge(Cizim.kilit, boy: 18, renk: Renk.sonuk),
              ],
            ),
            const SizedBox(height: 10),
            Ayna(
              child: CustomPaint(
                size: const Size(double.infinity, 46),
                painter: _DozBoya([
                  for (final x in d) x.volume.toDouble(),
                ], simdi),
              ),
            ),
            const SizedBox(height: 7),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                for (final i in const [0, kProgramLevelCount - 1])
                  Text(
                    acik
                        ? context.sayi(dozYaz(context, d[i]))
                        : context.m('Seviye ${i + 1}', 'Level {0}', [i + 1]),
                    style: ince(14),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _DozBoya extends CustomPainter {
  final List<double> v;
  final int simdi;
  const _DozBoya(this.v, this.simdi);

  @override
  void paint(Canvas canvas, Size s) {
    final enCok = v.reduce((a, b) => a > b ? a : b);
    const ara = 4.0;
    final w = (s.width - ara * (v.length - 1)) / v.length;
    for (var i = 0; i < v.length; i++) {
      final h = (s.height * v[i] / enCok).clamp(3.0, s.height);
      final r = Rect.fromLTWH(i * (w + ara), s.height - h, w, h);
      canvas.drawRRect(
        RRect.fromRectAndCorners(
          r,
          topLeft: const Radius.circular(3),
          topRight: const Radius.circular(3),
        ),
        Paint()
          ..color = i == simdi
              ? Renk.mor2
              : i < simdi
              ? Renk.kemik
              : Renk.kemik.withValues(alpha: .2),
      );
    }
  }

  @override
  bool shouldRepaint(_DozBoya e) => e.simdi != simdi || e.v != v;
}
