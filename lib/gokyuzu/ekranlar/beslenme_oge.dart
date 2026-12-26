import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/app_provider.dart';
import '../../utils/nutrition_data.dart';
import '../eylem.dart';
import '../kilit.dart';
import '../parcalar.dart';
import '../tema.dart';
import '../yollar.dart';
import 'beslenme_parca.dart';
import '../../utils/num_format.dart';

/// Kişinin hedefinde sayısı olan ögeler: ihtiyaç, bugünkü öğünlerin verdiği
/// ve birim. Olmayanlar yaş tablosundan okunur.
class KisiIhtiyaci {
  final double ihtiyac, ogunden;
  final String birim;
  const KisiIhtiyaci(this.ihtiyac, this.ogunden, this.birim);

  static KisiIhtiyaci? oku(BuildContext c, AppProvider p, String id) {
    final h = hedefOku(p);
    final m = bugunMenu(c, p);
    return switch (id) {
      'nutrient_calcium' => KisiIhtiyaci(
        h.calciumMg + 0.0,
        m.calcium,
        birimL('mg'),
      ),
      'nutrient_protein' => KisiIhtiyaci(
        h.proteinG + 0.0,
        m.protein,
        birimL('g'),
      ),
      'nutrient_zinc' => KisiIhtiyaci(h.zincMg + 0.0, m.zinc, birimL('mg')),
      'nutrient_vitamin_d' => KisiIhtiyaci(
        h.vitaminDIu + 0.0,
        m.vitaminD,
        birimL('IU'),
      ),
      'nutrient_magnesium' => KisiIhtiyaci(
        h.magnesiumMg + 0.0,
        m.magnesium,
        birimL('mg'),
      ),
      _ => null,
    };
  }
}

const _yaslar = ['6-8', '9-13', '14-18', '19-25'];

String _yasDilimi(int yas) => yas <= 8
    ? _yaslar[0]
    : yas <= 13
    ? _yaslar[1]
    : yas <= 18
    ? _yaslar[2]
    : _yaslar[3];

/// "700-900 mcg RAE" → ("700-900", "mcg", 800)
(String, String, double) _ayir(String s) {
  final t = s.replaceAll(' RAE', '').trim();
  final k = t.lastIndexOf(' ');
  final sayi = t.substring(0, k), birim = t.substring(k + 1);
  final u = sayi.split('-').map(miktarSayi).toList();
  return (
    miktarDili(sayi),
    birimL(birim),
    u.reduce((a, b) => a + b) / u.length,
  );
}

/// Büyümede işi olan dokuz besin ögesi; aynı anda biri açık durur.
class BeslenmeOge extends StatefulWidget {
  const BeslenmeOge({super.key});
  @override
  State<BeslenmeOge> createState() => _BeslenmeOgeState();
}

class _BeslenmeOgeState extends State<BeslenmeOge> {
  int _i = 0;

  @override
  Widget build(BuildContext context) {
    final p = context.watch<AppProvider>();
    final pro = acikMi(context, Ozellik.beslenme);
    final hepsi = getGrowthNutrients(context.dilKodu);
    final o = hepsi[_i];
    final acik = pro || _i < 2;
    final id = o['id'] as String;
    final tablo = o['dailyNeedByAge'] as Map;
    final dilimi = _yasDilimi(profilOku(p).age);
    final (tSayi, tBirim, tOrta) = _ayir('${tablo[dilimi]}');
    final kisi = KisiIhtiyaci.oku(context, p, id);
    final ihtiyac = kisi?.ihtiyac ?? tOrta;
    final birim = kisi?.birim ?? tBirim;
    final sayi = kisi == null ? tSayi : binlik(ihtiyac);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        YanaSira(
          ust: 2,
          cocuklar: [
            for (var k = 0; k < hepsi.length; k++)
              Secenek(
                hepsi[k]['name'] as String,
                secili: k == _i,
                simge: pro || k < 2
                    ? null
                    : Simge(
                        Cizim.kilit,
                        boy: 15,
                        renk: k == _i ? Renk.murekkep : Renk.sonuk,
                      ),
                dokun: () => setState(() => _i = k),
              ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(Olcu.kenar, 26, Olcu.kenar, 0),
          child: Column(
            key: ValueKey(_i),
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              FittedBox(
                fit: BoxFit.scaleDown,
                alignment: AlignmentDirectional.centerStart,
                child: Row(
                  textDirection: TextDirection.ltr,
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Text(context.sayi(sayi), style: dar(84, sat: 1)),
                    const SizedBox(width: 8),
                    Text(context.sayi(birim), style: yazi(24, k: 700)),
                  ],
                ),
              ),
              Text(
                context.m(
                  'Günde bu kadar ${_kucuk(o['name'] as String)} lazım.',
                  'You need this much {0} a day.',
                  [_kucuk(o['name'] as String)],
                ),
                style: yazi(17, k: 600, sat: 1.3),
              ),
              if (kisi != null && acik) ...[
                const SizedBox(height: 22),
                IhtiyacCetveli(ihtiyac: ihtiyac, var_: kisi.ogunden),
                const SizedBox(height: 10),
                Text(
                  kisi.ogunden >= ihtiyac * .98
                      ? context.m(
                          'Bugünkü öğünlerin ${binlik(kisi.ogunden)}\u00A0$birim veriyor. Tamam.',
                          'Today\'s meals give you {0}\u00A0{1}. Covered.',
                          [binlik(kisi.ogunden), birim],
                        )
                      : context.m(
                          'Bugünkü öğünlerin ${binlik(kisi.ogunden)}\u00A0$birim veriyor, ${binlik(ihtiyac - kisi.ogunden)}\u00A0$birim eksik.',
                          'Today\'s meals give you {0}\u00A0{1}, {2}\u00A0{1} short.',
                          [
                            binlik(kisi.ogunden),
                            birim,
                            binlik(ihtiyac - kisi.ogunden),
                          ],
                        ),
                  style: ince(15.5),
                ),
              ],
              if (!acik) ...[const SizedBox(height: 18), _rol(o)],
            ],
          ),
        ),
        if (acik) ...[
          BolumBasi(
            context.m('Nerede var', 'Where to get it'),
            alt: context.m(
              'Çizginin sonu günlük ihtiyacın.',
              'The end of the line is your daily need.',
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(Olcu.kenar, 8, Olcu.kenar, 0),
            child: Column(
              key: ValueKey('b$_i'),
              children: [
                for (final b in _sirali(o['topFoods'] as List))
                  _Besin(
                    ad: b['name'] as String,
                    miktar: b['amount'] as String,
                    ihtiyac: ihtiyac,
                  ),
              ],
            ),
          ),
          if (kisi == null) ...[
            BolumBasi(context.m('Yaşa göre', 'By age')),
            Padding(
              padding: const EdgeInsets.fromLTRB(Olcu.kenar, 14, Olcu.kenar, 0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (final y in _yaslar)
                    Expanded(
                      child: _Yas(
                        yas: y,
                        miktar: _ayir('${tablo[y]}'),
                        ben: y == dilimi,
                      ),
                    ),
                ],
              ),
            ),
          ],
          BolumBasi(context.m('Büyürken işi ne', 'What it does')),
          Padding(
            padding: const EdgeInsets.fromLTRB(Olcu.kenar, 10, Olcu.kenar, 0),
            child: _rol(o),
          ),
          if (id == 'nutrient_protein')
            Padding(
              padding: const EdgeInsets.fromLTRB(Olcu.kenar, 18, Olcu.kenar, 0),
              child: Satir(
                ad: context.m('Tarifler', 'Recipes'),
                deger: context.m('32 tarif', '32 recipes'),
                ok: true,
                cizgi: true,
                dokun: () => tarifAc(context),
              ),
            ),
        ] else
          Padding(
            padding: const EdgeInsets.fromLTRB(Olcu.kenar, 22, Olcu.kenar, 0),
            child: AnaDugme(
              context.m(
                'Hangi yemekte olduğunu gör',
                'See which foods have it',
              ),
              dokun: () => kapidanGec(context, Ozellik.beslenme),
            ),
          ),
      ],
    );
  }

  Widget _rol(Map o) => Text(
    context.sayi(duzTire(o['role'] as String)),
    style: yazi(16.5, renk: const Color(0xFFDCD6CB), sat: 1.5),
  );

  String _kucuk(String s) {
    // "D Vitamini", "A Vitamini", "L-Arjinin" gibi harfle başlayanlar kalır.
    if (s.length < 2 || s[1] == ' ' || s[1] == '-') return s;
    if (!context.turkce && s.startsWith('Vitamin')) return s;
    return adKucuk(context, s);
  }

  List _sirali(List l) => [...l]
    ..sort(
      (a, b) => miktarSayi(
        b['amount'] as String,
      ).compareTo(miktarSayi(a['amount'] as String)),
    );
}

class _Besin extends StatelessWidget {
  final String ad, miktar;
  final double ihtiyac;
  const _Besin({required this.ad, required this.miktar, required this.ihtiyac});
  @override
  Widget build(BuildContext context) {
    final k = ad.indexOf(' (');
    final b = k < 0 ? ad : ad.substring(0, k);
    final olcu = k < 0 ? '' : ad.substring(k + 2, ad.length - 1);
    return Padding(
      padding: const EdgeInsets.only(top: 14),
      child: MergeSemantics(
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
                        context.sayi(b),
                        style: yazi(16.5, k: 600, sat: 1.25),
                      ),
                      if (olcu.isNotEmpty)
                        Text(
                          context.sayi(olcu.replaceAll(' / ', ', ')),
                          style: ince(14, Renk.sonuk),
                        ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  context.sayi(miktarDili(miktar.replaceAll('~', ''))),
                  style: dar(24),
                ),
              ],
            ),
            const SizedBox(height: 8),
            OranCizgi(miktarSayi(miktar) / ihtiyac),
          ],
        ),
      ),
    );
  }
}

class _Yas extends StatelessWidget {
  final String yas;
  final (String, String, double) miktar;
  final bool ben;
  const _Yas({required this.yas, required this.miktar, required this.ben});
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsetsDirectional.only(end: 10),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 3,
          color: ben ? Renk.mor2 : Renk.kemik.withValues(alpha: .18),
        ),
        const SizedBox(height: 9),
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: AlignmentDirectional.centerStart,
          child: Text(
            context.sayi(miktar.$1),
            style: dar(25, renk: ben ? Renk.kemik : Renk.ikinci),
          ),
        ),
        Text(context.sayi(miktar.$2), style: ince(13.5)),
        const SizedBox(height: 3),
        Text(
          context.m('$yas yaş', 'age {0}', [yas]),
          maxLines: 1,
          style: yazi(
            13.5,
            k: ben ? 700 : 400,
            renk: ben ? Renk.kemik : Renk.sonuk,
          ),
        ),
      ],
    ),
  );
}
