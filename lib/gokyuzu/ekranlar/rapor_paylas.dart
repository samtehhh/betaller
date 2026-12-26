import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../providers/app_provider.dart';
import '../../utils/num_format.dart';
import '../eylem.dart' show gunAnahtari;
import '../parcalar.dart';
import '../tema.dart';
import 'rapor_direk.dart';
import 'rapor_veri.dart';

/// Paylaşılacak görseli önce gösterir, sonra telefonun paylaşma sayfasını açar.
Future<void> raporPaylas(
  BuildContext context, {
  required Hafta hafta,
  required String aralik,
  required String ozet,
}) => yaprakAc<void>(
  context,
  yap: (_) => _Paylas(hafta: hafta, aralik: aralik, ozet: ozet),
);

class _Paylas extends StatefulWidget {
  final Hafta hafta;
  final String aralik, ozet;
  const _Paylas({
    required this.hafta,
    required this.aralik,
    required this.ozet,
  });
  @override
  State<_Paylas> createState() => _PaylasState();
}

class _PaylasState extends State<_Paylas> {
  final _kart = GlobalKey();
  final _dugme = GlobalKey();
  bool _boy = true, _bekle = false;

  Future<void> _gonder() async {
    setState(() => _bekle = true);
    final hata = context.m(
      'Görsel hazırlanamadı, bir daha dene',
      'The image could not be made, try again',
    );
    final kutu = _dugme.currentContext?.findRenderObject() as RenderBox?;
    final yer = kutu == null
        ? null
        : kutu.localToGlobal(Offset.zero) & kutu.size;
    var oldu = false;
    try {
      final b =
          _kart.currentContext!.findRenderObject() as RenderRepaintBoundary;
      final im = await b.toImage(pixelRatio: 3);
      final d = await im.toByteData(format: ui.ImageByteFormat.png);
      im.dispose();
      final dir = await getTemporaryDirectory();
      final f = File(
        '${dir.path}/betaller_${gunAnahtari(widget.hafta.bas)}.png',
      );
      await f.writeAsBytes(d!.buffer.asUint8List(), flush: true);
      await SharePlus.instance.share(
        ShareParams(
          files: [XFile(f.path, mimeType: 'image/png')],
          sharePositionOrigin: yer,
        ),
      );
      oldu = true;
    } catch (_) {
      oldu = false;
    }
    if (!mounted) return;
    setState(() => _bekle = false);
    if (oldu) {
      Navigator.of(context).pop();
    } else {
      haberVer(context, hata);
    }
  }

  @override
  Widget build(BuildContext context) {
    final yer = MediaQuery.sizeOf(context).height;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 6),
        ConstrainedBox(
          constraints: BoxConstraints(maxHeight: yer * .56),
          child: FittedBox(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(Olcu.kartKose),
              child: RepaintBoundary(
                key: _kart,
                child: RaporKarti(
                  hafta: widget.hafta,
                  aralik: widget.aralik,
                  ozet: widget.ozet,
                  boyGoster: _boy,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Satir(
          ad: context.m('Boyum da görünsün', 'Show my height too'),
          son: Anahtar(
            acik: _boy,
            etiket: context.m('Boyum da görünsün', 'Show my height too'),
            degis: (v) => setState(() => _boy = v),
          ),
          dokun: () => setState(() => _boy = !_boy),
        ),
        const SizedBox(height: 10),
        AnaDugme(
          context.m('Paylaş', 'Share'),
          key: _dugme,
          dokun: _bekle ? null : _gonder,
          bekle: _bekle,
        ),
        const SizedBox(height: 8),
      ],
    );
  }
}

/// 4:5 paylaşım görseli.
class RaporKarti extends StatelessWidget {
  final Hafta hafta;
  final String aralik, ozet;
  final bool boyGoster;
  const RaporKarti({
    super.key,
    required this.hafta,
    required this.aralik,
    required this.ozet,
    required this.boyGoster,
  });

  @override
  Widget build(BuildContext context) {
    final p = context.read<AppProvider>();
    final boy = hafta.boy?.height ?? (hafta.simdiki ? p.latestHeight : 0);
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaler: TextScaler.noScaling),
      child: SizedBox(
        width: 360,
        height: 450,
        child: ColoredBox(
          color: Renk.zemin,
          child: Stack(
            children: [
              Positioned(
                left: 0,
                right: 0,
                top: 0,
                height: 270,
                child: Image.asset(
                  'assets/gokyuzu/gok-ikindi.webp',
                  fit: BoxFit.cover,
                  excludeFromSemantics: true,
                ),
              ),
              const Positioned(
                left: 0,
                right: 0,
                top: 0,
                height: 271,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Color(0x400F131A),
                        Color(0x330F131A),
                        Renk.zemin,
                      ],
                      stops: [0, .4, 1],
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 24,
                right: 24,
                top: 24,
                child: Text(context.sayi(aralik), style: yazi(17, k: 620)),
              ),
              Positioned(
                left: 22,
                right: 24,
                top: 48,
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: AlignmentDirectional.centerStart,
                  child: Text(
                    context.sayi((hafta.oran * 100).round().pctL()),
                    style: dar(116, sat: 1.05),
                  ),
                ),
              ),
              Positioned(
                left: 24,
                right: 20,
                top: 180,
                child: Text(
                  context.sayi(ozet),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: yazi(15.5, k: 560, sat: 1.28),
                ),
              ),
              Positioned(
                left: 0,
                right: 0,
                top: 232,
                child: HaftaDiregi(hafta: hafta, yuk: 104, canli: false),
              ),
              Positioned(
                left: 24,
                right: 24,
                bottom: 20,
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(7),
                      child: Image.asset(
                        'assets/gokyuzu/ikon.webp',
                        width: 28,
                        height: 28,
                        cacheWidth: 112,
                        excludeFromSemantics: true,
                      ),
                    ),
                    const SizedBox(width: 9),
                    Text('BeTaller', style: yazi(16, k: 700)),
                    const Spacer(),
                    if (boyGoster && boy > 0)
                      Text(
                        context.sayi(p.units.formatHeight(boy)),
                        style: dar(26),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
