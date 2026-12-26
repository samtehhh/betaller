import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../l10n/app_localizations.dart';
import '../../providers/app_provider.dart';
import '../gun.dart';
import '../kilit.dart';
import '../parcalar.dart';
import '../tema.dart';
import 'beslenme_oge.dart';
import 'beslenme_parca.dart';

/// Takviyeler: öğünden gelen ile ihtiyaç arasındaki fark.
class BeslenmeTakviye extends StatelessWidget {
  const BeslenmeTakviye({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final p = context.watch<AppProvider>();
    final pro = acikMi(context, Ozellik.beslenme);
    final hepsi = <(String, String, String, String?)>[
      (
        l.supplementVitaminDName,
        l.supplementVitaminDDose,
        l.supplementVitaminDBenefit,
        'nutrient_vitamin_d',
      ),
      (
        l.supplementZincName,
        l.supplementZincDose,
        l.supplementZincBenefit,
        'nutrient_zinc',
      ),
      (
        l.supplementMagnesiumName,
        l.supplementMagnesiumDose,
        l.supplementMagnesiumBenefit,
        'nutrient_magnesium',
      ),
      (
        l.supplementCalciumName,
        l.supplementCalciumDose,
        l.supplementCalciumBenefit,
        'nutrient_calcium',
      ),
      (
        l.supplementOmega3Name,
        l.supplementOmega3Dose,
        l.supplementOmega3Benefit,
        null,
      ),
      (
        l.supplementCollagenName,
        l.supplementCollagenDose,
        l.supplementCollagenBenefit,
        null,
      ),
    ];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: Olcu.kenar),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.m(
              'Önce tabağına bakıyoruz. Dolu kısım bugünkü öğünlerinden geliyor.',
              'Your plate comes first. The filled part is what today\'s meals give you.',
            ),
            style: ince(16.5),
          ),
          const SizedBox(height: 8),
          for (var i = 0; i < hepsi.length; i++)
            _Takviye(
              veri: hepsi[i],
              kisi: hepsi[i].$4 == null
                  ? null
                  : KisiIhtiyaci.oku(context, p, hepsi[i].$4!),
              acik: pro || i < 2,
              cizgi: i > 0,
            ),
          if (!pro) ...[
            const SizedBox(height: 14),
            AnaDugme(
              context.m('Diğer dördünü aç', 'Unlock the other four'),
              dokun: () => kapidanGec(context, Ozellik.beslenme),
            ),
          ],
        ],
      ),
    );
  }
}

class _Takviye extends StatelessWidget {
  final (String, String, String, String?) veri;
  final KisiIhtiyaci? kisi;
  final bool acik, cizgi;
  const _Takviye({
    required this.veri,
    required this.kisi,
    required this.acik,
    required this.cizgi,
  });

  @override
  Widget build(BuildContext context) {
    final (ad, doz, neden, _) = veri;
    final k = kisi;
    final eksik = k == null ? 0.0 : k.ihtiyac - k.ogunden;
    final tamam = k != null && eksik <= k.ihtiyac * .02;
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 18),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(color: Color(cizgi ? 0x14FFECD6 : 0x00000000)),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Expanded(child: Text(context.sayi(ad), style: baslik(21))),
              const SizedBox(width: 12),
              if (!acik)
                const Simge(Cizim.kilit, boy: 18, renk: Renk.sonuk)
              else
                Text(
                  k == null
                      ? context.sayi(_dozDuz(doz))
                      : tamam
                      ? context.m('Tamam', 'Covered')
                      : context.m(
                          '${binlik(eksik)}\u00A0${k.birim} eksik',
                          '{0}\u00A0{1} short',
                          [binlik(eksik), k.birim],
                        ),
                  style: dar(22, renk: tamam ? Renk.kemik : Renk.toprak),
                ),
            ],
          ),
          if (acik && k != null) ...[
            const SizedBox(height: 18),
            IhtiyacCetveli(ihtiyac: k.ihtiyac, var_: k.ogunden),
          ],
          SizedBox(height: acik && k != null ? 8 : 6),
          Text(
            context.sayi('$neden${virgul(context).length == 1 ? '。' : '.'}'),
            style: ince(15.5),
          ),
        ],
      ),
    );
  }
}

/// "10g + 500mg" → "10 g + 500 mg"
String _dozDuz(String s) => s
    .replaceAllMapped(RegExp(r'(\d)(mg|g|IU)'), (m) => '${m[1]} ${m[2]}')
    .replaceAll(' ', '\u00A0');
