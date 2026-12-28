import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../l10n/app_localizations.dart';
import '../../providers/app_provider.dart';
import '../../utils/daily_plan.dart';
import '../../utils/daily_targets.dart';
import '../../utils/localized_data.dart';
import '../../utils/move_catalog.dart';
import '../../widgets/discipline_widgets.dart';
import '../eylem.dart';
import '../kilit.dart';
import '../parcalar.dart';
import '../tema.dart';
import '../yollar.dart';
import 'plan_gun.dart';
import 'plan_parca.dart';

import 'plan_bugun.dart' show IsaretSatiri;
import 'rutin_kur.dart' show SimgeKutusu;
import '../gun.dart';

// ── Disiplin kademesi ──────────────────────────────────────────────────

/// Yedi kademe, direğin yedi bandı; seri ilerledikçe boyanır.
class PlanKademe extends StatelessWidget {
  const PlanKademe({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final seri = context.watch<AppProvider>().streak;
    final i = disciplineTierIndex(seri);
    final son = i == kDisciplineTiers.length - 1;
    final ad = disciplineTierName(l, kDisciplineTiers[i].key);
    final sonraki = son
        ? null
        : disciplineTierName(l, kDisciplineTiers[i + 1].key);
    final kalan = son ? 0 : kDisciplineTiers[i + 1].days - seri;
    return Basilir(
      dokun: () => seriAc(context),
      gomul: 1,
      etiket: context.m('Disiplin kademen $ad', 'Your discipline tier: {0}', [
        ad,
      ]),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(Olcu.kenar, 30, Olcu.kenar, 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        context.m('Disiplin kademen', 'Your discipline tier'),
                        style: ince(15),
                      ),
                      const SizedBox(height: 3),
                      TekSatir(ad, dar(30, g: 72, sat: 1.05)),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                Flexible(
                  child: Text(
                    sonraki == null
                        ? context.m('$seri gün üst üste', '{0} days in a row', [
                            seri,
                          ])
                        : context.m(
                            '$sonraki için $kalan gün daha',
                            kalan == 1
                                ? '1 more day to {0}'
                                : '{1} more days to {0}',
                            [sonraki, kalan],
                          ),
                    textAlign: TextAlign.end,
                    style: ince(15),
                  ),
                ),
                const SizedBox(width: 4),
                const Simge(Cizim.ileri, boy: 18, renk: Renk.ikinci),
              ],
            ),
            const SizedBox(height: 14),
            TweenAnimationBuilder<double>(
              tween: Tween(end: i + disciplineTierProgress(seri)),
              duration: Hareket.uzun,
              curve: Hareket.agir,
              builder: (_, v, _) => Ayna(
                child: CustomPaint(
                  size: const Size(double.infinity, 40),
                  painter: _KademeBoya(
                    v,
                    i,
                    MediaQuery.textScalerOf(context),
                    Ayna.ters(context),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _KademeBoya extends CustomPainter {
  final double v;
  final int simdi;
  final TextScaler olcek;
  final bool ters;
  _KademeBoya(this.v, this.simdi, this.olcek, this.ters)
    : super(repaint: Doku.degisti);

  @override
  void paint(Canvas canvas, Size s) {
    final n = kDisciplineTiers.length;
    final w = s.width / n;
    final r = RRect.fromRectAndRadius(
      Rect.fromLTWH(0, 0, s.width, 18),
      const Radius.circular(3),
    );
    canvas.save();
    canvas.clipRRect(r);
    for (var i = 0; i < n; i++) {
      final b = Rect.fromLTWH(i * w, 0, w + .5, 18);
      yatayBant(canvas, b, i, boya: (v - i).clamp(0.0, 1.0));
      if (i > 0) {
        canvas.drawRect(
          Rect.fromLTWH(i * w - .75, 0, 1.5, 18),
          Paint()..color = const Color(0x8C0F131A),
        );
      }
    }
    canvas.restore();
    // Her bandın altında başladığı gün yazar.
    for (var i = 0; i < n; i++) {
      final t = TextPainter(
        text: TextSpan(
          text: '${kDisciplineTiers[i].days}',
          style: yazi(
            13,
            k: i == simdi ? 750 : 560,
            sat: 1,
            renk: i <= simdi ? Renk.kemik : Renk.sonuk,
          ),
        ),
        textDirection: TextDirection.ltr,
        textScaler: olcek,
      )..layout();
      aynadaYaz(canvas, t, Offset(i * w + (i == 0 ? 0 : 1), 24), ters);
    }
  }

  @override
  bool shouldRepaint(_KademeBoya e) => e.v != v || e.simdi != simdi;
}

// ── Hedefler ───────────────────────────────────────────────────────────

class PlanHedefler extends StatelessWidget {
  const PlanHedefler({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final p = context.watch<AppProvider>();
    Widget satir(String ad, int v, int h, VoidCallback ac, bool cizgi) {
      final tamam = v >= h;
      return Satir(
        ad: ad,
        cizgi: cizgi,
        enAz: 56,
        dokun: ac,
        son: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            BirimDirek(dolu: v, hedef: h, en: 96),
            SizedBox(
              width: 44,
              child: tamam
                  ? const Align(
                      alignment: AlignmentDirectional.centerEnd,
                      child: Simge(Cizim.tik, boy: 20, kalin: 2.6),
                    )
                  : Text(
                      context.sayi('$v / $h'),
                      textAlign: TextAlign.end,
                      style: yazi(15, k: 650, sat: 1),
                    ),
            ),
          ],
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        BolumBasi(context.m('Hedefler', 'Goals')),
        Kart(
          ic: const EdgeInsets.fromLTRB(18, 16, 18, 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                context.m('Bu hafta', 'This week'),
                style: yazi(15, k: 560, renk: Renk.ikinci, sat: 1.2),
              ),
              satir(
                l.goalPerfectDays,
                p.perfectDaysInWeek(),
                kWeeklyPerfectDays,
                () => seriAc(context),
                false,
              ),
              // Kapalı antrenman hedef olarak istenmez.
              if (!p.movesLocked || p.workoutsInWeek() >= kWeeklyWorkouts)
                satir(
                  l.goalWorkouts,
                  p.workoutsInWeek(),
                  kWeeklyWorkouts,
                  () => antrenmanBaslat(context),
                  true,
                ),
              satir(
                l.goalMeasurement,
                p.measurementsInWeek(),
                kWeeklyMeasurements,
                () => olcAc(context),
                true,
              ),
              const SizedBox(height: 14),
              Text(
                context.m('Bu ay', 'This month'),
                style: yazi(15, k: 560, renk: Renk.ikinci, sat: 1.2),
              ),
              satir(
                l.goalMeasurement,
                p.measurementsInMonth(),
                kMonthlyMeasurements,
                () => olcumlerAc(context),
                false,
              ),
              satir(
                l.goalPhoto,
                p.photosInMonth(),
                kMonthlyPhotos,
                () => fotografAc(context),
                true,
              ),
              satir(
                l.goalPostureCheck,
                p.postureChecksInMonth(),
                kMonthlyPostureChecks,
                () => durusAc(context),
                true,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ── Kendi rutinlerin ───────────────────────────────────────────────────

class PlanKendiRutinlerin extends StatelessWidget {
  const PlanKendiRutinlerin({super.key});

  void _ekle(BuildContext context) {
    if (kapidanGec(context, Ozellik.kendiRutinin)) rutinKurAc(context);
  }

  Future<void> _menu(BuildContext context, String id, String ad) async {
    final p = context.read<AppProvider>();
    final r = rutinBul(p, id);
    final s = await yaprakAc<String>(
      context,
      baslikYazi: ad,
      yap: (c) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (r != null)
            Satir(
              bas: const Simge(Cizim.ileri, renk: Renk.ikinci),
              ad: c.m('Sayfasını aç', 'Open its page'),
              dokun: () => Navigator.pop(c, 'ac'),
            ),
          Satir(
            cizgi: r != null,
            bas: const Simge(Cizim.cop, renk: Renk.kizil),
            ad: c.m('Sil', 'Delete'),
            adRenk: Renk.kizil,
            dokun: () => Navigator.pop(c, 'sil'),
          ),
        ],
      ),
    );
    if (!context.mounted || s == null) return;
    if (s == 'ac') {
      unawaited(hareketAc(context, r!));
      return;
    }
    final evet = await onayAl(
      context,
      soru: context.m('$ad silinsin mi?', 'Delete {0}?', [ad]),
      aciklama: context.m(
        'Geçmiş günlerdeki işaretleri kalır.',
        'Ticks on past days stay.',
      ),
      evet: context.m('Sil', 'Delete'),
      sil: true,
    );
    if (!evet || !context.mounted) return;
    p.deleteCustomRoutine(id);
    haberVer(context, context.m('$ad silindi', '{0} deleted', [ad]));
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final p = context.watch<AppProvider>();
    final idler = [for (final m in p.customRoutines) m['id'] as String? ?? ''];
    final liste = [for (final id in idler) ?rutinBul(p, id)];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        BolumBasi(
          context.m('Kendi rutinlerin', 'Your own routines'),
          alt: liste.isEmpty
              ? context.m(
                  'Okul takımı, yüzme, sabah koşusu. Yaptığın ne varsa ekle, buradan işaretle.',
                  'School team, swimming, a morning run. Add what you already do and tick it here.',
                )
              : null,
          eylem: liste.isEmpty ? null : context.m('Ekle', 'Add'),
          dokun: () => _ekle(context),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(Olcu.kenar, 8, Olcu.kenar, 0),
          child: liste.isEmpty
              ? Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: IkinciDugme(
                      context.m('Rutin ekle', 'Add a routine'),
                      simge: const Simge(Cizim.arti, boy: 18),
                      yuk: 48,
                      punto: 15.5,
                      dokun: () => _ekle(context),
                    ),
                  ),
                )
              : Column(
                  children: [
                    for (final (i, r) in liste.indexed)
                      IsaretSatiri(
                        ad: r.title,
                        alt: [
                          if (r.duration.isNotEmpty)
                            localizedDuration(l, r.duration),
                          if (r.description.isNotEmpty) r.description,
                        ].join(virgul(context)),
                        acik: r.completed,
                        cizgi: i > 0,
                        bas: SimgeKutusu(r.icon, boy: 42),
                        isaret: () => isaretle(context, r.id),
                        son: UcNokta(
                          dokun: () => _menu(context, r.id, r.title),
                        ),
                      ),
                  ],
                ),
        ),
      ],
    );
  }
}

// ── Kitaplık ───────────────────────────────────────────────────────────

/// Bugünün dışında kalan hareketlerden bir şerit; hepsi kitaplıkta.
class PlanKitaplik extends StatelessWidget {
  const PlanKitaplik({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.watch<AppProvider>();
    final bugun = {for (final m in p.todayMoves) m.routineId};
    final seviye = currentProgramLevel(p.completedProgramDays);
    final gun = DateTime.now().day;
    // Her aileden sırayla, bugün planda olmayan ve videosu olan hareketler.
    final gruplar = [
      for (final g in kMoveGroups.values)
        g.where((x) => !bugun.contains(x) && HareketKare.gorseli(x)).toList(),
    ];
    final liste = <String>[];
    for (var tur = 0; tur < 2; tur++) {
      for (final g in gruplar) {
        if (g.length <= tur) continue;
        final x = g[(gun + tur) % g.length];
        if (!liste.contains(x)) liste.add(x);
      }
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        BolumBasi(
          context.m('Kitaplık', 'Library'),
          alt: !acikMi(context, Ozellik.antrenman)
              ? context.m('${kLibraryMoves.length} hareket', '{0} moves', [
                  kLibraryMoves.length,
                ])
              : context.m(
                  '${kLibraryMoves.length} hareket, nasıl yapıldığıyla',
                  '{0} moves and how to do them',
                  [kLibraryMoves.length],
                ),
          eylem: context.m('Hepsi', 'All'),
          dokun: () => kitaplikAc(context),
        ),
        const SizedBox(height: 14),
        SizedBox(
          height: 176 + MediaQuery.textScalerOf(context).scale(37),
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: Olcu.kenar),
            itemCount: liste.length,
            separatorBuilder: (_, _) => const SizedBox(width: 10),
            itemBuilder: (context, i) {
              final id = liste[i];
              final ad = hareketAdi(context, id);
              final en = i.isEven ? 126.0 : 150.0;
              return Basilir(
                etiket: ad,
                dokun: () {
                  final r = rutinBul(p, id);
                  if (r != null) {
                    hareketAc(context, r, doz: moveDose(id, level: seviye));
                  }
                },
                child: SizedBox(
                  width: en,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Stack(
                        children: [
                          HareketKare(
                            id,
                            en: en,
                            boy: 164,
                            kose: 14,
                            hiza: const Alignment(0, -.2),
                          ),
                          if (!acikMi(context, Ozellik.antrenman))
                            const PositionedDirectional(
                              end: 8,
                              top: 8,
                              child: KilitRozeti(),
                            ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        context.sayi(ad),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: yazi(14.5, k: 620, sat: 1.2),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
