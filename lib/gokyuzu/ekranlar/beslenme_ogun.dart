import 'package:flutter/material.dart';
import 'package:intl/intl.dart' hide TextDirection;
import 'package:provider/provider.dart';

import '../../l10n/app_localizations.dart';
import '../../providers/app_provider.dart';
import '../../utils/daily_targets.dart' show WeeklyPlan;
import '../../utils/num_format.dart';
import '../../utils/meal_plan.dart';
import '../../utils/saat.dart';
import '../../widgets/plan_widgets.dart';
import '../eylem.dart';
import '../kilit.dart';
import '../parcalar.dart';
import '../tema.dart';
import '../yollar.dart';
import 'beslenme_parca.dart';
import 'ben_yazi.dart';

/// [gun] için kişinin menüsü; bugünün menüsüyle aynı hesap.
DayMenu menuGunu(BuildContext context, AppProvider p, DateTime gun) =>
    buildDayMenu(
      hedefOku(p),
      profilOku(p).mealTimes,
      variant: gun.weekday - 1 + (WeeklyPlan.isWeekB(gun) ? 7 : 0),
      turkish: context.turkce,
    );

/// İki haftalık menü: gün şeridi, günün protein cetveli, öğünler.
class BeslenmeOgun extends StatefulWidget {
  const BeslenmeOgun({super.key});
  @override
  State<BeslenmeOgun> createState() => _BeslenmeOgunState();
}

class _BeslenmeOgunState extends State<BeslenmeOgun> {
  static const _en = 50.0, _ara = 8.0;
  final _bugun = DateUtils.dateOnly(DateTime.now());
  late int _i = _bugun.weekday - 1;
  late final _serit = ScrollController(
    initialScrollOffset: (_i - 2).clamp(0, 14) * (_en + _ara),
  );

  DateTime _gunu(int i) =>
      DateTime(_bugun.year, _bugun.month, _bugun.day - _bugun.weekday + 1 + i);

  @override
  void dispose() {
    _serit.dispose();
    super.dispose();
  }

  void _sec(int i) {
    if (i == _i) return;
    if (i != _bugun.weekday - 1 && !kapidanGec(context, Ozellik.beslenme)) {
      return;
    }
    setState(() => _i = i);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final p = context.watch<AppProvider>();
    final acik = acikMi(context, Ozellik.beslenme);
    final bugunAcik = acikMi(context, Ozellik.bugunOgun);
    final bugunSira = _bugun.weekday - 1;
    final i = acik ? _i : bugunSira;
    final gun = _gunu(i);
    final bugunMu = i == bugunSira;
    final ogunAcik = acik || (bugunMu && bugunAcik);
    final m = menuGunu(context, p, gun);
    final hedef = hedefOku(p).proteinG;
    final yenen = {
      for (var k = 0; k < m.meals.length; k++)
        if (ogunYendi(p, k)) k,
    };
    final yenenG = yenenProtein(p, m).round();
    final d = Localizations.localeOf(context).toString();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 4),
        SizedBox(
          height: 70 * MediaQuery.textScalerOf(context).scale(1).clamp(1, 1.3),
          child: ListView.separated(
            controller: _serit,
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: Olcu.kenar),
            itemCount: 14,
            separatorBuilder: (_, _) => const SizedBox(width: _ara),
            itemBuilder: (_, k) {
              final g = _gunu(k);
              return _Gun(
                en: _en,
                ad: DateFormat.E(d).format(g),
                tam: DateFormat.MMMMEEEEd(d).format(g),
                sayi: g.day,
                secili: k == i,
                bugun: k == bugunSira,
                dokun: () => _sec(k),
              );
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(Olcu.kenar, 22, Olcu.kenar, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                bugunMu
                    ? context.m('Bugün', 'Today')
                    : DateFormat.MMMMEEEEd(d).format(gun).ilkBuyuk(context),
                style: yazi(15, k: 600, renk: Renk.ikinci),
              ),
              const SizedBox(height: 2),
              Row(
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Text(
                    context.sayi(
                      !ogunAcik
                          ? '$hedef'
                          : bugunMu
                          ? '$yenenG'
                          : '${m.protein.round()}',
                    ),
                    style: dar(72, sat: 1.02),
                  ),
                  const SizedBox(width: 8),
                  Flexible(
                    child: Text(
                      !ogunAcik
                          ? context.m(
                              'g protein, günlük hedefin',
                              'g of protein, your daily goal',
                            )
                          : bugunMu
                          ? context.m(
                              'g protein yedin, hedef $hedef\u00A0g',
                              'g of protein eaten, goal {0}\u00A0g',
                              [hedef],
                            )
                          : context.m('g protein', 'g of protein'),
                      style: yazi(17, k: 600, sat: 1.25),
                    ),
                  ),
                ],
              ),
              if (ogunAcik) ...[
                const SizedBox(height: 14),
                ProteinCetveli(
                  key: ValueKey(i),
                  menu: m,
                  hedef: hedef,
                  yenen: bugunMu ? yenen : null,
                ),
              ],
            ],
          ),
        ),
        Kart(
          dis: const EdgeInsets.fromLTRB(Olcu.kenar, 14, Olcu.kenar, 0),
          ic: const EdgeInsets.fromLTRB(16, 4, 16, 6),
          child: Column(
            children: [
              for (var k = 0; k < m.meals.length; k++)
                _Ogun(
                  ogun: m.meals[k],
                  ad: mealSlotLabel(l, m.meals[k].slot),
                  cizgi: k > 0,
                  acik: ogunAcik || k == 0,
                  tikAcik: ogunAcik,
                  yendi: bugunMu ? yenen.contains(k) : null,
                  isaretle: bugunMu ? () => ogunIsaretle(context, k) : null,
                ),
            ],
          ),
        ),
        if (!acik)
          Padding(
            padding: const EdgeInsets.fromLTRB(Olcu.kenar, 16, Olcu.kenar, 0),
            child: AnaDugme(
              ogunAcik
                  ? context.m(
                      'Haftanın öteki günleri Pro\'da',
                      'The other days of the week are part of Pro',
                    )
                  : context.m('Bütün öğünleri aç', 'Unlock every meal'),
              dokun: () => kapidanGec(context, Ozellik.beslenme),
            ),
          )
        else
          Padding(
            padding: const EdgeInsets.fromLTRB(Olcu.kenar, 16, Olcu.kenar, 0),
            child: Text(
              context.m(
                'Bu menüde ${binlik(m.kcal)}\u00A0kcal, ${binlik(m.calcium)}\u00A0mg kalsiyum ve ${binlik(m.zinc)}\u00A0mg çinko var.',
                'This menu has {0}\u00A0kcal, {1}\u00A0mg of calcium and {2}\u00A0mg of zinc.',
                [binlik(m.kcal), binlik(m.calcium), binlik(m.zinc)],
              ),
              style: ince(15.5),
            ),
          ),
        Padding(
          padding: const EdgeInsets.fromLTRB(Olcu.kenar, 14, Olcu.kenar, 0),
          child: Satir(
            ad: context.m('Tarifler', 'Recipes'),
            alt: context.m(
              'Malzemesi ve yapılışıyla 32 yemek',
              '32 dishes with ingredients and steps',
            ),
            ok: true,
            cizgi: true,
            dokun: () => tarifAc(context),
          ),
        ),
      ],
    );
  }
}

class _Gun extends StatelessWidget {
  final double en;
  final String ad, tam;
  final int sayi;
  final bool secili, bugun;
  final VoidCallback dokun;
  const _Gun({
    required this.en,
    required this.ad,
    required this.tam,
    required this.sayi,
    required this.secili,
    required this.bugun,
    required this.dokun,
  });
  @override
  Widget build(BuildContext context) => Basilir(
    dokun: dokun,
    etiket: tam,
    secili: secili,
    child: CustomPaint(
      painter: YuzeyBoya(
        renkler: secili
            ? const [Color(0xFFFBF6EC), Color(0xFFE9E0CF)]
            : const [Color(0xFF232A35), Color(0xFF1B212B)],
        duraklar: null,
        kose: Olcu.dugmeKose,
        isik: secili ? .9 : .12,
        golge: secili ? .3 : 0,
        altKoyu: .18,
      ),
      child: SizedBox(
        width: en,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TekSatir(
              ad,
              yazi(
                12.5,
                k: 600,
                renk: secili ? Renk.murekkep : Renk.sonuk,
                sat: 1.1,
              ),
              yer: Alignment.center,
            ),
            const SizedBox(height: 3),
            Text(
              '$sayi',
              style: dar(24, renk: secili ? Renk.murekkep : Renk.kemik),
            ),
            const SizedBox(height: 4),
            Container(
              width: 16,
              height: 3,
              decoration: BoxDecoration(
                color: bugun ? Renk.mor2 : const Color(0x00000000),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

class _Ogun extends StatelessWidget {
  final Meal ogun;
  final String ad;
  final bool cizgi, acik, tikAcik;

  /// Bugün değilse null: işaret çıkmaz.
  final bool? yendi;
  final VoidCallback? isaretle;
  const _Ogun({
    required this.ogun,
    required this.ad,
    required this.cizgi,
    required this.acik,
    required this.tikAcik,
    required this.yendi,
    required this.isaretle,
  });

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final bitti = yendi ?? false;
    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(color: Color(cizgi ? 0x12FFECD6 : 0x00000000)),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 58,
              child: Padding(
                padding: const EdgeInsets.only(top: 1),
                child: Align(
                  alignment: AlignmentDirectional.topStart,
                  child: Padding(
                    padding: const EdgeInsetsDirectional.only(end: 6),
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        saatGosterMetin(ogun.time),
                        maxLines: 1,
                        style: dar(23, renk: bitti ? Renk.sonuk : Renk.kemik),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Expanded(
                        child: Text(
                          context.sayi(ad),
                          style: yazi(17, k: 680, sat: 1.25),
                        ),
                      ),
                      if (acik)
                        Row(
                          textDirection: TextDirection.ltr,
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.baseline,
                          textBaseline: TextBaseline.alphabetic,
                          children: [
                            Text(
                              '${ogun.protein.round()}',
                              style: dar(23, renk: Renk.toprak),
                            ),
                            Text(
                              context.sayi('\u00A0${birimL('g')}'),
                              style: yazi(13.5, k: 600, renk: Renk.toprak),
                            ),
                          ],
                        ),
                    ],
                  ),
                  if (acik)
                    for (final b in ogun.items)
                      Padding(
                        padding: const EdgeInsets.only(top: 7),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Text(
                                context.sayi(foodLabel(l, b.food.id)),
                                style: yazi(
                                  15.5,
                                  renk: bitti ? Renk.sonuk : Renk.kemik,
                                  sat: 1.3,
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Text(
                              context.sayi(
                                amountLabel(l, b).replaceAll(' ', '\u00A0'),
                              ),
                              style: yazi(15.5, renk: Renk.ikinci, sat: 1.3),
                            ),
                          ],
                        ),
                      ),
                ],
              ),
            ),
            if (!tikAcik && !bitti)
              const Padding(
                padding: EdgeInsetsDirectional.only(start: 14, top: 4),
                child: SizedBox(
                  width: 28,
                  child: Center(
                    child: Simge(Cizim.kilit, boy: 18, renk: Renk.sonuk),
                  ),
                ),
              ),
            if (yendi != null && (tikAcik || bitti)) ...[
              const SizedBox(width: 6),
              Transform.translate(
                offset: const Offset(8, -9),
                child: Basilir(
                  dokun: () {
                    isaretle?.call();
                  },
                  titre: false,
                  etiket: context.m('$ad yedim', 'Ate {0}', [ad]),
                  secili: bitti,
                  child: SizedBox(
                    width: 44,
                    height: 44,
                    child: Center(child: Tik(acik: bitti)),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
