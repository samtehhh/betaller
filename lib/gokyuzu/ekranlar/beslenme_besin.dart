import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../l10n/app_localizations.dart';
import '../../providers/app_provider.dart';
import '../../utils/nutrition_data.dart';
import '../eylem.dart';
import '../parcalar.dart';
import '../tema.dart';
import 'beslenme_parca.dart';
import '../../utils/num_format.dart';

/// Gündelik porsiyonlar, [foodDatabase] sırasıyla: gram, Türkçe, İngilizce.
const _porsiyon = <(int, String, String)>[
  (240, '1 bardak', '1 cup'),
  (170, '1 kase', '1 bowl'),
  (30, '1 dilim', '1 slice'),
  (100, 'yarım kase', 'half a bowl'),
  (30, '1 dilim', '1 slice'),
  (120, '1 parça', '1 piece'),
  (120, '1 parça', '1 piece'),
  (150, '1 dilim', '1 steak'),
  (100, '1 porsiyon', '1 serving'),
  (90, '1 pirzola', '1 chop'),
  (85, '1 porsiyon', '1 serving'),
  (150, '1 fileto', '1 fillet'),
  (90, '1 kutu', '1 can'),
  (100, '1 kutu', '1 can'),
  (100, '1 porsiyon', '1 serving'),
  (120, '1 fileto', '1 fillet'),
  (50, '1 yumurta', '1 egg'),
  (200, '1 bardak', '1 cup'),
  (165, '1 bardak', '1 cup'),
  (170, '1 bardak', '1 cup'),
  (170, '1 bardak', '1 cup'),
  (100, '1 parça', '1 piece'),
  (90, 'yarım bardak', 'half a cup'),
  (90, '1 bardak', '1 cup'),
  (120, '1 bardak', '1 cup'),
  (130, '1 orta boy', '1 medium'),
  (60, '1 orta boy', '1 medium'),
  (120, '1 orta boy', '1 medium'),
  (155, '1 bardak', '1 cup'),
  (118, '1 orta boy', '1 medium'),
  (130, '1 orta boy', '1 medium'),
  (100, 'yarısı', 'half'),
  (75, 'yarım bardak', 'half a cup'),
  (150, '1 bardak', '1 cup'),
  (70, '1 tane', '1 fruit'),
  (40, 'yarım bardak', 'half a cup'),
  (185, '1 bardak', '1 cup'),
  (195, '1 bardak', '1 cup'),
  (40, '1 dilim', '1 slice'),
  (30, '1 avuç', '1 handful'),
  (30, '1 avuç', '1 handful'),
  (30, '1 avuç', '1 handful'),
  (30, '1 avuç', '1 handful'),
  (30, '1 avuç', '1 handful'),
  (15, '1 yemek kaşığı', '1 tablespoon'),
  (30, '1 avuç', '1 handful'),
];

const _turler = ['all', 'meat', 'dairy', 'grain', 'nuts', 'vegetable', 'fruit'];
const _olculer = ['protein', 'calcium', 'caloriesPer100g'];
const _birim = ['g', 'mg', 'kcal'];

/// Aramada büyük harf ve Türkçe harf farkı gözetilmez.
String _sade(String s) => s
    .replaceAll('İ', 'i')
    .replaceAll('I', 'i')
    .toLowerCase()
    .replaceAll('ı', 'i')
    .replaceAll('ş', 's')
    .replaceAll('ğ', 'g')
    .replaceAll('ü', 'u')
    .replaceAll('ö', 'o')
    .replaceAll('ç', 'c')
    .trim();

/// Besin tablosu. Arama, tür, sıralama ölçüsü, 100 g ya da porsiyon.
class BeslenmeBesin extends StatefulWidget {
  const BeslenmeBesin({super.key});
  @override
  State<BeslenmeBesin> createState() => _BeslenmeBesinState();
}

class _BeslenmeBesinState extends State<BeslenmeBesin> {
  final _ara = TextEditingController();
  String _tur = 'all';
  int _olcu = 0;
  bool _pors = true;

  @override
  void dispose() {
    _ara.dispose();
    super.dispose();
  }

  double _deger(int i, String k) =>
      (foodDatabase[i][k] as num) * (_pors ? _porsiyon[i].$1 : 100) / 100;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final dil = context.dilKodu;
    final q = _sade(_ara.text);
    final k = _olculer[_olcu];
    final hepsi = [for (var i = 0; i < foodDatabase.length; i++) i];
    final liste =
        hepsi
            .where(
              (i) =>
                  (_tur == 'all' || foodDatabase[i]['category'] == _tur) &&
                  (q.isEmpty ||
                      _sade(localizedFoodName(i, dil)).contains(q) ||
                      _sade(foodDatabase[i]['nameKey'] as String).contains(q)),
            )
            .toList()
          ..sort((a, b) => _deger(b, k).compareTo(_deger(a, k)));
    final enCok = hepsi
        .map((i) => _deger(i, k))
        .reduce((a, b) => a > b ? a : b);

    return SliverMainAxisGroup(
      slivers: [
        SliverToBoxAdapter(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: Olcu.kenar),
                child: YaziAlani(
                  denetci: _ara,
                  ipucu: context.m(
                    'Yumurta, süt, mercimek',
                    'Egg, milk, lentils',
                  ),
                  degis: (_) => setState(() {}),
                  bitti: () => FocusManager.instance.primaryFocus?.unfocus(),
                ),
              ),
              YanaSira(
                ust: 12,
                cocuklar: [
                  for (final t in _turler)
                    Secenek(
                      switch (t) {
                        'all' => l.categoryAll,
                        'meat' => l.categoryMeatFish,
                        'dairy' => l.categoryDairy,
                        'grain' => l.categoryGrains,
                        'nuts' => l.categoryNutsSeeds,
                        'vegetable' => l.categoryVegetables,
                        _ => l.categoryFruits,
                      },
                      secili: t == _tur,
                      dokun: () => setState(() => _tur = t),
                    ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  Olcu.kenar,
                  14,
                  Olcu.kenar,
                  0,
                ),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: AlignmentDirectional.centerStart,
                  child: Row(
                    spacing: 10,
                    children: [
                      Parcali(
                        secenekler: [
                          context.m('Protein', 'Protein'),
                          context.m('Kalsiyum', 'Calcium'),
                          context.m('Kalori', 'Calories'),
                        ],
                        secili: _olcu,
                        sec: (i) => setState(() => _olcu = i),
                      ),
                      IkinciDugme(
                        _pors
                            ? context.m('Porsiyon', 'Serving')
                            : '100\u00A0${birimL('g')}',
                        simge: const Simge(Cizim.yukariAsagi, boy: 18),
                        etiket: context.m(
                          'Porsiyon ya da 100 gram',
                          'Serving or 100 grams',
                        ),
                        kose: Olcu.dugmeKose,
                        dokun: () => setState(() => _pors = !_pors),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 10),
            ],
          ),
        ),
        if (liste.isEmpty)
          SliverToBoxAdapter(
            child: BosHal(
              ad: context.m('Tabloda yok', 'Not in the table'),
              alt: context.m(
                '"${_ara.text.trim()}" için sonuç çıkmadı.',
                'Nothing came up for "{0}".',
                [_ara.text.trim()],
              ),
              eylem: context.m('Hepsini göster', 'Show all'),
              dokun: () {
                FocusManager.instance.primaryFocus?.unfocus();
                _ara.clear();
                setState(() => _tur = 'all');
              },
            ),
          )
        else
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: Olcu.kenar),
            sliver: SliverList.builder(
              itemCount: liste.length,
              itemBuilder: (_, s) {
                final i = liste[s];
                final v = _deger(i, k);
                final po = _porsiyon[i];
                return Basilir(
                  key: ValueKey('besin$i'),
                  gomul: 1,
                  dokun: () => _ac(i),
                  etiket: localizedFoodName(i, dil),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 9),
                    child: Column(
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    context.sayi(localizedFoodName(i, dil)),
                                    style: yazi(16.5, k: 600, sat: 1.25),
                                  ),
                                  Text(
                                    context.sayi(
                                      _pors
                                          ? '${context.m(po.$2, po.$3)}, ${po.$1}\u00A0${birimL('g')}'
                                          : '100\u00A0${birimL('g')}',
                                    ),
                                    style: ince(14, Renk.sonuk),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 12),
                            Row(
                              textDirection: TextDirection.ltr,
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  kisaSayi(v),
                                  style: dar(
                                    29,
                                    renk: s < 3 ? Renk.toprak : Renk.kemik,
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 2),
                                  child: Text(
                                    context.sayi(
                                      '\u00A0${birimL(_birim[_olcu])}',
                                    ),
                                    style: yazi(14, k: 600, renk: Renk.ikinci),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 7),
                        _Cubuk(v / enCok),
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

  void _ac(int i) {
    FocusManager.instance.primaryFocus?.unfocus();
    final dil = context.dilKodu;
    final h = hedefOku(context.read<AppProvider>());
    final (g, tr, en) = _porsiyon[i];
    double d(String k) => (foodDatabase[i][k] as num) * g / 100;
    yaprakAc<void>(
      context,
      baslikYazi: localizedFoodName(i, dil),
      altYazi: context.sayi('${context.m(tr, en)}, $g\u00A0${birimL('g')}'),
      yap: (c) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final (ad, v, hedef, b) in [
            (c.m('Protein', 'Protein'), d('protein'), h.proteinG, birimL('g')),
            (
              c.m('Kalsiyum', 'Calcium'),
              d('calcium'),
              h.calciumMg,
              birimL('mg'),
            ),
            (c.m('Çinko', 'Zinc'), d('zinc'), h.zincMg, birimL('mg')),
            (
              c.m('D vitamini', 'Vitamin D'),
              d('vitaminD'),
              h.vitaminDIu,
              birimL('IU'),
            ),
            (
              c.m('Kalori', 'Calories'),
              d('caloriesPer100g'),
              h.kcal,
              birimL('kcal'),
            ),
          ])
            Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Expanded(
                        child: Text(context.sayi(ad), style: yazi(16, k: 560)),
                      ),
                      Text(c.sayi('${kisaSayi(v)}\u00A0$b'), style: dar(24)),
                      SizedBox(
                        width: 58,
                        child: Text(
                          c.m('%${(v / hedef * 100).round()}', '{0}%', [
                            (v / hedef * 100).round(),
                          ]),
                          textAlign: TextAlign.end,
                          style: yazi(15, k: 600, renk: Renk.ikinci),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  OranCizgi(v / hedef),
                ],
              ),
            ),
          Text(
            c.m(
              'Çizginin sonu senin günlük ihtiyacın.',
              'The end of the line is your own daily need.',
            ),
            style: ince(14.5),
          ),
        ],
      ),
    );
  }
}

/// Tablodaki en yükseğe göre uzunluk.
class _Cubuk extends StatelessWidget {
  final double oran;
  const _Cubuk(this.oran);
  @override
  Widget build(BuildContext context) => Stack(
    children: [
      Container(height: 4, color: Renk.kemik.withValues(alpha: .1)),
      AnimatedFractionallySizedBox(
        duration: Hareket.orta,
        curve: Hareket.agir,
        widthFactor: oran.clamp(.004, 1.0),
        child: Container(height: 4, color: Renk.toprak),
      ),
    ],
  );
}
