import 'package:flutter/material.dart';

import '../parcalar.dart';
import '../tema.dart';
import 'durum.dart';
import 'ortak.dart';
import 'sayfa_boy_aile.dart';
import 'sayfa_boy_ayak.dart';
import 'sayfa_boy_direk.dart';
import 'sayfa_boy_gecmis.dart';
import '../../utils/num_format.dart';

/// Boy ve kilo, anne baba, köken, ayakkabı, geçmiş boylar, hayaldeki boy.
Widget boySayfasi(Soru s, BaslangicDurum d) => switch (s) {
  Soru.heightWeight => _boyKilo(d),
  Soru.parents => SoruSayfasi(
    baslik_: d.l.parentsHeight,
    alt: d.l.obParentsSub,
    kayar: false,
    ara: 10,
    child: Sigar(
      enAz: d.ebeveynEksik ? 400 : 330,
      child: AileAleti(d, birim: _birim(d, d.inc, d.incSec)),
    ),
  ),
  Soru.ethnicity => _koken(d),
  Soru.footSize => SoruSayfasi(
    baslik_: d.l.footSizeLabel,
    alt: d.l.obFootSub,
    kayar: false,
    child: Sigar(enAz: 340, child: AyakAleti(d)),
  ),
  Soru.pastHeights => gecmisSayfasi(d),
  _ => _hayal(d),
};

/// İngiliz / metrik; boy sorularının hepsinde aynı yerde.
Widget _birim(BaslangicDurum d, bool inc, ValueChanged<bool> sec) => Parcali(
  secenekler: [d.l.imperialShort, d.l.metricShort],
  secili: inc ? 0 : 1,
  sec: (i) => sec(i == 0),
);

Widget _boyKilo(BaslangicDurum d) => Builder(
  builder: (context) {
    final l = d.l, inc = d.inc, kisa = kisaEkran(context);
    final etiket = yazi(16.5, k: 650, sat: 1.2);
    return SoruSayfasi(
      baslik_: l.heightAndWeight,
      alt: l.obHwSub,
      kayar: false,
      ara: 10,
      child: Sigar(
        enAz: 390,
        child: Column(
          children: [
            Expanded(
              child: BoyAleti(
                deger: inc ? d.boyInc : d.boy,
                enAz: inc ? kBoyInc.$1 : kBoyCm.$1,
                enCok: inc ? kBoyInc.$2 : kBoyCm.$2,
                inc: inc,
                sec: inc ? d.boyIncSec : d.boySec,
                etiket: l.heightLabel,
                kafaKolda: true,
                ustu: (y) => [
                  PositionedDirectional(
                    start: y.yan,
                    end: 0,
                    top: 0,
                    height: 44,
                    child: Row(
                      children: [
                        Expanded(
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            alignment: AlignmentDirectional.centerStart,
                            child: Text(
                              context.sayi(l.heightLabel),
                              style: etiket,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        _birim(d, inc, d.incSec),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: kisa ? 0 : 4),
            Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: double.infinity,
                  child: Text(context.sayi(l.weightLabel), style: etiket),
                ),
                BuyukDeger(
                  '${inc ? d.kiloLb : d.kilo}',
                  birim: inc ? 'lb' : birimL('kg'),
                  punto: kisa ? 52 : 68,
                ),
              ],
            ),
            SizedBox(height: kisa ? 2 : 8),
            TamEn(yuk: kisa ? 68 : 80, child: _KiloCetveli(d)),
          ],
        ),
      ),
    );
  },
);

/// Kilo cetveli. Librede ölçek 60'tan başlar ki yazılı çentikler 140, 150
/// diye gitsin; en küçük kiloda durur.
class _KiloCetveli extends StatefulWidget {
  final BaslangicDurum d;
  const _KiloCetveli(this.d);
  @override
  State<_KiloCetveli> createState() => _KiloCetveliState();
}

class _KiloCetveliState extends State<_KiloCetveli> {
  int _tur = 0;

  @override
  Widget build(BuildContext context) {
    final d = widget.d, inc = d.inc;
    final (enAz, enCok) = inc ? kKiloLb : kKiloKg;
    return SayiCetveli(
      key: ValueKey(_tur),
      etiket: d.l.weightLabel,
      okunan: inc ? '${d.kiloLb} lb' : '${d.kilo} ${birimL('kg')}',
      deger: (inc ? d.kiloLb : d.kilo).toDouble(),
      enAz: (enAz ~/ 10 * 10).toDouble(),
      enCok: enCok.toDouble(),
      adim: 1,
      yaz: (v) => '${v.round()}',
      sec: (v) {
        (inc ? d.kiloLbSec : d.kiloSec)(v.round());
        // Sınırın altına çekilen cetvel sınırda yeniden kurulur.
        if (v < enAz) setState(() => _tur++);
      },
    );
  }
}

Widget _koken(BaslangicDurum d) {
  final l = d.l;
  return SoruSayfasi(
    baslik_: l.whatsYourEthnicity,
    // Anne ya da baba boyu bilinmiyorsa sorunun gerekçesi odur.
    alt: d.ebeveynEksik ? l.obEthnicityWhy : l.obEthnicitySubAll,
    child: Column(
      children: [
        SecenekListesi(
          secenekler: [
            for (final (id, ad) in [
              ('white', l.whiteCaucasian),
              ('black', l.blackAfricanAmerican),
              ('hispanic', l.hispanicLatino),
              ('asian', l.asian),
              ('middle_eastern', l.middleEasternIndigenous),
              ('no_answer', l.dontWantToAnswer),
            ])
              (id: id, ad: ad, alt: null, simge: null),
          ],
          secili: (id) => d.koken == id,
          sec: d.kokenSec,
        ),
        Karsilik(d.kokenKarsiligi),
      ],
    ),
  );
}

Widget _hayal(BaslangicDurum d) => Builder(
  builder: (context) => _hayalSayfasi(
    // Kısa boylu çocuğun hedefi uzaktadır; ölçek küçülür ki ikisi de görünsün.
    d,
    switch (d.boy) {
      < 150 when MediaQuery.sizeOf(context).height < 1000 => 3.5,
      < 160 => 5,
      _ => kisaEkran(context) ? 6 : 8,
    },
  ),
);

Widget _hayalSayfasi(BaslangicDurum d, double cmPx) {
  final l = d.l, inc = d.hayalInc;
  final fark = d.hayalFarki;
  final boy = inc ? d.boy / 2.54 : d.boy.toDouble();
  return SoruSayfasi(
    baslik_: l.whatsYourDreamHeight,
    alt: l.dreamHeightCalcSubtitle,
    kayar: false,
    ara: 10,
    child: Sigar(
      enAz: 340,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: BoyAleti(
              deger: inc ? d.hayalBoyInc : d.hayalBoy,
              enAz: inc ? kHayalInc.$1 : kHayalCm.$1,
              enCok: inc ? kHayalInc.$2 : kHayalCm.$2,
              inc: inc,
              sec: inc ? d.hayalBoyIncSec : d.hayalSec,
              etiket: l.dreamHeightLabel,
              kafa: boy,
              cmPx: cmPx,
              fark: fark == null ? null : '+$fark',
              izler: [(deger: boy, ad: l.disciplineToday)],
              ustu: (_) => [
                PositionedDirectional(
                  end: 0,
                  top: 0,
                  child: _birim(d, inc, d.hayalIncSec),
                ),
              ],
            ),
          ),
          const SizedBox(height: 6),
          Text(
            fark == null ? l.dreamHeightLabel : l.obDreamDelta(fark),
            style: baslik(22),
          ),
          const SizedBox(height: 8),
        ],
      ),
    ),
  );
}
