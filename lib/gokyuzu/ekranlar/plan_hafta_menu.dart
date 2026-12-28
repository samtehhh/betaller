import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../l10n/app_localizations.dart';
import '../../providers/app_provider.dart';
import '../../utils/saat.dart';
import '../../widgets/plan_widgets.dart'
    show amountLabel, foodLabel, mealSlotLabel;
import '../eylem.dart';
import '../gun.dart';
import '../kilit.dart';
import '../parcalar.dart';
import '../tema.dart';
import 'plan_beslenme.dart';
import 'plan_parca.dart';
import 'ben_yazi.dart';

/// Haftanın menüsü: hafta ve gün seçilir, o günün öğünleri altta durur.
class HaftaMenuEkrani extends StatefulWidget {
  const HaftaMenuEkrani({super.key});
  @override
  State<HaftaMenuEkrani> createState() => _HaftaMenuEkraniState();
}

class _HaftaMenuEkraniState extends State<HaftaMenuEkrani> {
  final DateTime _simdi = DateTime.now();
  int _hafta = 0;
  late int _gun = _simdi.weekday - 1;

  DateTime get _tarih => DateTime(
    _simdi.year,
    _simdi.month,
    _simdi.day - _simdi.weekday + 1 + _hafta * 7 + _gun,
  );

  bool _bugunMu(int hafta, int gun) => hafta == 0 && gun == _simdi.weekday - 1;

  /// Ücretsizde yalnız bugünün menüsü açık.
  void _sec(int hafta, int gun) {
    if (!_bugunMu(hafta, gun) && !kapidanGec(context, Ozellik.beslenme)) {
      return;
    }
    setState(() {
      _hafta = hafta;
      _gun = gun;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final p = context.watch<AppProvider>();
    final acik = acikMi(context, Ozellik.beslenme);
    final bugunAcik = acikMi(context, Ozellik.bugunOgun);
    final m = gunMenusu(context, p, _tarih);
    final t = hedefOku(p);
    return AltSayfa(
      ad: context.m('Haftanın menüsü', 'The week\'s menu'),
      alt: context.m(
        'Öğün saatlerin ve ${t.proteinG}\u00A0g proteinine göre',
        'Around your meal times and {0}\u00A0g of protein',
        [t.proteinG],
      ),
      gorsel: 'assets/gokyuzu/ufuk-tabak.webp',
      dilimler: [
        dilim(
          Padding(
            padding: const EdgeInsets.fromLTRB(Olcu.kenar, 4, Olcu.kenar, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Parcali(
                  genis: true,
                  secenekler: [
                    context.m('Bu hafta', 'This week'),
                    context.m('Gelecek hafta', 'Next week'),
                  ],
                  secili: _hafta,
                  sec: (h) => _sec(h, _gun),
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    for (var i = 0; i < 7; i++)
                      Expanded(
                        child: Basilir(
                          dokun: () => _sec(_hafta, i),
                          secili: i == _gun,
                          etiket: haftaGunu(context, i + 1),
                          child: _GunSec(
                            ad: gunKisa(context, i + 1),
                            sayi: DateTime(
                              _simdi.year,
                              _simdi.month,
                              _simdi.day - _simdi.weekday + 1 + _hafta * 7 + i,
                            ).day,
                            secili: i == _gun,
                            bugun: _bugunMu(_hafta, i),
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ),
        dilim(
          AnimatedSwitcher(
            duration: Hareket.kisa,
            layoutBuilder: (a, b) =>
                Stack(alignment: Alignment.topCenter, children: [...b, ?a]),
            child: Padding(
              key: ValueKey(_tarih),
              padding: const EdgeInsets.fromLTRB(Olcu.kenar, 22, Olcu.kenar, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    gunAyHafta(context, _tarih).ilkBuyuk(context),
                    style: baslik(24),
                  ),
                  if (acik || bugunAcik) ...[
                    const SizedBox(height: 4),
                    Text(
                      context.m(
                        'Toplam ${m.protein.round()}\u00A0g protein, ${binlik(context, m.calcium)}\u00A0mg kalsiyum, ${binlik(context, m.kcal)}\u00A0kcal',
                        '{0}\u00A0g protein, {1}\u00A0mg calcium, {2}\u00A0kcal in total',
                        [
                          m.protein.round(),
                          binlik(context, m.calcium),
                          binlik(context, m.kcal),
                        ],
                      ),
                      style: ince(15.5),
                    ),
                  ],
                  for (final (i, x) in m.meals.indexed)
                    Container(
                      margin: EdgeInsets.only(top: i == 0 ? 16 : 0),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      decoration: const BoxDecoration(
                        border: Border(
                          top: BorderSide(color: Color(0x17FFECD6)),
                        ),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            width: 66,
                            child: Text(
                              saatGosterMetin(x.time),
                              style: dar(21, g: 74, sat: 1.2),
                            ),
                          ),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        context.sayi(mealSlotLabel(l, x.slot)),
                                        style: yazi(18, k: 700, sat: 1.25),
                                      ),
                                    ),
                                    if (i > 0 && !bugunAcik)
                                      const Simge(
                                        Cizim.kilit,
                                        boy: 18,
                                        renk: Renk.sonuk,
                                      )
                                    else
                                      Text(
                                        context.m(
                                          '${x.protein.round()}\u00A0g protein',
                                          '{0}\u00A0g protein',
                                          [x.protein.round()],
                                        ),
                                        style: ince(14.5),
                                      ),
                                  ],
                                ),
                                const SizedBox(height: 5),
                                for (final y
                                    in i > 0 && !bugunAcik
                                        ? const <Never>[]
                                        : x.items)
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 3,
                                    ),
                                    child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Expanded(
                                          child: Text(
                                            context.sayi(
                                              foodLabel(l, y.food.id),
                                            ),
                                            style: yazi(16, k: 520, sat: 1.25),
                                          ),
                                        ),
                                        const SizedBox(width: 10),
                                        Text(
                                          context.sayi(
                                            amountLabel(
                                              l,
                                              y,
                                            ).replaceAll(' ', '\u00A0'),
                                          ),
                                          style: yazi(
                                            15.5,
                                            k: 620,
                                            renk: Renk.ikinci,
                                            sat: 1.25,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  if (!acik)
                    ProSatiri(
                      bugunAcik
                          ? context.m(
                              'Haftanın öteki günleri Pro\'da',
                              'The other days of the week are part of Pro',
                            )
                          : context.m(
                              'Bütün öğünler ve gramları Pro\'da',
                              'Every meal with its amounts is in Pro',
                            ),
                      dokun: () => kapidanGec(context, Ozellik.beslenme),
                    ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _GunSec extends StatelessWidget {
  final String ad;
  final int sayi;
  final bool secili, bugun;
  const _GunSec({
    required this.ad,
    required this.sayi,
    required this.secili,
    required this.bugun,
  });

  @override
  Widget build(BuildContext context) => AnimatedContainer(
    duration: Hareket.kisa,
    height: 62,
    margin: const EdgeInsets.symmetric(horizontal: 2),
    decoration: BoxDecoration(
      color: secili ? Renk.kemik : const Color(0x00F3ECE0),
      borderRadius: BorderRadius.circular(12),
    ),
    child: FittedBox(
      fit: BoxFit.scaleDown,
      child: Column(
        children: [
          Text(
            context.sayi(ad),
            style: yazi(
              13.5,
              k: 600,
              sat: 1.1,
              renk: secili
                  ? Renk.murekkep
                  : bugun
                  ? Renk.lila
                  : Renk.ikinci,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '$sayi',
            style: dar(
              21,
              g: 74,
              renk: secili
                  ? Renk.murekkep
                  : bugun
                  ? Renk.lila
                  : Renk.kemik,
            ),
          ),
        ],
      ),
    ),
  );
}
