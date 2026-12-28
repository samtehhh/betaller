import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../l10n/app_localizations.dart';
import '../../providers/app_provider.dart';
import '../../utils/meal_plan.dart';
import '../../utils/saat.dart';
import '../../widgets/plan_widgets.dart'
    show amountLabel, foodLabel, mealSlotLabel;
import '../eylem.dart';
import '../kilit.dart';
import '../parcalar.dart';
import '../tema.dart';
import '../yollar.dart';
import 'beslenme_parca.dart' show binlik;
import 'bugun_alt_cizim.dart';
import '../gun.dart';
import '../../utils/num_format.dart';

/// Bugünün öğünleri. Yenen her öğün gram cetveline bir parça ekler.
class OgunYapragi extends StatelessWidget {
  const OgunYapragi({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final p = context.watch<AppProvider>();
    final acik = acikMi(context, Ozellik.bugunOgun);
    final m = bugunMenu(context, p);
    final h = hedefOku(p);
    final yenen = [
      for (var i = 0; i < m.meals.length; i++)
        if (ogunYendi(p, i)) i,
    ];
    final toplam = yenenProtein(p, m);
    double say(double Function(Meal) f) =>
        yenen.fold(0.0, (t, i) => t + f(m.meals[i]));
    final ilk = [
      for (var i = 0; i < m.meals.length; i++)
        if (!ogunYendi(p, i)) i,
    ].firstOrNull;
    final kalan = h.proteinG - toplam.round();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(context.m('Bugünkü protein', 'Protein today'), style: baslik(25)),
        const SizedBox(height: 8),
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Row(
              textDirection: TextDirection.ltr,
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                SayanSayi(
                  toplam,
                  bicim: (v) => '${v.round()}',
                  stil: dar(72, k: 850, g: 66, sat: 1),
                  sure: Hareket.uzun,
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 6, bottom: 9),
                  child: Text(
                    context.sayi('/ ${h.proteinG}\u00A0${birimL('g')}'),
                    style: yazi(17, k: 580, renk: Renk.ikinci),
                  ),
                ),
              ],
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(bottom: 9),
                child: Text(
                  kalan <= 0
                      ? context.m('Bugünkü protein tamam', 'All in for today')
                      : ilk == null
                      ? context.m('Bütün öğünler bitti', 'Every meal is ticked')
                      : context.m(
                          'Sırada ${mealSlotLabel(l, m.meals[ilk].slot).toLowerCase()}, ${saatGosterMetin(m.meals[ilk].time)}',
                          '{0} is next, {1}',
                          [
                            mealSlotLabel(l, m.meals[ilk].slot),
                            saatGosterMetin(m.meals[ilk].time),
                          ],
                        ),
                  textAlign: TextAlign.end,
                  style: ince(15),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        TweenAnimationBuilder<double>(
          tween: Tween(end: toplam),
          duration: Hareket.uzun,
          curve: Hareket.agir,
          builder: (_, v, _) => RepaintBoundary(
            child: CustomPaint(
              size: const Size(double.infinity, 58),
              painter: _GramBoya(v, [
                for (final i in yenen) m.meals[i].protein,
              ], h.proteinG),
            ),
          ),
        ),
        const SizedBox(height: 14),
        for (var i = 0; i < m.meals.length; i++)
          _Ogun(m.meals[i], i, acik: acik || i == 0),
        if (!acik)
          Satir(
            ad: context.m(
              'Bütün öğünler ve gramları Pro\'da',
              'Every meal with its amounts is in Pro',
            ),
            cizgi: true,
            ok: true,
            dokun: () => kapidanGec(context, Ozellik.bugunOgun),
          )
        else ...[
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                child: _Oge(
                  ad: l.anCalcium,
                  v: say((x) => x.calcium),
                  hedef: h.calciumMg,
                  birim: birimL('mg'),
                  renk: Renk.kemik,
                ),
              ),
              const SizedBox(width: 24),
              Expanded(
                child: _Oge(
                  ad: l.anVitaminD,
                  v: say((x) => x.vitaminD),
                  hedef: h.vitaminDIu,
                  birim: birimL('IU'),
                  renk: Renk.toprak,
                ),
              ),
            ],
          ),
        ],
        const SizedBox(height: 22),
        IkinciDugme(
          context.m('Yemek planını aç', 'Open the meal plan'),
          genis: true,
          yuk: 52,
          punto: 16,
          kose: Olcu.dugmeKose,
          dokun: () => sekmeyeGit(context, 2, plan: 2),
        ),
      ],
    );
  }
}

class _Oge extends StatelessWidget {
  final String ad, birim;
  final double v;
  final int hedef;
  final Color renk;
  const _Oge({
    required this.ad,
    required this.v,
    required this.hedef,
    required this.birim,
    required this.renk,
  });
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(context.sayi(ad), style: yazi(14, k: 560, renk: Renk.ikinci)),
      const SizedBox(height: 3),
      FittedBox(
        child: Row(
          textDirection: TextDirection.ltr,
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            SayanSayi(v, bicim: binlik, stil: dar(27)),
            Text(
              context.sayi(' / ${binlik(hedef)}\u00A0$birim'),
              style: yazi(13, k: 560, renk: Renk.ikinci),
            ),
          ],
        ),
      ),
      const SizedBox(height: 7),
      CentikOlcek(oran: v / math.max(1, hedef), renk: renk, yuk: 13),
    ],
  );
}

/// Bir öğün: saati, adı, içindekiler, proteini ve yendi işareti.
class _Ogun extends StatelessWidget {
  final Meal o;
  final int i;
  final bool acik;
  const _Ogun(this.o, this.i, {required this.acik});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final p = context.watch<AppProvider>();
    final yendi = ogunYendi(p, i);
    final icinde = [
      for (final x in o.items)
        '${foodLabel(l, x.food.id)} ${amountLabel(l, x).replaceAll(' ', '\u00A0')}',
    ].join(virgul(context));
    return Basilir(
      dokun: () => ogunIsaretle(context, i),
      titre: false,
      gomul: 1,
      secili: yendi,
      etiket: mealSlotLabel(l, o.slot),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 13),
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: Color(0x12FFECD6))),
        ),
        child: Row(
          children: [
            SizedBox(
              width: 62,
              child: Padding(
                padding: const EdgeInsetsDirectional.only(end: 12),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: AlignmentDirectional.centerStart,
                  child: Text(
                    saatGosterMetin(o.time),
                    style: dar(23, renk: yendi ? Renk.sonuk : Renk.kemik),
                  ),
                ),
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.sayi(
                      acik
                          ? '${mealSlotLabel(l, o.slot)}, ${o.protein.round()}\u00A0${birimL('g')}'
                          : mealSlotLabel(l, o.slot),
                    ),
                    style: yazi(
                      16,
                      k: 620,
                      sat: 1.22,
                      renk: yendi ? Renk.sonuk : Renk.kemik,
                    ),
                  ),
                  if (acik) ...[
                    const SizedBox(height: 3),
                    Text(
                      context.sayi(icinde),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: ince(14, yendi ? Renk.sonuk : Renk.ikinci),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(width: 14),
            if (acikMi(context, Ozellik.bugunOgun) || yendi)
              Tik(acik: yendi, boy: 28)
            else
              const SizedBox(
                width: 28,
                child: Center(
                  child: Simge(Cizim.kilit, boy: 18, renk: Renk.sonuk),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// Gram cetveli: her çentik 2 g, sayılar 20 g'da bir. Yenen öğünler uç uca.
class _GramBoya extends CustomPainter {
  final double v;
  final List<double> parca;
  final int hedef;
  const _GramBoya(this.v, this.parca, this.hedef);
  @override
  void paint(Canvas c, Size s) {
    final son = math.max(hedef.toDouble(), v);
    double x(num g) => (s.width - 2) * g / son;
    c.drawRect(
      Rect.fromLTWH(0, 0, s.width, 22),
      Paint()..color = Renk.kemik.withValues(alpha: .09),
    );
    var a = 0.0;
    for (final g in parca) {
      final b = math.min(a + g, v);
      if (b <= a) break;
      final r = Rect.fromLTRB(x(a), 0, x(b) - 2, 22);
      c.drawRect(
        r,
        Paint()
          ..shader = const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFEDB988), Renk.toprak, Color(0xFFB57C4C)],
            stops: [0, .4, 1],
          ).createShader(r),
      );
      a += g;
    }
    // Öğün kaldırılırken geriye kalan boşluk da görünsün diye v'ye kadar.
    if (a < v - .5) {
      c.drawRect(
        Rect.fromLTRB(x(a), 0, x(v), 22),
        Paint()..color = Renk.toprak.withValues(alpha: .5),
      );
    }
    for (var g = 0; g <= son; g += 2) {
      final on = g % 10 == 0, yirmi = g % 20 == 0;
      c.drawRect(
        Rect.fromLTWH(x(g), 27, 1.4, yirmi ? 11 : (on ? 8 : 5)),
        Paint()
          ..color = Renk.kemik.withValues(alpha: yirmi ? .85 : (on ? .5 : .28)),
      );
      if (yirmi && x(hedef) - x(g) > 26) {
        tuvalYaz(
          c,
          '$g',
          x(g),
          53,
          yazi(12.5, k: 560, renk: Renk.sonuk),
          hiza: g == 0 ? 0 : 1,
        );
      }
    }
    c.drawRect(
      Rect.fromLTWH(x(hedef) - .6, -3, 2.6, 41),
      Paint()..color = Renk.kemik,
    );
    tuvalYaz(
      c,
      '$hedef',
      x(hedef) + 2,
      53,
      yazi(12.5, k: 680),
      hiza: hedef >= son - 1 ? 2 : 1,
    );
  }

  @override
  bool shouldRepaint(_GramBoya e) => e.v != v || e.hedef != hedef;
}
