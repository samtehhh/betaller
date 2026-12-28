import 'package:flutter/material.dart';

import '../../models/routine.dart';
import '../../utils/daily_targets.dart';
import '../kilit.dart';
import '../parcalar.dart';
import '../tema.dart';
import '../yollar.dart';
import 'hareket_ortak.dart';

class KaroBilgi {
  final Routine hareket;
  final String ad;
  final MoveDose? doz;
  final bool bugun;
  const KaroBilgi({
    required this.hareket,
    required this.ad,
    required this.doz,
    required this.bugun,
  });
}

const _ara = 10.0;

/// Hareketleri görseline göre üç boyda satırlara dizer: videolular dikey,
/// fotoğraflılar yatay, görselsizler gök üstünde yalnız adıyla. Tek kalan
/// bütün satırı kaplar.
List<Widget> karoSatirlari(List<KaroBilgi> l) {
  final satir = <Widget>[];
  for (final tur in const [KapakTuru.video, KapakTuru.ikiKare, KapakTuru.yok]) {
    final h = [
      for (final b in l)
        if (_boy(b.hareket.id) == tur) b,
    ];
    final tek = h.length.isOdd;
    if (tek) satir.add(_Satir([h.first], tur));
    for (var i = tek ? 1 : 0; i < h.length; i += 2) {
      satir.add(_Satir([h[i], h[i + 1]], tur));
    }
  }
  return satir;
}

/// Tek fotoğraf da iki kareyle aynı yatay boyda durur.
KapakTuru _boy(String id) {
  final t = kapakTuru(id);
  return t == KapakTuru.foto ? KapakTuru.ikiKare : t;
}

class _Satir extends StatelessWidget {
  final List<KaroBilgi> l;
  final KapakTuru tur;
  const _Satir(this.l, this.tur);

  @override
  Widget build(BuildContext context) {
    final buyut = MediaQuery.textScalerOf(context).scale(1).clamp(1.0, 1.3);
    final boy = switch (tur) {
      KapakTuru.video => 232.0,
      KapakTuru.ikiKare || KapakTuru.foto => l.length == 1 ? 200.0 : 148.0,
      KapakTuru.yok => 104.0 * buyut,
    };
    return Padding(
      padding: const EdgeInsets.fromLTRB(Olcu.kenar, 12, Olcu.kenar, 0),
      child: SizedBox(
        height: boy,
        child: Row(
          children: [
            for (var i = 0; i < l.length; i++) ...[
              if (i > 0) const SizedBox(width: _ara),
              Expanded(child: HareketKarosu(l[i], genis: l.length == 1)),
            ],
          ],
        ),
      ),
    );
  }
}

/// Tek hareket: kapağı, adı, dozu; bugünün planındaysa mor çizgi, bittiyse
/// tik.
class HareketKarosu extends StatelessWidget {
  final KaroBilgi b;
  final bool genis;

  /// Bugünün şeridinde mor işaret gereksiz: hepsi bugünün.
  final bool isaret;
  const HareketKarosu(
    this.b, {
    super.key,
    this.genis = false,
    this.isaret = true,
  });

  @override
  Widget build(BuildContext context) {
    final r = b.hareket;
    final tur = kapakTuru(r.id);
    final bitti = r.completed;
    return Basilir(
      gomul: 1,
      etiket: '${b.ad}${bitti ? context.m(', bitti', ', done') : ''}',
      dokun: () => hareketAc(context, r, doz: b.bugun ? b.doz : null),
      child: ExcludeSemantics(
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Stack(
            fit: StackFit.expand,
            children: [
              if (tur == KapakTuru.yok)
                _GokParcasi(r)
              else ...[
                const ColoredBox(color: Renk.yuz),
                HareketKapagi(r.id),
              ],
              if (tur != KapakTuru.yok)
                const DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Color(0x000F131A),
                        Color(0x000F131A),
                        Color(0xB30F131A),
                        Color(0xF20F131A),
                      ],
                      stops: [0, .36, .72, 1],
                    ),
                  ),
                ),
              const CustomPaint(
                painter: YuzeyBoya(
                  renkler: [Color(0x00000000), Color(0x00000000)],
                  duraklar: null,
                  kose: 16,
                  isik: .22,
                  golge: 0,
                  altKoyu: .3,
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 10, 12, 11),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Flexible(
                      child: SiganYazi(
                        b.ad,
                        tur == KapakTuru.yok
                            ? dar(genis ? 27 : 23, g: 72, sat: 1.04)
                            : yazi(genis ? 21 : 17, k: 760, g: 82, sat: 1.1),
                        satir: 3,
                      ),
                    ),
                    if (b.doz != null &&
                        acikMi(context, Ozellik.antrenman)) ...[
                      const SizedBox(height: 4),
                      Text(
                        context.sayi(dozKisa(context, b.doz!)),
                        maxLines: 1,
                        style: yazi(
                          14,
                          k: 560,
                          renk: const Color(0xFFD6D1C7),
                          sat: 1.1,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              if (isaret && b.bugun && !bitti)
                PositionedDirectional(
                  start: 0,
                  top: 14,
                  child: Container(
                    width: 4,
                    height: 26,
                    decoration: const BoxDecoration(
                      color: Renk.mor2,
                      borderRadius: BorderRadiusDirectional.horizontal(
                        end: Radius.circular(3),
                      ),
                    ),
                  ),
                ),
              if (!bitti && !acikMi(context, Ozellik.antrenman))
                const PositionedDirectional(
                  end: 8,
                  top: 8,
                  child: KilitRozeti(),
                ),
              if (bitti)
                const PositionedDirectional(
                  end: 9,
                  top: 9,
                  child: Tik(acik: true),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Görselsiz hareketin zemini: göğün bir parçası, kenarında boyalı direk.
class _GokParcasi extends StatelessWidget {
  final Routine r;
  const _GokParcasi(this.r);

  @override
  Widget build(BuildContext context) {
    final n = r.id.codeUnits.fold(0, (a, b) => a + b);
    return Stack(
      fit: StackFit.expand,
      children: [
        Image.asset(
          const [
            'assets/gokyuzu/levha-ikindi.webp',
            'assets/gokyuzu/levha-sabah.webp',
            'assets/gokyuzu/aksam-gok.webp',
          ][n % 3],
          fit: BoxFit.cover,
          alignment: Alignment((n % 5 - 2) / 2, -.6 + (n % 4) * .22),
          cacheWidth: 480,
          excludeFromSemantics: true,
        ),
        const ColoredBox(color: Color(0x660F131A)),
        PositionedDirectional(
          end: 0,
          top: 0,
          bottom: 0,
          width: 9,
          child: Image.asset(
            'assets/gokyuzu/direk-ince.webp',
            fit: BoxFit.cover,
            alignment: Alignment(0, (n % 7 - 3) / 3),
            cacheWidth: 40,
            excludeFromSemantics: true,
          ),
        ),
      ],
    );
  }
}

/// Bugünün hareketleri, yana kayan uzun kapaklar.
class BugunSeridi extends StatelessWidget {
  final List<KaroBilgi> l;
  const BugunSeridi(this.l, {super.key});

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: 14),
    child: SizedBox(
      height: 262,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: Olcu.kenar),
        itemCount: l.length,
        separatorBuilder: (_, _) => const SizedBox(width: _ara),
        itemBuilder: (_, i) =>
            SizedBox(width: 158, child: HareketKarosu(l[i], isaret: false)),
      ),
    ),
  );
}
