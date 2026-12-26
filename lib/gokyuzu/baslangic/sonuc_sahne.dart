import 'dart:async';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';
import '../../widgets/height_silhouette.dart' show CensoredText, kCensored;
import '../ekranlar/paywall_sahne.dart' show DevSayi, Sonuc;
import '../parcalar.dart';
import '../sahne.dart' show SahneResimleri;
import '../tema.dart';
import 'ortak.dart';

/// Sonucun akşamı: Pro sayfasındaki sahnenin aynısı, üstünde başlık. Sayı
/// kişinin arkasında durur; Pro değilse buğulu ve gerçek değeri hiç
/// çizilmez. Açılınca bugünkü boydan sonuca sayar.
class SonucSahnesi extends StatefulWidget {
  final String baslik_, alt;
  final Sonuc sonuc;
  final bool kilitli, inc;

  /// Aralığın iki ucu.
  final (String, String) aralik;

  /// Sayacın başı ve sonu, cm; [yaz] ara değerlerin yazılışı.
  final double bas, son;
  final String Function(double cm) yaz;
  final VoidCallback? dokun;
  const SonucSahnesi({
    super.key,
    required this.baslik_,
    required this.alt,
    required this.sonuc,
    required this.kilitli,
    required this.inc,
    required this.aralik,
    required this.bas,
    required this.son,
    required this.yaz,
    this.dokun,
  });

  @override
  State<SonucSahnesi> createState() => _SonucSahnesiState();
}

class _SonucSahnesiState extends State<SonucSahnesi>
    with SingleTickerProviderStateMixin {
  late final _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1600),
  );
  late final _yuksel = CurvedAnimation(
    parent: _c,
    curve: const Interval(0, .78, curve: Hareket.agir),
  );
  late final _metin = CurvedAnimation(
    parent: _c,
    curve: const Interval(.31, .66, curve: Curves.easeOut),
  );
  ui.Image? _kisi, _bugu;

  /// Buğunun sayının dışına taşan payı.
  static const _tasma = 46.0;
  bool _istendi = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_istendi) return;
    _istendi = true;
    final en = math.min(MediaQuery.sizeOf(context).width, Olcu.enGenis);
    final px = (en * MediaQuery.devicePixelRatioOf(context)).round();
    if (widget.kilitli) _bugu = _bugula(widget.inc ? "8'8\"" : '888');
    unawaited(_yukle(math.min(px, 1260)));
  }

  /// Kilitli sayının yerindeki buğu, bir kez çizilir. Gerçek sayı değil:
  /// her hanede aynı rakam.
  static ui.Image _bugula(String s) {
    final t = TextPainter(
      text: TextSpan(
        text: s,
        style: yazi(158, k: 850, g: 64, sat: 120 / 158, ara: -2.3),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    final o = math.min(1.0, 212 / t.width);
    final k = ui.PictureRecorder();
    Canvas(k)
      ..saveLayer(
        null,
        Paint()
          ..imageFilter = ui.ImageFilter.blur(
            sigmaX: 15,
            sigmaY: 15,
            tileMode: TileMode.decal,
          ),
      )
      ..translate(_tasma, _tasma + 120 - t.height * o)
      ..scale(o)
      ..drawPicture(_yaz(t))
      ..restore();
    t.dispose();
    final p = k.endRecording();
    final im = p.toImageSync(
      (212 + 2 * _tasma).round(),
      (120 + 2 * _tasma).round(),
    );
    p.dispose();
    return im;
  }

  static ui.Picture _yaz(TextPainter t) {
    final k = ui.PictureRecorder();
    t.paint(Canvas(k), Offset.zero);
    return k.endRecording();
  }

  /// Kişinin kesimi yukarıda potanın direğiyle bitiyor. Üst kenarı bir kez
  /// göğe karıştırılıp saklanır; kaydırırken her kare yeniden süzülmesin.
  Future<void> _yukle(int px) async {
    try {
      final im = await SahneResimleri.coz('assets/gokyuzu/aksam-kisi.webp', px);
      final r = Rect.fromLTWH(0, 0, im.width.toDouble(), im.height.toDouble());
      final k = ui.PictureRecorder();
      final c = Canvas(k)
        ..drawImage(im, Offset.zero, Paint())
        ..drawRect(
          r,
          Paint()
            ..blendMode = BlendMode.dstIn
            ..shader = const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0x00000000), Color(0x30000000), Color(0xFF000000)],
              stops: [0, .07, .2],
            ).createShader(r),
        );
      assert(c.getSaveCount() == 1);
      final resim = await k.endRecording().toImage(im.width, im.height);
      im.dispose();
      if (!mounted) return resim.dispose();
      setState(() => _kisi = resim);
    } catch (e) {
      debugPrint('Sonuç sahnesi açılmadı: $e');
    }
    if (!mounted) return;
    MediaQuery.disableAnimationsOf(context) ? _c.value = 1 : await _c.forward();
  }

  @override
  void didUpdateWidget(SonucSahnesi e) {
    super.didUpdateWidget(e);
    // Kilit açılınca sayı yeniden sayarak gelir.
    if (e.kilitli &&
        !widget.kilitli &&
        !MediaQuery.disableAnimationsOf(context)) {
      _c.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _yuksel.dispose();
    _metin.dispose();
    _c.dispose();
    _kisi?.dispose();
    _bugu?.dispose();
    super.dispose();
  }

  Widget _sayi(BuildContext context, double o) {
    final w = widget;
    if (w.kilitli) {
      return ExcludeSemantics(
        child: Stack(
          alignment: Alignment.center,
          children: [
            SizedBox(
              width: 212 * o,
              height: 120 * o,
              child: OverflowBox(
                maxWidth: (212 + 2 * _tasma) * o,
                maxHeight: (120 + 2 * _tasma) * o,
                child: RawImage(image: _bugu, fit: BoxFit.fill),
              ),
            ),
            Simge(Cizim.kilit, boy: 44 * o, kalin: 2.4, renk: Renk.murekkep),
          ],
        ),
      );
    }
    // Sahneyle birlikte sayar: sayı görünmeden saymaya başlamaz.
    return AnimatedBuilder(
      animation: _c,
      builder: (_, _) {
        final v =
            w.bas + (w.son - w.bas) * Curves.easeOutCubic.transform(_c.value);
        return DevSayi(
          (v - w.son).abs() < .01 ? w.sonuc.sayi : w.yaz(v),
          oran: o,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final w = widget, kisa = kisaEkran(context);
    final ekran = MediaQuery.sizeOf(context).width;
    final en = math.min(ekran, Olcu.enGenis);
    final o = en / 393;
    // Geniş ekranda gök sütundan taşar; karartma da kenara kadar gitsin.
    final tasma = math.max(Olcu.kenar, (ekran - en) / 2);
    final sahne = Stack(
      children: [
        // Ufkun turuncusu sahnenin dibine otursun diye gök alttan hizalı.
        Positioned.fill(
          child: Image.asset(
            'assets/gokyuzu/aksam-gok.webp',
            fit: BoxFit.cover,
            alignment: Alignment.bottomCenter,
            cacheWidth: 1000,
            gaplessPlayback: true,
            excludeFromSemantics: true,
          ),
        ),
        const Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0x660F131A),
                  Color(0x260F131A),
                  Color(0x000F131A),
                  Color(0xB80F131A),
                  Renk.zemin,
                ],
                stops: [0, .34, .62, .9, 1],
              ),
            ),
          ),
        ),
        Center(
          heightFactor: 1,
          child: SizedBox(
            width: en,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.fromLTRB(
                    Olcu.kenar,
                    soruUstu(context) - 44,
                    Olcu.kenar,
                    0,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Semantics(
                        header: true,
                        child: Text(w.baslik_, style: baslik(kisa ? 29 : 34)),
                      ),
                      SizedBox(height: kisa ? 6 : 8),
                      Text(
                        w.alt,
                        style: yazi(
                          kisa ? 15 : 16,
                          k: 500,
                          renk: const Color(0xFFE3DCCF),
                          sat: 1.35,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: (kisa ? 356 : 392) * o,
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Positioned(
                        left: 18 * o,
                        top: (kisa ? 176 : 206) * o,
                        child: AnimatedBuilder(
                          animation: _yuksel,
                          builder: (_, c) => Transform.translate(
                            offset: Offset(0, 130 * o * (1 - _yuksel.value)),
                            child: Opacity(
                              opacity: _yuksel.value.clamp(0, 1),
                              child: c,
                            ),
                          ),
                          child: _sayi(context, o),
                        ),
                      ),
                      if (_kisi case final k?)
                        Positioned(
                          left: 0,
                          top: (kisa ? -36 : -18) * o,
                          width: en,
                          child: FadeTransition(
                            opacity: _yuksel,
                            child: ekran > en
                                ? ShaderMask(
                                    blendMode: BlendMode.dstIn,
                                    shaderCallback: (r) => const LinearGradient(
                                      colors: [
                                        Color(0x00FFFFFF),
                                        Color(0xFFFFFFFF),
                                        Color(0xFFFFFFFF),
                                        Color(0x00FFFFFF),
                                      ],
                                      stops: [0, .16, .9, 1],
                                    ).createShader(r),
                                    child: RawImage(
                                      image: k,
                                      fit: BoxFit.fitWidth,
                                    ),
                                  )
                                : RawImage(image: k, fit: BoxFit.fitWidth),
                          ),
                        ),
                      Positioned(
                        left: -tasma,
                        right: -tasma,
                        bottom: 0,
                        height: 118 * o,
                        child: const DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Color(0x000F131A),
                                Color(0xCC0F131A),
                                Renk.zemin,
                              ],
                              stops: [0, .55, .94],
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        left: Olcu.kenar,
                        right: Olcu.kenar,
                        bottom: 4,
                        child: FadeTransition(
                          opacity: _metin,
                          child: MediaQuery.withClampedTextScaling(
                            maxScaleFactor: 1.1,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SiganYazi(
                                  l.resultCardTitle,
                                  yazi(20, k: 750, sat: 1.2),
                                  satir: 1,
                                  enAz: .6,
                                ),
                                CensoredText(
                                  w.kilitli
                                      ? l.resultRange(kCensored, kCensored)
                                      : l.resultRange(w.aralik.$1, w.aralik.$2),
                                  style: yazi(
                                    16,
                                    k: 500,
                                    renk: const Color(0xFFE3DCCF),
                                    sat: 1.35,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
    return ClipRect(
      child: w.dokun == null
          ? sahne
          : GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: w.dokun,
              child: sahne,
            ),
    );
  }
}
