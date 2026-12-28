import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/recipes.dart';
import '../../l10n/app_localizations.dart';
import '../../providers/app_provider.dart';
import '../../utils/haptics.dart';
import '../../widgets/plan_widgets.dart' show foodLabel, mealSlotLabel;
import '../eylem.dart';
import '../gun.dart';
import '../kilit.dart';
import '../parcalar.dart';
import '../tema.dart';
import '../yollar.dart';
import 'plan_bugun.dart' show IsaretSatiri;
import 'plan_hafta_menu.dart';
import 'plan_parca.dart';

import 'plan_beslenme.dart';
import 'fotolar.dart';
import '../../utils/num_format.dart';

// ── Dört maddelik liste ────────────────────────────────────────────────

class PlanListe extends StatelessWidget {
  const PlanListe({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final p = context.watch<AppProvider>();
    final t = hedefOku(p);
    final m = bugunMenu(context, p);
    var kalsiyum = 0.0;
    for (var i = 0; i < m.meals.length; i++) {
      if (ogunYendi(p, i)) kalsiyum += m.meals[i].calcium;
    }
    final satirlar = [
      (
        'protein',
        l.plCheckProtein(t.proteinG),
        l.plFromMeals('${yenenProtein(p, m).round()} ${birimL('g')}'),
      ),
      (
        'calcium',
        l.plCheckCalcium(binlik(context, t.calciumMg)),
        l.plFromMeals('${binlik(context, kalsiyum)} ${birimL('mg')}'),
      ),
      (
        'vitaminD',
        l.plCheckVitaminD(binlik(context, t.vitaminDIu)),
        l.plVitaminDNote,
      ),
      (
        'water',
        l.plCheckWater(p.formatWaterTarget(t.waterL)),
        l.plWaterLogged(p.formatWater(p.todayWater)),
      ),
    ];
    final biten = satirlar.where((s) => p.nutritionCheckDone(s.$1)).length;

    void isaret(String k) {
      final vardi = p.nutritionCheckDone(k);
      if (!vardi && !kapidanGec(context, Ozellik.bugunOgun)) return;
      vardi ? Haptics.select() : Haptics.success();
      p.toggleNutritionCheck(k);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        BolumBasi(
          context.m('Gün bitmeden', 'Before the day ends'),
          alt: biten == satirlar.length
              ? context.m('Dördü de tamam', 'All four done')
              : biten == 0
              ? context.m('Henüz işaret koymadın', 'Nothing ticked yet')
              : context.m('4 maddeden $biten tanesi tamam', '{0} of 4 done', [
                  biten,
                ]),
        ),
        Kart(
          ic: const EdgeInsetsDirectional.fromSTEB(18, 6, 14, 6),
          child: Column(
            children: [
              for (final (i, (k, ad, alt)) in satirlar.indexed)
                IsaretSatiri(
                  ad: ad,
                  alt: alt,
                  altSatir: 3,
                  acik: p.nutritionCheckDone(k),
                  cizgi: i > 0,
                  isaret: () => isaret(k),
                  son:
                      p.nutritionCheckDone(k) ||
                          acikMi(context, Ozellik.bugunOgun)
                      ? null
                      : const Simge(Cizim.kilit, boy: 18, renk: Renk.sonuk),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

// ── Hedefin ve menün ───────────────────────────────────────────────────

/// Yedi hedef ile bugünkü menünün toplamı yan yana.
class PlanHedefin extends StatelessWidget {
  const PlanHedefin({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final p = context.watch<AppProvider>();
    final t = hedefOku(p);
    final m = bugunMenu(context, p);
    final acik = acikMi(context, Ozellik.beslenme);
    String b(num v) => binlik(context, v);
    final u = p.units;
    final satirlar = <(String, String, String, String)>[
      (l.targetProtein, birimL('g'), b(t.proteinG), b(m.protein)),
      (l.targetCalcium, birimL('mg'), b(t.calciumMg), b(m.calcium)),
      (l.targetVitaminD, birimL('IU'), b(t.vitaminDIu), b(m.vitaminD)),
      (l.plZinc, birimL('mg'), b(t.zincMg), b(m.zinc)),
      (l.plMagnesium, birimL('mg'), b(t.magnesiumMg), b(m.magnesium)),
      (l.plEnergy, birimL('kcal'), b(t.kcal), b(m.kcal)),
      (l.targetWater, u.waterUnit, u.waterTargetValue(t.waterL), ''),
    ];
    TextStyle bas() => yazi(14, k: 560, renk: Renk.ikinci, sat: 1.2);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        BolumBasi(
          context.m('Günün hedefi', 'Targets for the day'),
          alt: context.m(
            'Yaşın, kilon ve antrenmanın hesaba katıldı',
            'Based on your age, weight and training',
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(Olcu.kenar, 16, Olcu.kenar, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  const Expanded(flex: 4, child: SizedBox()),
                  Expanded(
                    flex: 3,
                    child: Text(
                      context.m('Hedefin', 'Target'),
                      textAlign: TextAlign.end,
                      style: bas(),
                    ),
                  ),
                  if (acik)
                    Expanded(
                      flex: 3,
                      child: Text(
                        context.m('Menüde', 'On menu'),
                        textAlign: TextAlign.end,
                        style: bas(),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 4),
              for (final (ad, birim, h, menu) in satirlar)
                Container(
                  constraints: const BoxConstraints(minHeight: 44),
                  padding: const EdgeInsets.symmetric(vertical: 7),
                  decoration: const BoxDecoration(
                    border: Border(top: BorderSide(color: Color(0x12FFECD6))),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        flex: 4,
                        child: Text(
                          context.sayi(ad),
                          style: yazi(16, k: 580, sat: 1.2),
                        ),
                      ),
                      Expanded(flex: 3, child: _deger(h, birim, true)),
                      if (acik)
                        Expanded(
                          flex: 3,
                          child: menu.isEmpty
                              ? const SizedBox()
                              : _deger(menu, birim, false),
                        ),
                    ],
                  ),
                ),
              if (acik) ...[
                const SizedBox(height: 10),
                Text(
                  context.sayi(l.plFillEnergy(b(m.kcal), b(t.kcal))),
                  style: ince(15),
                ),
              ] else
                ProSatiri(
                  context.m(
                    'Bugünkü menünün toplamı Pro\'da',
                    'The totals of today\'s menu are part of Pro',
                  ),
                  dokun: () => kapidanGec(context, Ozellik.beslenme),
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _deger(String v, String birim, bool guclu) => Padding(
    padding: const EdgeInsetsDirectional.only(start: 12),
    child: FittedBox(
      fit: BoxFit.scaleDown,
      alignment: AlignmentDirectional.centerEnd,
      child: Text.rich(
        TextSpan(
          text: v,
          children: [
            TextSpan(
              text: '\u00A0$birim',
              style: yazi(13.5, k: 560, renk: Renk.ikinci, sat: 1),
            ),
          ],
        ),
        textDirection: TextDirection.ltr,
        style: dar(
          22,
          k: guclu ? 800 : 650,
          g: 76,
          renk: guclu ? Renk.kemik : const Color(0xFFD2CDC4),
        ),
      ),
    ),
  );
}

// ── Haftanın menüsü ────────────────────────────────────────────────────

/// Yarının öğünleri; dokununca iki haftalık menü.
class PlanHaftaMenusu extends StatelessWidget {
  const PlanHaftaMenusu({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final p = context.watch<AppProvider>();
    final n = DateTime.now();
    final yarin = DateTime(n.year, n.month, n.day + 1);
    final m = gunMenusu(context, p, yarin);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        BolumBasi(
          context.m('Haftanın menüsü', 'The week\'s menu'),
          eylem: context.m('Hepsi', 'All'),
          dokun: () => sayfaAc(context, const HaftaMenuEkrani()),
        ),
        Kart(
          dokun: () => sayfaAc(context, const HaftaMenuEkrani()),
          etiket: context.m('Haftanın menüsü', 'The week\'s menu'),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      context.m(
                        'Yarın, ${haftaGunu(context, yarin.weekday)}',
                        'Tomorrow, {0}',
                        [haftaGunu(context, yarin.weekday)],
                      ),
                      style: yazi(17, k: 700, sat: 1.2),
                    ),
                  ),
                  const Simge(Cizim.ileri, boy: 18, renk: Renk.sonuk),
                ],
              ),
              const SizedBox(height: 8),
              for (final (i, x) in m.meals.indexed)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 5),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: MediaQuery.textScalerOf(context).scale(116),
                        child: Text(
                          context.sayi(mealSlotLabel(l, x.slot)),
                          style: yazi(15.5, k: 620, sat: 1.3),
                        ),
                      ),
                      if (i > 0 && !acikMi(context, Ozellik.bugunOgun))
                        const Simge(Cizim.kilit, boy: 16, renk: Renk.sonuk)
                      else
                        Expanded(
                          child: Text(
                            context.sayi(
                              x.items
                                  .map((i) => foodLabel(l, i.food.id))
                                  .join(virgul(context)),
                            ),
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                            style: ince(15),
                          ),
                        ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

// ── Tarifler ve rehber ─────────────────────────────────────────────────

class PlanKapilar extends StatelessWidget {
  const PlanKapilar({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.watch<AppProvider>();
    final m = bugunMenu(context, p);
    final dil = context.dilKodu;
    // Sıradaki öğüne uyan ilk tarif, her gün bir sonraki.
    final slot = [
      for (var i = 0; i < m.meals.length; i++)
        if (!ogunYendi(p, i)) m.meals[i].slot.name,
    ].firstOrNull;
    final uyan = kRecipes.where((r) => r.category == slot).toList();
    final liste = uyan.isEmpty ? kRecipes : uyan;
    final r = liste[DateTime.now().day % liste.length];
    return Padding(
      padding: const EdgeInsets.fromLTRB(Olcu.kenar, 30, Olcu.kenar, 0),
      child: Row(
        children: [
          Expanded(
            flex: 6,
            child: _Kapi(
              gorsel: kYemekFoto.containsKey(r.id)
                  ? yemekFoto(r.id)
                  : 'assets/gokyuzu/ufuk-sahan.webp',
              hiza: kYemekFoto.containsKey(r.id)
                  ? fotoHiza(kYemekFoto[r.id]!, .93, 1.31)
                  : const Alignment(.1, 0),
              ad: context.m('Tarifler', 'Recipes'),
              alt: context.m(
                '${recipeCopy(dil, r.id).name}, ${r.protein}\u00A0g protein',
                '{0}, {1}\u00A0g protein',
                [recipeCopy(dil, r.id).name, r.protein],
              ),
              dokun: () => tarifAc(context),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            flex: 5,
            child: _Kapi(
              gorsel: 'assets/gokyuzu/ufuk-tabak.webp',
              hiza: const Alignment(-.5, 0),
              ad: context.m('Rehber', 'Guide'),
              alt: context.m(
                'Hangi besinde ne var, takviye gerekir mi',
                'What is in your food, and do you need supplements',
              ),
              dokun: () => beslenmeAc(context),
            ),
          ),
        ],
      ),
    );
  }
}

class _Kapi extends StatelessWidget {
  final String gorsel, ad, alt;
  final Alignment hiza;
  final VoidCallback dokun;
  const _Kapi({
    required this.gorsel,
    required this.hiza,
    required this.ad,
    required this.alt,
    required this.dokun,
  });

  @override
  Widget build(BuildContext context) => Basilir(
    dokun: dokun,
    etiket: ad,
    child: ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: SizedBox(
        height: 208,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              gorsel,
              fit: BoxFit.cover,
              alignment: hiza,
              cacheWidth: 900,
              excludeFromSemantics: true,
            ),
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0x000F131A), Color(0xEB0F131A)],
                  stops: [.3, .92],
                ),
              ),
            ),
            Positioned(
              left: 14,
              right: 12,
              bottom: 13,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SiganYazi(ad, dar(27, g: 74, sat: 1.05)),
                  const SizedBox(height: 4),
                  SiganYazi(alt, yazi(14.5, k: 540, sat: 1.28), satir: 5),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
