import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../providers/app_provider.dart';
import '../../utils/num_format.dart';
import '../gun.dart';
import '../kilit.dart';
import '../parcalar.dart';
import '../tema.dart';
import '../yollar.dart';
import 'boyum_bolum.dart' show bosluksuz;
import 'boyum_grafik.dart';
import 'boyum_hesap.dart';
import 'olc_direk.dart';

/// Aileye gidecek rapor: önce kendisi görülür, sonra gönderilir.
void aileRaporuAc(BuildContext context) {
  if (!kapidanGec(context, Ozellik.aileRaporu)) return;
  sayfaAc<void>(context, const AileRaporuEkrani());
}

class AileRaporuEkrani extends StatefulWidget {
  const AileRaporuEkrani({super.key});
  @override
  State<AileRaporuEkrani> createState() => _AileRaporuEkraniState();
}

class _AileRaporuEkraniState extends State<AileRaporuEkrani> {
  final _kagit = GlobalKey();
  final _dugme = GlobalKey();
  bool _suruyor = false;

  Future<void> _gonder() async {
    if (_suruyor) return;
    setState(() => _suruyor = true);
    final hata = context.m(
      'Rapor hazırlanamadı, bir daha dene',
      'The report could not be made, try again',
    );
    try {
      final b =
          _kagit.currentContext!.findRenderObject()! as RenderRepaintBoundary;
      final kutu = _dugme.currentContext?.findRenderObject() as RenderBox?;
      final yer = kutu == null
          ? null
          : kutu.localToGlobal(Offset.zero) & kutu.size;
      final im = await b.toImage(pixelRatio: 3);
      final d = await im.toByteData(format: ui.ImageByteFormat.png);
      im.dispose();
      final kls = await getTemporaryDirectory();
      final f = File('${kls.path}/boy-raporu.png');
      await f.writeAsBytes(d!.buffer.asUint8List(), flush: true);
      await SharePlus.instance.share(
        ShareParams(
          files: [XFile(f.path, mimeType: 'image/png')],
          sharePositionOrigin: yer,
        ),
      );
    } catch (e) {
      debugPrint('Aile raporu: $e');
      if (mounted) haberVer(context, hata);
    }
    if (mounted) setState(() => _suruyor = false);
  }

  @override
  Widget build(BuildContext context) {
    final v = BoyVeri.oku(context.watch<AppProvider>());
    return AltSayfa(
      ad: context.m('Aile raporu', 'Family report'),
      dilimler: [
        SliverToBoxAdapter(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 6, 20, 16),
                child: DecoratedBox(
                  decoration: const BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        color: Color(0x73000000),
                        blurRadius: 26,
                        offset: Offset(-3, 12),
                      ),
                    ],
                  ),
                  child: FittedBox(
                    child: RepaintBoundary(key: _kagit, child: RaporKagidi(v)),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
      dip: AnaDugme(
        key: _dugme,
        _suruyor
            ? context.m('Hazırlanıyor', 'Preparing')
            : context.m('Gönder', 'Send'),
        simge: const Simge(
          Cizim.paylas,
          boy: 20,
          kalin: 2.2,
          renk: Colors.white,
        ),
        dokun: _suruyor ? null : _gonder,
      ),
    );
  }
}

/// Raporun kendisi: 393 birim eninde, telefon yazı boyundan etkilenmez.
class RaporKagidi extends StatelessWidget {
  final BoyVeri v;
  const RaporKagidi(this.v, {super.key});

  static const _ust = 416.0;

  @override
  Widget build(BuildContext context) {
    final u = v.p.units;
    String sayi(double x) => u.imperialHeight ? u.formatHeight(x) : x.fixedL(1);
    String cm(double x) => bosluksuz(u.formatHeightAmount(x));
    final adi = (v.profil?.name ?? '').trim();
    final ad = adi.isEmpty || adi == 'User'
        ? context.m('Boy raporu', 'Height report')
        : adi;
    final ilk = v.kayit.firstOrNull;
    final f = v.p.totalGrowth;
    final yas = yasYaz(context, v.yas);
    final uzadi = ilk == null || v.kayit.length < 2 || f < .05
        ? yas
        : context.m(
            '$yas. ${aydanBeri(context, ilk.$1)} ${cm(f)} uzadı',
            '{0}. {1} taller {2}',
            [yas, cm(f), kucukBas(aydanBeri(context, ilk.$1))],
          );
    final kim = v.yetiskin
        ? context.m(
            v.erkek ? 'yetişkin erkek' : 'yetişkin kadın',
            v.erkek ? 'adult men' : 'adult women',
          )
        : context.m(
            v.erkek ? 'yaşıtı erkek' : 'yaşıtı kız',
            v.erkek ? 'boys the same age' : 'girls the same age',
          );
    final h = v.hiz;
    final satir = <(String, String)>[
      if (h != null && h >= .05 && !v.yetiskin)
        (
          v.hizi!.yaz(v.p.units),
          context.m(
            'bir yılda uzadığı, $kim${v.erkek ? 'ler' : 'lar'} ${cm(v.tipik)}',
            'grown per year, {0} grow {1}',
            [kim, cm(v.tipik)],
          ),
        ),
      (
        context.turkce ? '${v.sira}.' : '${v.sira}',
        context.m(
          'sırada, 100 $kim kısadan uzuna dizilince',
          'in line, when 100 {0} stand shortest to tallest',
          [kim],
        ),
      ),
      if (!v.yetiskin)
        (
          sayi(v.pot),
          v.ust - v.alt < .1
              ? context.m('21 yaşında olası boyu', 'likely height at 21')
              : context.m(
                  '21 yaşında olası boyu, ${sayi(v.alt)} ile ${sayi(v.ust)} arası',
                  'likely height at 21, from {0} to {1}',
                  [sayi(v.alt), sayi(v.ust)],
                ),
        ),
    ];
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaler: TextScaler.noScaling),
      child: SizedBox(
        width: 393,
        child: ColoredBox(
          color: Renk.kemik,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(
                height: _ust,
                child: ClipRect(
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: Image.asset(
                          'assets/gokyuzu/levha-boyum.webp',
                          fit: BoxFit.cover,
                          alignment: Alignment.topCenter,
                          gaplessPlayback: true,
                          excludeFromSemantics: true,
                        ),
                      ),
                      Positioned.fill(
                        child: ValueListenableBuilder<int>(
                          valueListenable: DirekResim.degisti,
                          builder: (_, _, _) => CustomPaint(
                            painter: YolBoya(
                              v: v,
                              yz: YolBoya.yazilar(context, v),
                              aralik: true,
                              hayalli: false,
                              t: const AlwaysStoppedAnimation(0),
                              gir: const AlwaysStoppedAnimation(1),
                              s: 1,
                              kay: -12,
                              sol: 0,
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        left: 24,
                        right: 24,
                        top: 22,
                        // Yol sağa yükselir, yazı her dilde sol üstte durur.
                        child: Column(
                          textDirection: TextDirection.ltr,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              textDirection: TextDirection.ltr,
                              crossAxisAlignment: CrossAxisAlignment.baseline,
                              textBaseline: TextBaseline.alphabetic,
                              children: [
                                Expanded(
                                  child: Text(
                                    context.sayi(ad),
                                    maxLines: 1,
                                    textAlign: TextAlign.left,
                                    overflow: TextOverflow.ellipsis,
                                    style: baslik(27),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Text(
                                  context.sayi(
                                    gunAyYil(context, v.simdi, hep: true),
                                  ),
                                  style: yazi(14, k: 600),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Text(
                              context.sayi(sayi(v.boy)),
                              style: dar(74, k: 850, g: 64),
                            ),
                            const SizedBox(height: 3),
                            // Sağında direk yükselir.
                            SizedBox(
                              width: 236,
                              child: SiganYazi(
                                uzadi,
                                yazi(16, k: 600, sat: 1.25),
                                hiza: TextAlign.left,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 12, 24, 0),
                child: Column(
                  children: [
                    for (final (i, (n, a)) in satir.indexed)
                      DecoratedBox(
                        decoration: BoxDecoration(
                          border: i == 0
                              ? null
                              : const Border(
                                  top: BorderSide(color: Color(0x2E1A212C)),
                                ),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 11),
                          child: Row(
                            children: [
                              SizedBox(
                                width: 104,
                                child: FittedBox(
                                  fit: BoxFit.scaleDown,
                                  alignment: AlignmentDirectional.centerStart,
                                  child: Text(
                                    context.sayi(n),
                                    style: dar(41, renk: Renk.murekkep),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  context.sayi(a),
                                  style: yazi(
                                    16,
                                    k: 560,
                                    renk: Renk.murekkep,
                                    sat: 1.25,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              Container(
                color: Renk.murekkep,
                padding: const EdgeInsets.fromLTRB(24, 11, 24, 12),
                child: Text('BeTaller', style: baslik(18)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
