import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../l10n/app_localizations.dart';
import '../../providers/app_provider.dart';
import '../../utils/daily_targets.dart';
import '../../utils/localized_data.dart';
import '../../utils/saat.dart';
import '../eylem.dart';
import '../gun.dart';
import '../kilit.dart';
import '../parcalar.dart';
import '../tema.dart';
import '../yollar.dart';
import 'plan_bugun_alt.dart';
import 'plan_gun.dart';
import 'plan_hafta.dart';
import 'plan_parca.dart';
import 'tur.dart';
import 'yapraklar.dart';

/// Plan > Bugün bölümünün parçaları, yukarıdan aşağı.
List<Widget> planBugun(BuildContext context) => [
  KeyedSubtree(key: TurYeri.planBugun, child: const HaftaDiregi()),
  const _Antrenman(),
  const _Yarin(),
  const _Aliskanliklar(),
  const PlanKademe(),
  const PlanHedefler(),
  const PlanKendiRutinlerin(),
  const PlanKitaplik(),
];

// ── Antrenman ──────────────────────────────────────────────────────────

/// Bugünün antrenmanı: sıradaki hareket geniş, ötekiler dar kare. Kareye
/// dokununca açılır, açık olana dokununca hareketin sayfası gelir.
class _Antrenman extends StatefulWidget {
  const _Antrenman();
  @override
  State<_Antrenman> createState() => _AntrenmanState();
}

class _AntrenmanState extends State<_Antrenman> {
  String? _secili;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final p = context.watch<AppProvider>();
    final a = BugunAntrenman.oku(p);
    if (a.hareketler.isEmpty) return const SizedBox.shrink();
    final ids = [for (final m in a.hareketler) m.routineId];
    final siradaki = ids.where((x) => !a.biten.contains(x)).firstOrNull;
    final secili = ids.contains(_secili) ? _secili! : siradaki ?? ids.first;
    final kapanir = p.isPremium && p.canCompleteProgramDay(p.currentProgramDay);
    final kapandi = p.isPremium && p.programDayDoneToday;
    final acik = acikMi(context, Ozellik.antrenman);

    final alt = kapandi && p.currentProgramDay >= kProgramDays
        ? context.m(
            '$kProgramDays günün hepsini bitirdin',
            'You finished all {0} days',
            [kProgramDays],
          )
        : kapandi
        ? context.m(
            '${p.todayProgramDay + 1}. gün kapandı. ${p.todayProgramDay + 2}. gün yarın açılıyor.',
            'Day {0} is closed. Day {1} opens tomorrow.',
            [p.todayProgramDay + 1, p.todayProgramDay + 2],
          )
        : a.bitti
        ? context.m('${a.kac} hareketin hepsi bitti', 'All {0} moves done', [
            a.kac,
          ])
        : a.basladi
        ? context.m('${a.kac - a.biten.length} hareket kaldı', '{0} to go', [
            a.kac - a.biten.length,
          ])
        : hareketDakika(context, a.hareketler);

    return Kart(
      ic: EdgeInsets.zero,
      kirp: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _Kareler(
            doz: a.hareketler,
            biten: a.biten,
            secili: secili,
            sec: (id) => id == secili
                ? hareketDetay(
                    context,
                    a.hareketler.firstWhere((m) => m.routineId == id),
                  )
                : setState(() => _secili = id),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 18, 18, 6),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            context.sayi(planKindLabel(l, a.gun.kind)),
                            style: dar(30, g: 72, sat: 1.05),
                          ),
                          const SizedBox(height: 5),
                          Text(context.sayi(alt), style: ince(15.5)),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    if (!a.bitti)
                      AnaDugme(
                        a.basladi
                            ? context.m('Devam et', 'Continue')
                            : context.m('Başla', 'Start'),
                        yuk: 52,
                        punto: 17,
                        genis: false,
                        simge: acik
                            ? null
                            : const Simge(
                                Cizim.kilit,
                                boy: 17,
                                renk: Colors.white,
                              ),
                        dokun: () => antrenmanBaslat(context),
                      )
                    else if (kapanir)
                      AnaDugme(
                        context.m('Günü kapat', 'Close the day'),
                        yuk: 52,
                        punto: 16,
                        genis: false,
                        dokun: () => gunuTamamla(context),
                      )
                    else
                      IkinciDugme(
                        context.m('Tekrar yap', 'Do it again'),
                        simge: acikMi(context, Ozellik.antrenman)
                            ? null
                            : const Simge(
                                Cizim.kilit,
                                boy: 17,
                                renk: Colors.white,
                              ),
                        yuk: 48,
                        punto: 15,
                        kose: Olcu.dugmeKose,
                        dokun: () => antrenmanBaslat(context),
                      ),
                  ],
                ),
                if (a.dinlenme) ...[
                  const SizedBox(height: 12),
                  Text(
                    context.m(
                      'Bugün dinlenme günü. İki hafif esneme yeter, kasların bu arada toparlanıyor.',
                      'Rest day. Two light stretches are enough while your muscles recover.',
                    ),
                    style: ince(15.5),
                  ),
                ],
                const SizedBox(height: 14),
                for (final (i, m) in a.hareketler.indexed)
                  _Is(
                    doz: m,
                    biten: a.biten.contains(m.routineId),
                    sirada: m.routineId == siradaki && a.basladi,
                    cizgi: i > 0,
                  ),
                if (!p.isPremium)
                  Container(
                    margin: const EdgeInsets.only(top: 4),
                    decoration: const BoxDecoration(
                      border: Border(top: BorderSide(color: Color(0x12FFECD6))),
                    ),
                    child: acik
                        ? Padding(
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            child: Text(
                              context.sayi(ucretsizGunYazi(context) ?? ''),
                              style: ince(15),
                            ),
                          )
                        : ProSatiri(
                            context.m(
                              'Nasıl yapıldığı ve set sayacı Pro\'da',
                              'How to do each move and the set timer are part of Pro',
                            ),
                            dokun: () => kapidanGec(context, Ozellik.antrenman),
                          ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Hareketlerin gerçek kareleri yan yana: açık olan geniş durur.
class _Kareler extends StatelessWidget {
  final List<MoveDose> doz;
  final Set<String> biten;
  final String secili;
  final ValueChanged<String> sec;
  const _Kareler({
    required this.doz,
    required this.biten,
    required this.secili,
    required this.sec,
  });

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, k) {
      const yuk = 214.0, ara = 2.0;
      final n = doz.length;
      const darEn = 44.0;
      var genis = k.maxWidth - (n - 1) * (darEn + ara);
      if (genis < 122) genis = 122;
      final tam = genis + (n - 1) * (darEn + ara);
      return SizedBox(
        height: yuk,
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          physics: tam > k.maxWidth + 1
              ? null
              : const NeverScrollableScrollPhysics(),
          child: Row(
            children: [
              for (final (i, m) in doz.indexed)
                Padding(
                  padding: EdgeInsetsDirectional.only(start: i == 0 ? 0 : ara),
                  child: _kare(
                    context,
                    m,
                    m.routineId == secili ? genis : darEn,
                    genis,
                    yuk,
                  ),
                ),
            ],
          ),
        ),
      );
    },
  );

  Widget _kare(
    BuildContext context,
    MoveDose m,
    double en,
    double genis,
    double yuk,
  ) {
    final acik = m.routineId == secili;
    final bitti = biten.contains(m.routineId);
    final ad = hareketAdi(context, m.routineId);
    return Semantics(
      button: true,
      selected: acik,
      label: ad,
      excludeSemantics: true,
      child: GestureDetector(
        onTap: () => sec(m.routineId),
        child: AnimatedContainer(
          duration: Hareket.orta,
          curve: Hareket.agir,
          width: en,
          height: yuk,
          clipBehavior: Clip.hardEdge,
          decoration: const BoxDecoration(color: Renk.yuz2),
          child: Stack(
            fit: StackFit.expand,
            children: [
              // Kare hep geniş hâliyle durur, dar olan ortasını gösterir;
              // açılırken resim esnemez.
              OverflowBox(
                minWidth: genis,
                maxWidth: genis,
                child: HareketKare(
                  m.routineId,
                  en: genis,
                  boy: yuk,
                  kose: 0,
                  hiza: const Alignment(0, -.2),
                ),
              ),
              AnimatedContainer(
                duration: Hareket.orta,
                color: bitti && !acik
                    ? const Color(0xA60F131A)
                    : acik
                    ? const Color(0x000F131A)
                    : const Color(0x590F131A),
              ),
              if (acik)
                const DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Color(0x000F131A), Color(0xEB0F131A)],
                      stops: [.28, .9],
                    ),
                  ),
                ),
              if (acik)
                PositionedDirectional(
                  start: 14,
                  bottom: 13,
                  width: genis - 24,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SiganYazi(
                        ad,
                        yazi(17, k: 760, g: 88, sat: 1.12),
                        satir: 3,
                      ),
                      if (acikMi(context, Ozellik.antrenman)) ...[
                        const SizedBox(height: 3),
                        SiganYazi(
                          dozYaz(context, m),
                          yazi(14.5, k: 560, sat: 1.2),
                          satir: 3,
                        ),
                      ],
                    ],
                  ),
                ),
              if (bitti)
                PositionedDirectional(
                  top: 12,
                  start: acik ? 14 : 0,
                  end: acik ? null : 0,
                  child: const Center(
                    widthFactor: 1,
                    child: Tik(acik: true, boy: 22),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Antrenmanın tek satırı: işaret, ad, doz.
class _Is extends StatelessWidget {
  final MoveDose doz;
  final bool biten, sirada, cizgi;
  const _Is({
    required this.doz,
    required this.biten,
    required this.sirada,
    required this.cizgi,
  });

  @override
  Widget build(BuildContext context) {
    final ad = hareketAdi(context, doz.routineId);
    final acik = acikMi(context, Ozellik.antrenman);
    return Container(
      decoration: cizgi
          ? const BoxDecoration(
              border: Border(top: BorderSide(color: Color(0x12FFECD6))),
            )
          : null,
      child: Row(
        children: [
          Basilir(
            dokun: () => isaretle(context, doz.routineId),
            titre: false,
            secili: biten,
            etiket: biten
                ? context.m('$ad, işareti kaldır', '{0}, untick', [ad])
                : context.m('$ad, yaptım', '{0}, done', [ad]),
            child: SizedBox(
              width: 44,
              height: 54,
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                child: Tik(acik: biten),
              ),
            ),
          ),
          Expanded(
            child: Basilir(
              dokun: () => hareketDetay(context, doz),
              gomul: 1,
              etiket: ad,
              child: Container(
                constraints: const BoxConstraints(minHeight: 54),
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            context.sayi(ad),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: yazi(
                              16.5,
                              k: sirada ? 750 : 620,
                              sat: 1.2,
                              renk: biten ? Renk.ikinci : Renk.kemik,
                            ),
                          ),
                          if (acik) ...[
                            const SizedBox(height: 2),
                            Text(
                              context.sayi(dozYaz(context, doz)),
                              style: ince(14.5),
                            ),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(width: 6),
                    Simge(
                      acik ? Cizim.ileri : Cizim.kilit,
                      boy: 17,
                      renk: Renk.sonuk,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Yarının işi ve antrenman hatırlatıcısı.
class _Yarin extends StatelessWidget {
  const _Yarin();

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final p = context.watch<AppProvider>();
    final n = DateTime.now();
    final yarin = DateTime(n.year, n.month, n.day + 1);
    final seviye = currentProgramLevel(p.completedProgramDays);
    final PlanDayKind tur;
    final List<MoveDose> h;
    if (p.isPremium) {
      final d = p.weeklyPlan.programDay(p.todayProgramDay + 1);
      (tur, h) = (d.kind, d.moves);
    } else {
      final d = p.weeklyPlan.weekOf(yarin)[yarin.weekday - 1];
      (tur, h) = (d.kind, d.movesAt(seviye));
    }
    final r = hatirlatici(p, 'exercise');
    return Padding(
      padding: const EdgeInsets.fromLTRB(Olcu.kenar, 18, Olcu.kenar, 0),
      child: ValueListenableBuilder<bool>(
        valueListenable: bildirimAcik,
        builder: (context, _, _) {
          final kurulu = hatirlaticiKurulu(p, 'exercise');
          final saat = r == null ? '' : saatGoster(r.hour * 60 + r.minute);
          return Row(
            children: [
              Expanded(
                child: Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: context.m('Yarın ', 'Tomorrow '),
                        style: yazi(16, k: 700, sat: 1.35),
                      ),
                      TextSpan(
                        text: context.sayi(
                          '${planKindLabel(l, tur)}, ${dakikaYaz(context, h.fold(0, (t, m) => t + m.minutes))}',
                        ),
                      ),
                      if (kurulu)
                        TextSpan(
                          text: context.m(
                            '. Saat $saat haber vereceğim.',
                            '. Reminder at {0}.',
                            [saat],
                          ),
                        ),
                    ],
                  ),
                  style: ince(16),
                ),
              ),
              const SizedBox(width: 12),
              IkinciDugme(
                kurulu
                    ? context.m('Kuruldu', 'Set')
                    : context.m('Hatırlat', 'Remind'),
                simge: kurulu ? null : const Simge(Cizim.zil, boy: 18),
                kurulu: kurulu,
                dokun: () => unawaited(
                  hatirlaticiDegistir(context, 'exercise', ac: !kurulu),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

// ── Alışkanlıklar ──────────────────────────────────────────────────────

class _Aliskanliklar extends StatelessWidget {
  const _Aliskanliklar();

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final p = context.watch<AppProvider>();
    final u = p.units;
    final t = hedefOku(p);
    final liste = bugunAliskanliklar(
      p,
    ).where((r) => !r.id.startsWith('custom_')).toList();
    if (liste.isEmpty) return const SizedBox.shrink();
    final biten = liste.where((r) => r.completed).length;
    final menu = bugunMenu(context, p);

    (String, String, VoidCallback) satir(String id) => switch (id) {
      'water' => (
        context.m(
          '${u.waterTargetValue(p.waterGoal)} ${u.waterUnit} iç',
          'Drink {0} {1}',
          [u.waterTargetValue(p.waterGoal), u.waterUnit],
        ),
        context.m('Şu ana kadar ${u.formatWater(p.todayWater)}', '{0} so far', [
          u.formatWater(p.todayWater),
        ]),
        () => suYapragi(context),
      ),
      'protein' => (
        context.m(
          '${t.proteinG}\u00A0g protein ye',
          'Eat {0}\u00A0g of protein',
          [t.proteinG],
        ),
        context.m(
          'Öğünlerinden ${yenenProtein(p, menu).round()}\u00A0g geldi',
          '{0}\u00A0g from your meals',
          [yenenProtein(p, menu).round()],
        ),
        () => ogunYapragi(context),
      ),
      'quality_sleep' => (
        context.m('${sureYaz(context, t.sleepH)} uyu', 'Sleep {0}', [
          sureYaz(context, t.sleepH),
        ]),
        p.todaySleep > 0
            ? context.m(
                'Dün gece ${sureYaz(context, p.todaySleep)} uyudun',
                'You slept {0} last night',
                [sureYaz(context, p.todaySleep)],
              )
            : context.m('Dün geceyi yazmadın', 'Last night is not logged'),
        () => uykuYapragi(context),
      ),
      _ => (
        localizedRoutine(l, id)['title'] ?? id,
        localizedRoutine(l, id)['description'] ?? '',
        () {
          final r = rutinBul(p, id);
          if (r != null) hareketAc(context, r);
        },
      ),
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        BolumBasi(
          context.m('Alışkanlıklar', 'Habits'),
          alt: biten == liste.length
              ? context.m('Bugünkülerin hepsi tamam', 'All done for today')
              : context.m(
                  '${liste.length} işten $biten tanesi tamam',
                  '{0} of {1} done',
                  [biten, liste.length],
                ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(Olcu.kenar, 8, Olcu.kenar, 0),
          child: Column(
            children: [
              for (final (i, r) in liste.indexed)
                () {
                  final (ad, alt, ac) = satir(r.id);
                  return IsaretSatiri(
                    ad: ad,
                    alt: alt,
                    acik: r.completed,
                    isaret: () => isaretle(context, r.id),
                    dokun: ac,
                    cizgi: i > 0,
                  );
                }(),
            ],
          ),
        ),
      ],
    );
  }
}

/// Solunda tiki, sağında gideceği yeri olan satır.
class IsaretSatiri extends StatelessWidget {
  final String ad, alt;
  final bool acik, cizgi;
  final VoidCallback isaret;
  final VoidCallback? dokun;
  final Widget? son;

  /// Adın solundaki simge.
  final Widget? bas;
  final int altSatir;
  const IsaretSatiri({
    super.key,
    required this.ad,
    required this.alt,
    required this.acik,
    required this.isaret,
    this.dokun,
    this.son,
    this.bas,
    this.cizgi = false,
    this.altSatir = 4,
  });

  @override
  Widget build(BuildContext context) => Container(
    decoration: cizgi
        ? const BoxDecoration(
            border: Border(top: BorderSide(color: Color(0x12FFECD6))),
          )
        : null,
    child: Row(
      children: [
        Basilir(
          dokun: isaret,
          titre: false,
          secili: acik,
          etiket: acik
              ? context.m('$ad, işareti kaldır', '{0}, untick', [ad])
              : context.m('$ad, tamam', '{0}, done', [ad]),
          child: SizedBox(
            width: 44,
            height: 58,
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              child: Tik(acik: acik),
            ),
          ),
        ),
        Expanded(
          child: Basilir(
            dokun: dokun ?? isaret,
            titre: dokun != null,
            gomul: 1,
            etiket: ad,
            child: Container(
              constraints: const BoxConstraints(minHeight: 62),
              padding: const EdgeInsets.symmetric(vertical: 9),
              child: Row(
                children: [
                  if (bas != null) ...[bas!, const SizedBox(width: 12)],
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          context.sayi(ad),
                          style: yazi(
                            16.5,
                            k: 620,
                            sat: 1.2,
                            renk: acik ? Renk.ikinci : Renk.kemik,
                          ),
                        ),
                        if (alt.isNotEmpty) ...[
                          const SizedBox(height: 3),
                          Text(
                            context.sayi(alt),
                            maxLines: altSatir,
                            overflow: TextOverflow.ellipsis,
                            style: ince(14.5),
                          ),
                        ],
                      ],
                    ),
                  ),
                  if (son == null && dokun != null) ...[
                    const SizedBox(width: 6),
                    const Simge(Cizim.ileri, boy: 17, renk: Renk.sonuk),
                  ],
                ],
              ),
            ),
          ),
        ),
        ?son,
      ],
    ),
  );
}
