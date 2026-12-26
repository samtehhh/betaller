import 'package:flutter/material.dart';

import '../parcalar.dart';
import '../tema.dart';
import 'beslenme_besin.dart';
import 'beslenme_oge.dart';
import 'beslenme_ogun.dart';
import 'beslenme_takviye.dart';

/// Beslenme rehberi: öğünler, besin ögeleri, besin tablosu, takviyeler.
class BeslenmeEkrani extends StatefulWidget {
  /// 0 öğünler, 1 besin ögeleri, 2 besinler, 3 takviyeler.
  final int bolum;
  const BeslenmeEkrani({super.key, this.bolum = 0});

  @override
  State<BeslenmeEkrani> createState() => _BeslenmeEkraniState();
}

class _BeslenmeEkraniState extends State<BeslenmeEkrani> {
  late int _b = widget.bolum.clamp(0, 3);
  final _kaydir = ScrollController();

  @override
  void dispose() {
    _kaydir.dispose();
    super.dispose();
  }

  void _sec(int i) {
    FocusManager.instance.primaryFocus?.unfocus();
    if (_kaydir.hasClients && _kaydir.offset > 0) _kaydir.jumpTo(0);
    setState(() => _b = i);
  }

  @override
  Widget build(BuildContext context) => AltSayfa(
    ad: context.m('Beslenme', 'Food'),
    kaydir: _kaydir,
    gorsel: _b == 0
        ? 'assets/gokyuzu/ufuk-yemek.webp'
        : 'assets/gokyuzu/ufuk-sahan.webp',
    ufukAlti: Align(
      alignment: AlignmentDirectional.centerStart,
      child: FittedBox(
        fit: BoxFit.scaleDown,
        alignment: AlignmentDirectional.centerStart,
        child: Parcali(
          secenekler: [
            context.m('Öğünler', 'Meals'),
            context.m('İhtiyaç', 'Needs'),
            context.m('Besinler', 'Foods'),
            context.m('Takviye', 'Extras'),
          ],
          secili: _b,
          sec: _sec,
        ),
      ),
    ),
    dilimler: switch (_b) {
      0 => const [SliverToBoxAdapter(child: BeslenmeOgun())],
      1 => const [SliverToBoxAdapter(child: BeslenmeOge())],
      2 => const [BeslenmeBesin()],
      _ => const [SliverToBoxAdapter(child: BeslenmeTakviye())],
    },
  );
}
