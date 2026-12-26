import 'dart:async';
import 'dart:io';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../providers/app_provider.dart';
import '../../utils/num_format.dart';
import '../parcalar.dart';
import '../tema.dart';

/// Kişinin sonucu, Pro sayfasının ve paylaşma kartının ortak metni.
class Sonuc {
  /// "175" ya da 5'9"; profil yoksa boş.
  final String sayi;
  final String ad;
  final String? aralik;

  /// "Bugün 167,4 cm"
  final String bugun;

  /// "Kerem, 15 yaş"; ad girilmemişse yalnız yaş.
  final String kim;
  const Sonuc({
    required this.sayi,
    required this.ad,
    this.aralik,
    this.bugun = '',
    this.kim = '',
  });

  factory Sonuc.oku(BuildContext c, AppProvider p) {
    final pr = p.profile;
    final t = p.prediction;
    if (pr == null || t == null) {
      return Sonuc(
        sayi: '',
        ad: c.m('Her gün ne yapacağın belli', 'Every day has a plan'),
      );
    }
    final u = p.units;
    final inc = u.imperialHeight;
    String b(double cm) => inc ? u.formatHeight(cm) : '${cm.round()}';
    final boy = p.potentialHeight;
    // Yuvarlanınca bugünkü boyla aynı çıkıyorsa farkı ondalığı gösterir.
    final sayi = !inc && boy.round() == p.latestHeight.round()
        ? ((boy * 10).round() / 10).fixedL(1)
        : b(boy);
    final az = b(t.minHeight), cok = b(math.max(t.maxHeight, boy));
    final buyuk = pr.age >= 21;
    final adi = pr.name.trim();
    final yas = c.m('${pr.age} yaşında', 'age {0}', [pr.age]);
    return Sonuc(
      sayi: sayi,
      ad: buyuk
          ? c.m('Dik durunca ulaşacağın boy', 'Your height standing tall')
          : c.m('En olası yetişkin boyun', 'Your most likely adult height'),
      aralik: az == cok
          ? null
          : inc
          ? c.m('$az ile $cok arası', 'Between {0} and {1}', [az, cok])
          : c.m('$az ile $cok\u00A0cm arası', 'Between {0} and {1}\u00A0cm', [
              az,
              cok,
            ]),
      bugun: c.m('Bugün ${u.formatHeight(p.latestHeight)}', '{0} today', [
        u.formatHeight(p.latestHeight),
      ]),
      kim: adi.isEmpty || adi == 'User' ? yas : '$adi, $yas',
    );
  }
}

/// Akşam göğü, kişinin arkasında dev sayı. Katmanlar kaydırınca ayrı hızda
/// kayar; açılışta sayı alttan ağırca yükselip yerine oturur.
class AksamSahne extends StatefulWidget {
  final Sonuc sonuc;
  final ValueListenable<double> y;

  /// Alttaki iki satırın yerine geçen içerik (başarı ve "Pro'n açık" hâli).
  final Widget? yerine;
  const AksamSahne({
    super.key,
    required this.sonuc,
    required this.y,
    this.yerine,
  });

  /// Demodaki ölçüler 393 genişlikten orantılanır.
  static double oran(double en) => math.min(en, Olcu.enGenis) / 393;
  static double yuk(double en) => 408 * oran(en);

  @override
  State<AksamSahne> createState() => _AksamSahneState();
}

class _AksamSahneState extends State<AksamSahne>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c;

  @override
  void initState() {
    super.initState();
    _c = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1150),
    );
    Future<void>.delayed(const Duration(milliseconds: 160), () {
      if (mounted) _c.forward();
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    for (final r in const ['aksam-gok', 'aksam-kisi']) {
      unawaited(precacheImage(AssetImage('assets/gokyuzu/$r.webp'), context));
    }
    if (MediaQuery.disableAnimationsOf(context)) _c.value = 1;
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, k) {
      final en = k.maxWidth;
      final o = AksamSahne.oran(en);
      final cok = widget.yerine != null;
      final yuksel = CurvedAnimation(parent: _c, curve: Hareket.agir);
      Widget resim(String ad) => Image.asset(
        'assets/gokyuzu/$ad.webp',
        width: en,
        fit: BoxFit.fitWidth,
        alignment: Alignment.topCenter,
        gaplessPlayback: true,
        excludeFromSemantics: true,
      );
      return ClipRect(
        child: SizedBox(
          height: AksamSahne.yuk(en),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned(
                left: 0,
                top: -14 * o,
                child: _Kayan(y: widget.y, hiz: .34, child: resim('aksam-gok')),
              ),
              // Bir piksel taşar: kesirli yükseklikte son sıra yarım boyanıp altında
              // açık bir çizgi bırakmasın.
              const Positioned(
                left: 0,
                right: 0,
                top: 0,
                bottom: -1,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Color(0x000F131A),
                        Color(0xCC0F131A),
                        Renk.zemin,
                      ],
                      stops: [.64, .88, 1],
                    ),
                  ),
                ),
              ),
              if (widget.sonuc.sayi.isNotEmpty)
                Positioned(
                  left: 18 * o,
                  top: (cok ? 196 : 222) * o,
                  child: AnimatedBuilder(
                    animation: Listenable.merge([_c, widget.y]),
                    builder: (_, c) => Transform.translate(
                      offset: Offset(
                        0,
                        widget.y.value.clamp(0.0, 420.0) * .17 +
                            150 * o * (1 - yuksel.value),
                      ),
                      child: c,
                    ),
                    child: RepaintBoundary(
                      child: DevSayi(widget.sonuc.sayi, oran: o),
                    ),
                  ),
                ),
              Positioned(left: 0, top: -14 * o, child: resim('aksam-kisi')),
              // Kişi ve gök sayfaya burada karışır.
              const Positioned(
                left: 0,
                right: 0,
                top: 0,
                bottom: -1,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Color(0x000F131A),
                        Color(0x000F131A),
                        Color(0xB30F131A),
                        Renk.zemin,
                      ],
                      stops: [0, .8, .93, 1],
                    ),
                  ),
                ),
              ),
              Positioned(
                left: Olcu.kenar,
                right: Olcu.kenar,
                bottom: 6,
                // Sayının altındaki yer sabit; büyük yazı sayıya binmesin.
                child: MediaQuery.withClampedTextScaling(
                  maxScaleFactor: 1.06,
                  child: FadeTransition(
                    opacity: CurvedAnimation(
                      parent: _c,
                      curve: const Interval(.38, .8, curve: Curves.easeOut),
                    ),
                    child:
                        widget.yerine ??
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // İkinci satıra inerse dev sayıya biner.
                            SiganYazi(
                              widget.sonuc.ad,
                              yazi(20, k: 750, sat: 1.2),
                              satir: 1,
                              enAz: .6,
                            ),
                            if (widget.sonuc.aralik != null)
                              SiganYazi(
                                widget.sonuc.aralik!,
                                yazi(
                                  16,
                                  k: 500,
                                  renk: const Color(0xFFE3DCCF),
                                  sat: 1.35,
                                ),
                                satir: 1,
                              ),
                          ],
                        ),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}

/// Kaydırmanın [hiz] katı kadar geri kalan katman.
class _Kayan extends StatelessWidget {
  final ValueListenable<double> y;
  final double hiz;
  final Widget child;
  const _Kayan({required this.y, required this.hiz, required this.child});
  @override
  Widget build(BuildContext context) => ValueListenableBuilder<double>(
    valueListenable: y,
    builder: (_, v, c) => Transform.translate(
      offset: Offset(0, v.clamp(0.0, 420.0) * hiz),
      child: c,
    ),
    child: RepaintBoundary(child: child),
  );
}

/// Kişinin koluna kadar uzanan dev sayı. 5'9½" gibi uzun yazı küçülür.
class DevSayi extends StatelessWidget {
  final String sayi;
  final double oran;
  const DevSayi(this.sayi, {super.key, required this.oran});
  @override
  Widget build(BuildContext context) => Semantics(
    label: sayi,
    child: ExcludeSemantics(
      child: SizedBox(
        width: 212 * oran,
        height: 120 * oran,
        child: FittedBox(
          fit: BoxFit.scaleDown,
          alignment: AlignmentDirectional.bottomStart,
          child: Text(
            context.sayi(sayi),
            maxLines: 1,
            textScaler: TextScaler.noScaling,
            style: yazi(
              158 * oran,
              k: 850,
              g: 64,
              sat: 120 / 158,
              ara: -2.3 * oran,
            ),
          ),
        ),
      ),
    ),
  );
}

/// Anneye ya da babaya giden kart: aynı sahne, tek resim.
class SonucKarti extends StatelessWidget {
  final Sonuc sonuc;
  const SonucKarti(this.sonuc, {super.key});

  @override
  Widget build(BuildContext context) => AspectRatio(
    aspectRatio: 4 / 5,
    child: LayoutBuilder(
      builder: (context, k) {
        final o = k.maxWidth / 393;
        Text t(String s, double boy, {double kal = 600, Color? renk}) => Text(
          context.sayi(s),
          maxLines: 1,
          textScaler: TextScaler.noScaling,
          style: yazi(boy * o, k: kal, renk: renk ?? Renk.kemik, sat: 1.25),
        );
        Widget resim(String ad) => Positioned(
          left: 0,
          top: 0,
          child: Image.asset(
            'assets/gokyuzu/$ad.webp',
            width: k.maxWidth,
            fit: BoxFit.fitWidth,
            excludeFromSemantics: true,
          ),
        );
        return ColoredBox(
          color: Renk.zemin,
          child: Stack(
            children: [
              resim('aksam-gok'),
              Positioned(
                left: 20 * o,
                top: 218 * o,
                child: DevSayi(sonuc.sayi, oran: o),
              ),
              resim('aksam-kisi'),
              const Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Color(0x000F131A),
                        Color(0x000F131A),
                        Color(0xE60F131A),
                        Renk.zemin,
                      ],
                      stops: [0, .58, .77, .86],
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 20 * o,
                right: 20 * o,
                bottom: 20 * o,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    t(sonuc.kim, 15, renk: Renk.ikinci),
                    t(
                      context.m(
                        'En olası yetişkin boyu',
                        'Most likely adult height',
                      ),
                      22,
                      kal: 750,
                    ),
                    if (sonuc.aralik != null)
                      t(
                        sonuc.aralik!,
                        16,
                        kal: 500,
                        renk: const Color(0xFFE3DCCF),
                      ),
                    SizedBox(height: 12 * o),
                    Row(
                      children: [
                        Expanded(child: t(sonuc.bugun, 15)),
                        t('BeTaller', 15, kal: 750),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    ),
  );
}

/// Gidecek resmi gösterir, sonra telefonun paylaşma penceresini açar.
Future<void> sonucuGoster(BuildContext context, Sonuc sonuc) => yaprakAc<void>(
  context,
  baslikYazi: context.m('Annene ya da babana göster', 'Show your mom or dad'),
  altYazi: context.m('Bu kart gider.', 'This is the card they get.'),
  yap: (_) => _Gonder(sonuc),
);

class _Gonder extends StatefulWidget {
  final Sonuc sonuc;
  const _Gonder(this.sonuc);
  @override
  State<_Gonder> createState() => _GonderState();
}

class _GonderState extends State<_Gonder> {
  final _kart = GlobalKey();
  bool _hazirlaniyor = false;

  Future<void> _yolla() async {
    if (_hazirlaniyor) return;
    setState(() => _hazirlaniyor = true);
    final kutu = context.findRenderObject() as RenderBox?;
    final yer = kutu == null
        ? null
        : kutu.localToGlobal(Offset.zero) & kutu.size;
    final metin = context.m(
      'En olası yetişkin boyum ${widget.sonuc.sayi}',
      'My most likely adult height: {0}',
      [widget.sonuc.sayi],
    );
    try {
      final sinir =
          _kart.currentContext!.findRenderObject()! as RenderRepaintBoundary;
      final resim = await sinir.toImage(pixelRatio: 1080 / sinir.size.width);
      final b = await resim.toByteData(format: ui.ImageByteFormat.png);
      resim.dispose();
      final klasor = await getTemporaryDirectory();
      final dosya = File('${klasor.path}/betaller-sonuc.png');
      await dosya.writeAsBytes(b!.buffer.asUint8List());
      await SharePlus.instance.share(
        ShareParams(
          files: [XFile(dosya.path, mimeType: 'image/png')],
          text: metin,
          sharePositionOrigin: yer,
        ),
      );
      if (mounted) Navigator.pop(context);
    } catch (e) {
      debugPrint('Sonuç paylaşılamadı: $e');
      if (mounted) {
        haberVer(
          context,
          context.m(
            'Kart gönderilemedi, bir daha dene',
            'Could not share the card, try again',
          ),
        );
        setState(() => _hazirlaniyor = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.sizeOf(context).height * .46,
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: RepaintBoundary(key: _kart, child: SonucKarti(widget.sonuc)),
          ),
        ),
      ),
      const SizedBox(height: 18),
      AnaDugme(
        context.m('Gönder', 'Send'),
        bekle: _hazirlaniyor,
        simge: const Simge(Cizim.paylas, boy: 21, kalin: 2.2),
        dokun: _yolla,
      ),
    ],
  );
}
