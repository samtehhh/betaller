import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/app_provider.dart';
import '../kilit.dart';
import '../parcalar.dart';
import '../tema.dart';
import '../yollar.dart';
import 'boyum_bolum.dart';
import 'boyum_giris.dart';
import 'boyum_grafik.dart';
import 'boyum_hesap.dart';
import 'boyum_rapor.dart';
import 'tur.dart';

/// Boyum: yol grafiği başta, altında hız, tahmin cetveli, 100 kişi, aile ve
/// kendi parçalarıyla ölçümler, fotoğraf, duruş, hafta. Ölç hep elin altında.
class BoyumSayfa extends StatefulWidget {
  const BoyumSayfa({super.key});
  @override
  State<BoyumSayfa> createState() => _BoyumSayfaState();
}

class _BoyumSayfaState extends State<BoyumSayfa> {
  final _k = ScrollController();
  final _y = ValueNotifier<double>(0);

  @override
  void initState() {
    super.initState();
    _k.addListener(() => _y.value = _k.offset);
  }

  @override
  void dispose() {
    _k.dispose();
    _y.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final v = BoyVeri.oku(context.watch<AppProvider>());
    final alt = MediaQuery.viewPaddingOf(context).bottom;
    final olcumVar = v.kayit.isNotEmpty;
    final bolumler = <Widget>[
      if (olcumVar && !v.yetiskin) HizKarti(v),
      if (v.profil != null) AralikBolumu(v),
      if (v.profil != null) YuzKarti(v),
      AileBolumu(v),
      SonOlcumler(v),
      BoyumMozaik(v),
      if (olcumVar)
        Padding(
          padding: const EdgeInsets.fromLTRB(Olcu.kenar, 22, Olcu.kenar, 0),
          child: IkinciDugme(
            context.m('Raporu ailene gönder', 'Send the report to your family'),
            simge: const Simge(Cizim.paylas, boy: 19, kalin: 2.1),
            genis: true,
            yuk: 56,
            punto: 16.5,
            kose: Olcu.dugmeKose,
            dokun: () => aileRaporuAc(context),
          ),
        ),
    ];
    return Stack(
      children: [
        CustomScrollView(
          controller: _k,
          slivers: [
            SliverToBoxAdapter(
              child: KeyedSubtree(
                key: TurYeri.boyumGrafik,
                child: YolGrafik(
                  v: v,
                  aralikAcik: acikMi(context, Ozellik.aralik),
                  gecmisAc: () => gecmisBoylarAc(context),
                  olc: () => olcAc(context),
                ),
              ),
            ),
            SliverList.builder(
              itemCount: bolumler.length,
              itemBuilder: (_, i) => Center(
                heightFactor: 1,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: Olcu.enGenis),
                  child: bolumler[i],
                ),
              ),
            ),
            SliverToBoxAdapter(child: SizedBox(height: Olcu.sekme + alt + 28)),
          ],
        ),
        _Perde(_y),
      ],
    );
  }
}

/// İçerik yukarı kayınca saat ve pil yazısının altına inen perde.
class _Perde extends StatelessWidget {
  final ValueNotifier<double> y;
  const _Perde(this.y);
  @override
  Widget build(BuildContext context) {
    final ust = MediaQuery.viewPaddingOf(context).top;
    return IgnorePointer(
      child: ValueListenableBuilder<double>(
        valueListenable: y,
        builder: (_, v, _) => Opacity(
          opacity: yumusak(v, 8, 70),
          child: Container(
            height: ust + 14,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: const [Renk.zemin, Renk.zemin, Color(0x000F131A)],
                stops: [0, ust / (ust + 14), 1],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
