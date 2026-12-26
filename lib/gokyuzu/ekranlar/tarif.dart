import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/recipes.dart';
import '../../l10n/app_localizations.dart';
import '../../providers/app_provider.dart';
import '../../utils/num_format.dart';
import '../eylem.dart';
import '../kilit.dart';
import '../parcalar.dart';
import '../tema.dart';
import '../yollar.dart';
import 'beslenme_parca.dart';
import 'tarif_ayrinti.dart';
import 'fotolar.dart';

const _ogunler = ['breakfast', 'lunch', 'dinner', 'snack'];

String ogunAdi(AppLocalizations l, String k) => switch (k) {
  'breakfast' => l.recipesCategoryBreakfast,
  'lunch' => l.recipesCategoryLunch,
  'dinner' => l.recipesCategoryDinner,
  _ => l.recipesCategorySnack,
};

String zorlukAdi(AppLocalizations l, String k) => switch (k) {
  'easy' => l.recipeDiffEasy,
  'hard' => l.recipeDiffHard,
  _ => l.recipeDiffMedium,
};

/// Tarifin anahtarındaki besin ögesinin adı.
String ogeAdi(BuildContext c, String k) {
  final l = AppLocalizations.of(c)!;
  return switch (k) {
    'protein' => c.m('Protein', 'Protein'),
    'calcium' => l.recipesGoalCalcium,
    'vitamin_d' => l.recipesGoalVitaminD,
    'zinc' => l.recipesGoalZinc,
    'magnesium' => l.recipesGoalMagnesium,
    'omega3' => l.recipesGoalOmega3,
    _ => l.recipesGoalIron,
  };
}

/// Saate göre sıradaki öğün.
String _simdiki() => switch (DateTime.now().hour) {
  >= 5 && < 11 => 'breakfast',
  >= 11 && < 15 => 'lunch',
  >= 15 && < 18 => 'snack',
  >= 18 && < 22 => 'dinner',
  _ => 'snack',
};

/// Tarifler: süzgeçler ve proteini büyük yazan liste.
class TarifEkrani extends StatefulWidget {
  const TarifEkrani({super.key});
  @override
  State<TarifEkrani> createState() => _TarifEkraniState();
}

class _TarifEkraniState extends State<TarifEkrani> {
  String? _ogun, _oge;
  bool _hizli = false;

  bool get _suzgec => _ogun != null || _oge != null || _hizli;

  void _temizle() => setState(() {
    _ogun = null;
    _oge = null;
    _hizli = false;
  });

  void _ac(Recipe r) {
    if (!kapidanGec(context, Ozellik.beslenme)) return;
    sayfaAc(context, TarifAyrinti(tarif: r));
  }

  Future<void> _ogeSec() async {
    final s = await yaprakAc<String>(
      context,
      baslikYazi: context.m('Hangisi bol olsun', 'Rich in what'),
      yap: (c) => Wrap(
        spacing: 8,
        runSpacing: 10,
        children: [
          for (final o in const [
            'protein',
            'calcium',
            'vitamin_d',
            'zinc',
            'magnesium',
            'omega3',
            'iron',
          ])
            Secenek(
              ogeAdi(c, o),
              secili: o == _oge,
              dokun: () => Navigator.pop(c, o),
            ),
          Secenek(
            c.m('Fark etmez', 'Anything'),
            secili: _oge == null,
            dokun: () => Navigator.pop(c, ''),
          ),
        ],
      ),
    );
    if (s == null || !mounted) return;
    setState(() => _oge = s.isEmpty ? null : s);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final dil = context.dilKodu;
    final p = context.watch<AppProvider>();
    final pro = acikMi(context, Ozellik.beslenme);
    final hedef = hedefOku(p).proteinG;
    final liste = kRecipes
        .where(
          (r) =>
              (_ogun == null || r.category == _ogun) &&
              (_oge == null || r.nutrients.contains(_oge)) &&
              (!_hizli || r.minutes <= 15),
        )
        .toList();
    // Süzgeç yokken en üstte saatin öğününden bir tarif durur; her gün başka.
    final aday = kRecipes.where((r) => r.category == _simdiki()).toList();
    final n = DateTime.now();
    final one = aday[(n.day + n.month) % aday.length];

    // Yukarıda duran tarif listede ikinci kez çıkmaz.
    final satirlar = [
      for (final r in liste)
        if (_suzgec || r.id != one.id) r,
    ]..sort((a, b) => b.protein.compareTo(a.protein));

    return AltSayfa(
      ad: l.recipesTitle,
      alt: l.recipesCountLabel(liste.length),
      gorsel: 'assets/gokyuzu/ufuk-tabak.webp',
      sag: YuvarlakDugme(
        Cizim.yardim,
        etiket: l.recipesAboutTitle,
        dokun: () => yaprakAc<void>(
          context,
          baslikYazi: l.recipesAboutTitle,
          yap: (c) => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                context.sayi(l.recipesAboutBody),
                style: yazi(17, sat: 1.45),
              ),
              const SizedBox(height: 14),
              Text(
                c.m(
                  'Büyük sayı bir porsiyondaki protein. Senin günlük hedefin $hedef\u00A0g.',
                  'The big number is the protein in one serving. Your daily goal is {0}\u00A0g.',
                  [hedef],
                ),
                style: yazi(17, sat: 1.45),
              ),
              const SizedBox(height: 22),
              IkinciDugme(
                c.m('Tamam', 'Got it'),
                yuk: 52,
                punto: 16,
                genis: true,
                dokun: () => Navigator.pop(c),
              ),
            ],
          ),
        ),
      ),
      dilimler: [
        SliverToBoxAdapter(
          child: YanaSira(
            ust: 2,
            cocuklar: [
              Secenek(
                l.recipesCategoryAll,
                secili: _ogun == null,
                dokun: () => setState(() => _ogun = null),
              ),
              for (final o in _ogunler)
                Secenek(
                  ogunAdi(l, o),
                  secili: o == _ogun,
                  dokun: () => setState(() => _ogun = o == _ogun ? null : o),
                ),
            ],
          ),
        ),
        SliverToBoxAdapter(
          child: YanaSira(
            cocuklar: [
              Secenek(
                context.m('15\u00A0dk ve altı', '15\u00A0min or less'),
                secili: _hizli,
                simge: Simge(
                  Cizim.saat,
                  boy: 18,
                  renk: _hizli ? Renk.murekkep : Renk.kemik,
                ),
                dokun: () => setState(() => _hizli = !_hizli),
              ),
              Secenek(
                _oge == null
                    ? context.m('Besin ögesi', 'Nutrient')
                    : ogeAdi(context, _oge!),
                secili: _oge != null,
                simge: Simge(
                  Cizim.asagi,
                  boy: 18,
                  renk: _oge != null ? Renk.murekkep : Renk.kemik,
                ),
                dokun: _ogeSec,
              ),
            ],
          ),
        ),
        if (!_suzgec)
          SliverToBoxAdapter(child: _One(one, hedef, () => _ac(one))),
        if (liste.isEmpty)
          SliverToBoxAdapter(
            child: BosHal(
              ad: context.m('Böyle bir tarif yok', 'No recipe like that'),
              alt: context.m(
                'Süzgeçlerden birini kaldırınca liste geri gelir.',
                'Drop one of the filters and the list comes back.',
              ),
              eylem: context.m('Süzgeçleri kaldır', 'Clear filters'),
              dokun: _temizle,
            ),
          )
        else
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(Olcu.kenar, 14, Olcu.kenar, 0),
            sliver: SliverList.builder(
              itemCount: satirlar.length,
              itemBuilder: (_, i) {
                final r = satirlar[i];
                return _TarifSatiri(
                  key: ValueKey(r.id),
                  tarif: r,
                  ad: recipeCopy(dil, r.id).name,
                  kilitli: !pro,
                  dokun: () => _ac(r),
                );
              },
            ),
          ),
      ],
    );
  }
}

/// Saatin tarifi: dev protein sayısı, günlük hedefe göre cetvel.
class _One extends StatelessWidget {
  final Recipe r;
  final int hedef;
  final VoidCallback dokun;
  const _One(this.r, this.hedef, this.dokun);
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final m = recipeCopy(context.dilKodu, r.id);
    final foto = kYemekFoto[r.id];
    final icerik = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(switch (r.category) {
          'breakfast' => context.m('Bu sabah', 'This morning'),
          'lunch' => context.m('Bu öğlen', 'For lunch'),
          'dinner' => context.m('Bu akşam', 'Tonight'),
          _ => context.m('Acıktıysan', 'If you are hungry'),
        }, style: yazi(15, k: 600, renk: Renk.ikinci)),
        const SizedBox(height: 4),
        Text(context.sayi(m.name), style: baslik(27)),
        const SizedBox(height: 14),
        Row(
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Text('${r.protein}', style: dar(76, renk: Renk.toprak)),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                context.m('g protein', 'g of protein'),
                style: yazi(18, k: 650),
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        IhtiyacCetveli(ihtiyac: hedef + 0.0, var_: r.protein + 0.0),
        const SizedBox(height: 12),
        Text(
          context.sayi(
            '${r.minutes}\u00A0${context.m('dk', 'min')}, ${zorlukAdi(l, r.difficulty).toLowerCase()}, ${r.calories}\u00A0${birimL('kcal')}',
          ),
          style: ince(15.5),
        ),
        const SizedBox(height: 16),
        AnaDugme(context.m('Tarife bak', 'See the recipe'), dokun: dokun),
      ],
    );
    if (foto == null) {
      return Kart(
        dis: const EdgeInsets.fromLTRB(Olcu.kenar, 18, Olcu.kenar, 0),
        child: icerik,
      );
    }
    return Kart(
      dis: const EdgeInsets.fromLTRB(Olcu.kenar, 18, Olcu.kenar, 0),
      ic: EdgeInsets.zero,
      kirp: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            height: 176,
            child: LayoutBuilder(
              builder: (context, c) => Image.asset(
                yemekFoto(r.id),
                fit: BoxFit.cover,
                alignment: fotoHiza(foto, c.maxWidth / 176, 1.31),
                cacheWidth: 1100,
                gaplessPlayback: true,
                excludeFromSemantics: true,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(
              Olcu.kartIci,
              14,
              Olcu.kartIci,
              Olcu.kartIci,
            ),
            child: icerik,
          ),
        ],
      ),
    );
  }
}

class _TarifSatiri extends StatelessWidget {
  final Recipe tarif;
  final String ad;
  final bool kilitli;
  final VoidCallback dokun;
  const _TarifSatiri({
    super.key,
    required this.tarif,
    required this.ad,
    required this.kilitli,
    required this.dokun,
  });
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    return Basilir(
      dokun: dokun,
      gomul: 1,
      etiket:
          '$ad, ${context.m('${tarif.protein}\u00A0g protein', '{0}\u00A0g protein', [tarif.protein])}',
      child: Container(
        constraints: const BoxConstraints(minHeight: 72),
        decoration: const BoxDecoration(
          border: Border(bottom: BorderSide(color: Color(0x12FFECD6))),
        ),
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          children: [
            if (kYemekFoto[tarif.id] case final odak?) ...[
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  yemekFoto(tarif.id),
                  width: 66,
                  height: 66,
                  fit: BoxFit.cover,
                  alignment: fotoHiza(odak, 1, 1.31),
                  cacheHeight: 200,
                  excludeFromSemantics: true,
                ),
              ),
              const SizedBox(width: 12),
            ],
            SizedBox(
              width: 74,
              child: Row(
                textDirection: TextDirection.ltr,
                mainAxisAlignment: context.sagdan
                    ? MainAxisAlignment.end
                    : MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Text('${tarif.protein}', style: dar(40, renk: Renk.toprak)),
                  Text(
                    context.sayi('\u00A0${birimL('g')}'),
                    style: yazi(14, k: 600, renk: Renk.toprak),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(context.sayi(ad), style: yazi(17, k: 620, sat: 1.22)),
                  const SizedBox(height: 3),
                  Text(
                    context.sayi(
                      '${ogunAdi(l, tarif.category)}, ${tarif.minutes}\u00A0${context.m('dk', 'min')}',
                    ),
                    style: ince(14.5),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Simge(
              kilitli ? Cizim.kilit : Cizim.ileri,
              boy: kilitli ? 18 : 20,
              renk: Renk.sonuk,
            ),
          ],
        ),
      ),
    );
  }
}
