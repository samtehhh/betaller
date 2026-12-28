import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../l10n/app_localizations.dart';
import '../../models/routine.dart';
import '../../providers/app_provider.dart';
import '../../utils/daily_targets.dart';
import '../../utils/localized_data.dart';
import '../eylem.dart';
import '../gun.dart';
import '../kilit.dart';
import '../parcalar.dart';
import '../tema.dart';
import '../yollar.dart';
import 'plan_parca.dart';
import 'ben_yazi.dart';

// Bir günün hareketlerini gösteren yaprak: hafta direği, seviye günleri ve
// program aynı yaprağı açar.

Routine? rutinBul(AppProvider p, String id) =>
    p.allRoutines.where((r) => r.id == id).firstOrNull;

/// Hareketin sayfasını dozuyla açar.
void hareketDetay(BuildContext context, MoveDose d) {
  final r = rutinBul(context.read<AppProvider>(), d.routineId);
  if (r != null) hareketAc(context, r, doz: d);
}

/// Haftanın bir günü: geçmişte yapılan, bugün ve gelecekte yapılacak iş.
class HaftaGunu {
  final DateTime tarih;
  final PlanDay plan;
  final List<MoveDose> hareketler;

  /// Günün bütün işleri (alışkanlıklar dahil) ve yapılanlar.
  final int toplam;
  final List<String> yapilan;

  /// -1 geçmiş, 0 bugün, 1 gelecek.
  final int zaman;
  const HaftaGunu(
    this.tarih,
    this.plan,
    this.hareketler,
    this.toplam,
    this.yapilan,
    this.zaman,
  );

  double get oran => toplam == 0 ? 0 : (yapilan.length / toplam).clamp(0, 1);
  int get dakika => hareketler.fold(0, (t, m) => t + m.minutes);
  bool get dinlenme => plan.kind == PlanDayKind.rest;
  bool get tamam => toplam > 0 && yapilan.length >= toplam;
}

List<HaftaGunu> haftaOku(AppProvider p) {
  final n = DateTime.now();
  final bugun = DateTime(n.year, n.month, n.day);
  final seviye = currentProgramLevel(p.completedProgramDays);
  return [
    for (var i = 0; i < 7; i++)
      () {
        final t = DateTime(n.year, n.month, n.day - n.weekday + 1 + i);
        final z = t.compareTo(bugun).sign;
        if (z == 0) {
          final a = BugunAntrenman.oku(p);
          final l = p.todayRoutines;
          return HaftaGunu(t, a.gun, a.hareketler, l.length, [
            for (final r in l)
              if (r.completed) r.id,
          ], 0);
        }
        final plan = p.weeklyPlan.weekOf(t)[t.weekday - 1];
        if (z < 0) {
          final ids = p.askedOn(t);
          final y = p.routineHistory[gunAnahtari(t)] ?? const <String>[];
          return HaftaGunu(
            t,
            plan,
            plan.movesAt(seviye),
            ids.length,
            ids.where(y.contains).toList(),
            -1,
          );
        }
        // Pro'da sıradaki günler programdan, ücretsizde takvimden gelir.
        if (p.isPremium) {
          final d = p.weeklyPlan.programDay(
            p.todayProgramDay + i - n.weekday + 1,
          );
          return HaftaGunu(t, d.template, d.moves, 0, const [], 1);
        }
        return HaftaGunu(t, plan, plan.movesAt(seviye), 0, const [], 1);
      }(),
  ];
}

/// Hareket satırı: gerçek kare, ad, doz. Dokununca hareketin sayfası.
class HareketSatiri extends StatelessWidget {
  final MoveDose doz;
  final bool? biten;
  final VoidCallback? isaret;
  final bool cizgi;
  const HareketSatiri(
    this.doz, {
    super.key,
    this.biten,
    this.isaret,
    this.cizgi = false,
  });

  @override
  Widget build(BuildContext context) {
    final b = biten ?? false;
    final ad = hareketAdi(context, doz.routineId);
    final acik = acikMi(context, Ozellik.antrenman);
    return Container(
      constraints: const BoxConstraints(minHeight: 70),
      decoration: cizgi
          ? const BoxDecoration(
              border: Border(top: BorderSide(color: Color(0x12FFECD6))),
            )
          : null,
      child: Row(
        children: [
          Expanded(
            child: Basilir(
              dokun: () => hareketDetay(context, doz),
              gomul: 1,
              etiket: ad,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Row(
                  children: [
                    HareketKare(doz.routineId, en: 46, boy: 54),
                    const SizedBox(width: 13),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            context.sayi(ad),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: yazi(
                              16.5,
                              k: 620,
                              sat: 1.2,
                              renk: b ? Renk.ikinci : Renk.kemik,
                            ),
                          ),
                          if (acik) ...[
                            const SizedBox(height: 3),
                            Text(
                              context.sayi(dozYaz(context, doz)),
                              style: ince(14.5),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          if (isaret != null)
            Basilir(
              dokun: isaret,
              titre: false,
              secili: b,
              etiket: b
                  ? context.m('$ad, işareti kaldır', '{0}, untick', [ad])
                  : context.m('$ad, yaptım', '{0}, done', [ad]),
              child: SizedBox(
                width: 52,
                height: 56,
                child: Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: Tik(acik: b),
                ),
              ),
            )
          else if (b)
            const Tik(acik: true, boy: 24)
          else
            Simge(acik ? Cizim.ileri : Cizim.kilit, boy: 18, renk: Renk.sonuk),
        ],
      ),
    );
  }
}

/// Haftanın bir günü.
Future<void> haftaGunuYapragi(BuildContext context, HaftaGunu g) {
  final l = AppLocalizations.of(context)!;
  final p = context.read<AppProvider>();
  final tur = planKindLabel(l, g.plan.kind);
  if (g.zaman < 0) {
    final hareket = [
      for (final m in g.hareketler)
        if (g.yapilan.contains(m.routineId)) m,
    ];
    final idler = {for (final m in g.hareketler) m.routineId};
    final aliskanlik = g.yapilan.where((x) => !idler.contains(x)).toList();
    return yaprakAc(
      context,
      baslikYazi: gunAyHafta(context, g.tarih).ilkBuyuk(context),
      altYazi: g.yapilan.isEmpty
          ? context.m(
              'O gün hiç işaret koymadın',
              'You ticked nothing that day',
            )
          : context.m(
              '${g.toplam} işten ${g.yapilan.length} tanesini yaptın',
              'You did {0} of {1}',
              [g.yapilan.length, g.toplam],
            ),
      yap: (c) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final (i, m) in hareket.indexed)
            HareketSatiri(m, biten: true, cizgi: i > 0),
          if (aliskanlik.isNotEmpty) ...[
            const SizedBox(height: 14),
            Text(c.m('Alışkanlıklar', 'Habits'), style: baslik(19)),
            const SizedBox(height: 4),
            Text(
              context.sayi(
                aliskanlik
                    .map((x) => localizedRoutine(l, x)['title'] ?? x)
                    .join(virgul(context)),
              ),
              style: ince(16),
            ),
          ],
          if (g.yapilan.isEmpty)
            Text(
              c.m(
                'O günün planı: $tur, ${hareketDakika(c, g.hareketler)}',
                'That day was: {0}, {1}',
                [tur, hareketDakika(c, g.hareketler)],
              ),
              style: ince(16),
            ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
  return gunYapragi(
    context,
    baslik_: g.zaman == 0
        ? context.m('Bugün', 'Today')
        : gunAyHafta(context, g.tarih).ilkBuyuk(context),
    alt: '$tur, ${hareketDakika(context, g.hareketler)}',
    hareketler: g.hareketler,
    biten: g.yapilan.toSet(),
    dugme: g.zaman == 0 && !BugunAntrenman.oku(p).bitti
        ? BugunAntrenman.oku(p).basladi
              ? context.m('Devam et', 'Continue')
              : context.m('Başla', 'Start')
        : null,
    kilitli: !acikMi(context, Ozellik.antrenman, dinle: false),
    basla: () => antrenmanBaslat(context),
  );
}

/// Bir günün hareketleri; istenirse altta tek düğme.
Future<void> gunYapragi(
  BuildContext context, {
  required String baslik_,
  required String alt,
  required List<MoveDose> hareketler,
  Set<String> biten = const {},
  String? dugme,
  bool kilitli = false,
  VoidCallback? basla,
}) => yaprakAc(
  context,
  baslikYazi: baslik_,
  altYazi: alt,
  yap: (c) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      for (final (i, m) in hareketler.indexed)
        HareketSatiri(m, biten: biten.contains(m.routineId), cizgi: i > 0),
      if (dugme != null) ...[
        const SizedBox(height: 16),
        AnaDugme(
          dugme,
          simge: kilitli
              ? const Simge(Cizim.kilit, boy: 17, renk: Colors.white)
              : null,
          dokun: () {
            Navigator.pop(c);
            basla?.call();
          },
        ),
      ],
      const SizedBox(height: 4),
    ],
  ),
);
