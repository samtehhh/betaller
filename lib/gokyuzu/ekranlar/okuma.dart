import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';
import '../../utils/localized_data.dart';
import '../kilit.dart';
import '../parcalar.dart';
import '../tema.dart';
import '../yollar.dart';
import 'beslenme_parca.dart';
import 'okuma_depo.dart';
import 'okuma_yazi.dart';

const _turler = ['all', 'science', 'nutrition', 'exercise', 'sleep', 'myths'];

/// Yazıyı açar; kilitliyse Pro sayfası çıkar.
void yaziAc(BuildContext context, Yazi y, {bool yerine = false}) {
  if (!kapidanGec(context, Ozellik.makale)) return;
  final yol = OkumaYazi(yazi: y);
  yerine
      ? Navigator.of(context).pushReplacement(SahneYolu<void>(yap: (_) => yol))
      : sayfaAc<void>(context, yol);
}

/// Yazılar: en üstte sıradaki, altında süzgeçli liste.
class OkumaEkrani extends StatefulWidget {
  const OkumaEkrani({super.key});
  @override
  State<OkumaEkrani> createState() => _OkumaEkraniState();
}

class _OkumaEkraniState extends State<OkumaEkrani> {
  String _tur = 'all';

  @override
  void initState() {
    super.initState();
    Okunan.i.yukle();
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: Okunan.i,
    builder: (context, _) {
      final l = AppLocalizations.of(context)!;
      final hepsi = Yazi.hepsi(context);
      final pro = acikMi(context, Ozellik.makale);
      // Yarım kalan öne geçer, yoksa ilk okunmamış, hepsi bittiyse baştaki.
      final sirada =
          hepsi
              .where((y) => Okunan.i.oran(y.id) > .05 && !Okunan.i.bitti(y.id))
              .firstOrNull ??
          hepsi.where((y) => !Okunan.i.bitti(y.id)).firstOrNull ??
          hepsi.first;
      final okunan = hepsi.where((y) => Okunan.i.bitti(y.id)).length;
      final liste = [
        for (final y in hepsi)
          if (_tur == 'all' ? y.id != sirada.id : y.tur == _tur) y,
      ];
      final yarim =
          Okunan.i.oran(sirada.id) > .05 && !Okunan.i.bitti(sirada.id);

      return AltSayfa(
        ad: context.m('Yazılar', 'Articles'),
        gorsel: 'assets/gokyuzu/ufuk-saha.webp',
        // Fotoğrafın altı koyulaşır, yazı gökyüzünün üstünde değil
        // karanlığın üstünde okunur.
        ufukAlti: Stack(
          clipBehavior: Clip.none,
          children: [
            const Positioned(
              left: -Olcu.kenar,
              right: -Olcu.kenar,
              top: 0,
              bottom: -16,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Color(0x000F131A), Color(0xD90F131A), Renk.zemin],
                    stops: [0, .5, 1],
                  ),
                ),
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 112),
                Text(
                  yarim
                      ? context.m('Yarım kaldı', 'Pick it back up')
                      : okunan == hepsi.length
                      ? context.m('Hepsini okudun', 'You have read them all')
                      : context.m('Sıradaki', 'Up next'),
                  style: yazi(15, k: 620),
                ),
                const SizedBox(height: 4),
                Text(context.sayi(sirada.baslik), style: baslik(31)),
                const SizedBox(height: 8),
                Text(
                  context.sayi(sirada.giris),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: yazi(16.5, sat: 1.4, renk: const Color(0xFFDCD6CB)),
                ),
                const SizedBox(height: 16),
                AnaDugme(
                  yarim
                      ? context.m('Kaldığın yerden oku', 'Keep reading')
                      : context.m(
                          'Oku, ${sirada.dakika}\u00A0dk',
                          'Read, {0}\u00A0min',
                          [sirada.dakika],
                        ),
                  simge: pro
                      ? null
                      : const Simge(Cizim.kilit, boy: 19, renk: Renk.kemik),
                  dokun: () => yaziAc(context, sirada),
                ),
              ],
            ),
          ],
        ),
        dilimler: [
          SliverToBoxAdapter(
            child: YanaSira(
              ust: 12,
              cocuklar: [
                for (final t in _turler)
                  Secenek(
                    localizedEducationCategory(l, t),
                    secili: t == _tur,
                    dokun: () => setState(() => _tur = t),
                  ),
              ],
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(Olcu.kenar, 10, Olcu.kenar, 0),
            sliver: SliverList.builder(
              itemCount: liste.length,
              itemBuilder: (_, i) => _YaziSatiri(
                key: ValueKey(liste[i].id),
                yazi_: liste[i],
                kilitli: !pro,
                cizgi: i > 0,
                dokun: () => yaziAc(context, liste[i]),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(Olcu.kenar, 20, Olcu.kenar, 0),
              child: Text(
                context.m(
                  '${hepsi.length} yazıdan $okunan tanesini okudun.',
                  'You have read {0} of {1}.',
                  [okunan, hepsi.length],
                ),
                style: ince(15),
              ),
            ),
          ),
        ],
      );
    },
  );
}

class _YaziSatiri extends StatelessWidget {
  final Yazi yazi_;
  final bool kilitli, cizgi;
  final VoidCallback dokun;
  const _YaziSatiri({
    super.key,
    required this.yazi_,
    required this.kilitli,
    required this.cizgi,
    required this.dokun,
  });

  @override
  Widget build(BuildContext context) {
    final o = Okunan.i.oran(yazi_.id);
    final bitti = o >= 1;
    final l = AppLocalizations.of(context)!;
    return Basilir(
      dokun: dokun,
      gomul: 1,
      etiket: yazi_.baslik,
      child: Container(
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(color: Color(cizgi ? 0x12FFECD6 : 0x00000000)),
          ),
        ),
        padding: const EdgeInsets.symmetric(vertical: 14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: SizedBox(
                width: 92,
                height: 108,
                child: Image.asset(
                  yazi_.gorsel,
                  fit: BoxFit.cover,
                  alignment: yazi_.hiza,
                  cacheHeight: 340,
                  excludeFromSemantics: true,
                ),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.sayi(yazi_.baslik),
                    style: yazi(
                      17.5,
                      k: 680,
                      sat: 1.2,
                      renk: bitti ? Renk.ikinci : Renk.kemik,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    context.sayi(yazi_.giris),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: ince(14.5),
                  ),
                  const SizedBox(height: 7),
                  Row(
                    children: [
                      if (bitti) ...[
                        const Simge(
                          Cizim.tik,
                          boy: 16,
                          kalin: 2.4,
                          renk: Renk.lila,
                        ),
                        const SizedBox(width: 5),
                      ] else if (kilitli) ...[
                        const Simge(Cizim.kilit, boy: 15, renk: Renk.sonuk),
                        const SizedBox(width: 6),
                      ],
                      Expanded(
                        child: Text(
                          bitti
                              ? context.m('Okudun', 'Read')
                              : o > .05
                              ? context.m(
                                  'Yüzde ${(o * 100).round()} okudun',
                                  '{0}% read',
                                  [(o * 100).round()],
                                )
                              : context.sayi(
                                  '${localizedEducationCategory(l, yazi_.tur)}, ${yazi_.dakika}\u00A0${context.m('dk', 'min')}',
                                ),
                          style: yazi(
                            14,
                            k: 560,
                            renk: bitti ? Renk.lila : Renk.sonuk,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
