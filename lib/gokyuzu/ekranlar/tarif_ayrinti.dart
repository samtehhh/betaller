import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/recipes.dart';
import '../../l10n/app_localizations.dart';
import '../../providers/app_provider.dart';
import '../../utils/haptics.dart';
import '../eylem.dart';
import '../parcalar.dart';
import '../tema.dart';
import 'beslenme_parca.dart';
import 'tarif.dart';
import 'fotolar.dart';
import '../gun.dart';

/// Hazırlanış metnini tek tek yapılacak adımlara böler.
List<String> tarifAdimlari(String s) => s
    .split(RegExp(r'(?<=[.!?])\s+'))
    .map((e) => e.trim())
    .where((e) => e.isNotEmpty)
    .toList();

/// Uygulama açık kaldıkça hangi malzeme hazır, hangi adım bitti.
class _Hazir {
  final malzeme = <int>{};
  int adim = 0;
}

final _hazir = <String, _Hazir>{};

/// Tarifin kendisi: malzemeler tiklenir, sıradaki adım büyük durur.
class TarifAyrinti extends StatefulWidget {
  final Recipe tarif;
  const TarifAyrinti({super.key, required this.tarif});
  @override
  State<TarifAyrinti> createState() => _TarifAyrintiState();
}

class _TarifAyrintiState extends State<TarifAyrinti> {
  late final _h = _hazir.putIfAbsent(widget.tarif.id, _Hazir.new);

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final r = widget.tarif;
    final m = recipeCopy(context.dilKodu, r.id);
    final hedef = hedefOku(context.watch<AppProvider>()).proteinG;
    final adimlar = tarifAdimlari(m.steps);
    final bitti = _h.adim >= adimlar.length;
    final kalan = m.ingredients.length - _h.malzeme.length;

    return AltSayfa(
      ad: m.name,
      alt: context.sayi(
        '${ogunAdi(l, r.category)}, ${r.minutes}\u00A0${context.m('dk', 'min')}, ${zorlukAdi(l, r.difficulty).toLowerCase()}',
      ),
      gorsel: tarifGorsel(r.id),
      dilimler: [
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: Olcu.kenar),
          sliver: SliverList.list(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Text('${r.protein}', style: dar(96, renk: Renk.toprak)),
                  const SizedBox(width: 9),
                  Flexible(
                    child: Text(
                      context.m('g protein', 'g of protein'),
                      style: yazi(20, k: 650),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              IhtiyacCetveli(ihtiyac: hedef + 0.0, var_: r.protein + 0.0),
              const SizedBox(height: 12),
              Text(
                context.m(
                  'Günlük hedefinin %${(r.protein / hedef * 100).round()} kadarı burada. ${r.calories}\u00A0kcal. ${_bol(context, r)}',
                  '{0}% of your daily goal. {1}\u00A0kcal. {2}',
                  [
                    (r.protein / hedef * 100).round(),
                    r.calories,
                    _bol(context, r),
                  ],
                ),
                style: ince(16),
              ),
            ],
          ),
        ),
        SliverToBoxAdapter(
          child: BolumBasi(
            l.recipesIngredients,
            alt: kalan == 0
                ? context.m('Hepsi hazır.', 'All set.')
                : _h.malzeme.isEmpty
                ? null
                : context.m('$kalan tane kaldı.', '{0} to go.', [kalan]),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(Olcu.kenar, 8, Olcu.kenar, 0),
          sliver: SliverList.list(
            children: [
              for (var i = 0; i < m.ingredients.length; i++)
                Basilir(
                  titre: false,
                  gomul: 1,
                  etiket: m.ingredients[i],
                  secili: _h.malzeme.contains(i),
                  dokun: () {
                    Haptics.select();
                    setState(
                      () => _h.malzeme.contains(i)
                          ? _h.malzeme.remove(i)
                          : _h.malzeme.add(i),
                    );
                  },
                  child: Container(
                    constraints: const BoxConstraints(minHeight: 52),
                    decoration: BoxDecoration(
                      border: Border(
                        top: BorderSide(
                          color: Color(i > 0 ? 0x12FFECD6 : 0x00000000),
                        ),
                      ),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            context.sayi(m.ingredients[i]),
                            style: yazi(
                              18,
                              sat: 1.3,
                              renk: _h.malzeme.contains(i)
                                  ? Renk.sonuk
                                  : Renk.kemik,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Tik(acik: _h.malzeme.contains(i)),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
        SliverToBoxAdapter(child: BolumBasi(l.recipesInstructions)),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(Olcu.kenar, 14, Olcu.kenar, 0),
          sliver: SliverList.list(
            children: [
              for (var i = 0; i < adimlar.length; i++)
                _Adim(
                  no: i + 1,
                  metin: adimlar[i],
                  hal: i < _h.adim ? 0 : (i == _h.adim ? 1 : 2),
                  dokun: () {
                    Haptics.select();
                    // Biten adıma dokunmak oraya geri döndürür.
                    setState(() => _h.adim = i < _h.adim ? i : i + 1);
                  },
                ),
              const SizedBox(height: 10),
              if (bitti) ...[
                Text(
                  context.m(
                    'Bitti, afiyet olsun. ${r.protein}\u00A0g protein tabağında.',
                    'Done, enjoy. That is {0}\u00A0g of protein on your plate.',
                    [r.protein],
                  ),
                  style: yazi(18, k: 620, sat: 1.35),
                ),
                const SizedBox(height: 14),
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: IkinciDugme(
                    context.m('Baştan başla', 'Start over'),
                    dokun: () => setState(() {
                      _h.adim = 0;
                      _h.malzeme.clear();
                    }),
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
      dip: bitti
          ? null
          : AnaDugme(
              _h.adim == adimlar.length - 1
                  ? context.m('Son adım da bitti', 'Last step done')
                  : context.m('${_h.adim + 1}. adım bitti', 'Step {0} done', [
                      _h.adim + 1,
                    ]),
              dokun: () => setState(() => _h.adim++),
            ),
    );
  }

  /// "Protein ve demir bol."
  String _bol(BuildContext c, Recipe r) {
    final a = [
      for (final (i, n) in r.nutrients.indexed)
        i == 0 ? ogeAdi(c, n) : _orta(c, ogeAdi(c, n)),
    ];
    final son = a.removeLast();
    final ve = c.m(' ve ', ' and ');
    final hepsi = a.isEmpty ? son : '${a.join(virgul(c))}$ve$son';
    return c.m('$hepsi bol.', 'Rich in {0}.', [_orta(c, hepsi)]);
  }

  String _orta(BuildContext c, String s) {
    if (s.startsWith('D ') || s.startsWith('Omega') || s.startsWith('Vit')) {
      return s;
    }
    // Almancada ad cümle içinde de büyük harfle başlar.
    if (Localizations.localeOf(c).languageCode == 'de') return s;
    return kucukBas(s, c);
  }
}

class _Adim extends StatelessWidget {
  final int no;
  final String metin;

  /// 0 bitti, 1 sıradaki, 2 bekliyor
  final int hal;
  final VoidCallback dokun;
  const _Adim({
    required this.no,
    required this.metin,
    required this.hal,
    required this.dokun,
  });
  @override
  Widget build(BuildContext context) {
    final renk = hal == 0
        ? Renk.sonuk
        : hal == 1
        ? Renk.kemik
        : Renk.ikinci;
    return Basilir(
      dokun: dokun,
      titre: false,
      gomul: 1,
      etiket: '$no. $metin',
      secili: hal == 0,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 22),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 46,
              child: hal == 0
                  ? const Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: Padding(
                        padding: EdgeInsets.only(top: 2),
                        child: Tik(acik: true),
                      ),
                    )
                  : Text('$no', style: dar(40, renk: renk)),
            ),
            Expanded(
              child: Text(
                context.sayi(metin),
                style: yazi(20, k: hal == 1 ? 560 : 400, renk: renk, sat: 1.42),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
