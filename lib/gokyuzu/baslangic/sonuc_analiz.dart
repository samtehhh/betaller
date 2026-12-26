import 'dart:async';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart' show DateFormat, Intl;

import '../../utils/num_format.dart';
import '../../utils/saat.dart';
import '../ekranlar/olc_direk.dart';
import '../ekranlar/rutin_kur_simge.dart';
import '../parcalar.dart';
import '../tema.dart';
import 'durum.dart';
import 'ortak.dart';
import 'sayfa_neden_simge.dart' show siganPunto;
import 'sonuc_direk.dart' show celikCiz;

/// Hesaplama. Bütün ekranı kaplar (geri düğmesi, cetvel ve alt düğme yoktur),
/// son sorunun üstüne bir anda konur; belirmesini kendi yapar. Bitince
/// [bitince] bir kez çağrılır; ekran o zaman cevapları kaydedip sonuç
/// ekranını açar.
Widget analizSayfasi(BaslangicDurum d, VoidCallback bitince) =>
    _Analiz(d, bitince);

enum _Asama { alindi, hesap, bitti }

/// Önce cevaplar aşağıdan yukarı direğin yanına dizilir, sonra direk
/// boyanır; boya hangi adımdaysa onun yazısı yanar.
class _Analiz extends StatefulWidget {
  final BaslangicDurum d;
  final VoidCallback bitince;
  const _Analiz(this.d, this.bitince);
  @override
  State<_Analiz> createState() => _AnalizState();
}

class _AnalizState extends State<_Analiz> with TickerProviderStateMixin {
  static const _kac = 5;

  late final _gir = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1500),
  );
  late final _boya = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 4500),
  )..addListener(_adimOku);
  final _adim = ValueNotifier<int>(-1);
  var _asama = _Asama.alindi;

  void _adimOku() {
    if (_asama == _Asama.hesap) {
      _adim.value = (_boya.value * _kac).floor().clamp(0, _kac - 1);
    }
  }

  @override
  void initState() {
    super.initState();
    unawaited(DirekResim.yukle());
    unawaited(_gir.forward());
    unawaited(_yuru());
  }

  Future<void> _yuru() async {
    await Future<void>.delayed(const Duration(milliseconds: 1900));
    if (!mounted) return;
    setState(() => _asama = _Asama.hesap);
    _adim.value = 0;
    await _boya.forward();
    if (!mounted) return;
    setState(() => _asama = _Asama.bitti);
    _adim.value = _kac;
    await Future<void>.delayed(const Duration(milliseconds: 800));
    if (mounted) widget.bitince();
  }

  @override
  void dispose() {
    _gir.dispose();
    _boya.dispose();
    _adim.dispose();
    super.dispose();
  }

  /// Alınan cevaplar: kim, boyu, uykusu, öğünleri, antrenmanı.
  List<(Widget, String)> _cevaplar(BuildContext context) {
    final d = widget.d, l = d.l;
    Widget s(Cizim c) => Simge(c, boy: 23);
    final tam = d.uyku % 1 == 0;
    final saat = d.uyku.fixedL(tam ? 0 : 1);
    return [
      (
        s(Cizim.ben),
        d.ad.isEmpty
            ? DateFormat.yMMMM(Intl.defaultLocale ?? 'en').format(d.dogum)
            : d.ad,
      ),
      (s(Cizim.boyum), d.boyYaz(d.boy)),
      (
        s(Cizim.uyku),
        d.yatisBilinmiyor
            ? context.m('$saat\u00A0sa', '{0}\u00A0h', [saat])
            : saatGosterMetin(d.yatis),
      ),
      (
        s(Cizim.tabak),
        d.ogunBilinmiyor
            ? l.obNotifMeal
            : d.ogunler.map(saatGosterMetin).join('\u2002'),
      ),
      (
        const RutinSimge('💪', boy: 23, kalin: 1.9),
        d.antrenmanSaatiBilinmiyor
            ? l.obNotifWorkout
            : saatGosterMetin(d.antrenmanSaati),
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final l = widget.d.l, kisa = kisaEkran(context);
    final adimlar = [
      l.analysisStep1,
      l.analysisStep2,
      l.analysisStep3,
      l.analysisStep4,
      l.analysisStep5,
    ];
    final cevaplar = _cevaplar(context);
    final (ad, alt) = switch (_asama) {
      _Asama.alindi => (
        l.analysisDataReceivedTitle,
        l.analysisDataReceivedSubtitle,
      ),
      _Asama.hesap => (l.analyzing, null),
      _Asama.bitti => (l.analysisComplete, null),
    };
    return FadeTransition(
      opacity: CurvedAnimation(
        parent: _gir,
        curve: const Interval(0, .24, curve: Curves.easeOut),
      ),
      child: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: Olcu.enGenis),
          child: Padding(
            padding: EdgeInsets.fromLTRB(
              Olcu.kenar,
              soruUstu(context),
              Olcu.kenar,
              0,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ConstrainedBox(
                  constraints: const BoxConstraints(minHeight: 84),
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 420),
                    layoutBuilder: (s, e) => Stack(
                      alignment: AlignmentDirectional.topStart,
                      children: [...e, ?s],
                    ),
                    child: Semantics(
                      key: ValueKey(_asama),
                      liveRegion: true,
                      child: SizedBox(
                        width: double.infinity,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              context.sayi(ad),
                              style: baslik(kisa ? 29 : 34),
                            ),
                            if (alt != null) ...[
                              const SizedBox(height: 8),
                              Text(
                                context.sayi(alt),
                                style: yazi(
                                  kisa ? 15 : 16,
                                  k: 500,
                                  renk: const Color(0xFFE3DCCF),
                                  sat: 1.35,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: LayoutBuilder(
                    builder: (_, k) {
                      final en = k.maxWidth < 330 ? 54.0 : 66.0;
                      final yuk = k.maxHeight - (kisa ? 26 : 44);
                      final bir = yuk / _kac;
                      final punto = siganPunto(
                        context,
                        adimlar,
                        en: k.maxWidth - en - 46 - 39,
                        yuk: bir - 8,
                        stil: (p) => yazi(p, k: 700, sat: 1.25),
                      );
                      return Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Positioned.fill(
                            child: RepaintBoundary(
                              child: CustomPaint(
                                painter: _BoyaDirek(
                                  gir: _gir,
                                  boya: _boya,
                                  en: en,
                                  yuk: yuk,
                                  kac: _kac,
                                ),
                              ),
                            ),
                          ),
                          for (var i = 0; i < _kac; i++)
                            Positioned(
                              left: 0,
                              width: k.maxWidth - en - 46,
                              top: yuk - bir * (i + 1),
                              height: bir,
                              child: Align(
                                alignment: AlignmentDirectional.centerStart,
                                child: _satir(
                                  context,
                                  i,
                                  cevaplar[i],
                                  adimlar[i],
                                  punto,
                                ),
                              ),
                            ),
                        ],
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _satir(
    BuildContext context,
    int i,
    (Widget, String) cevap,
    String adim,
    double punto,
  ) {
    if (_asama == _Asama.alindi) {
      return FadeTransition(
        key: const ValueKey('cevap'),
        opacity: CurvedAnimation(
          parent: _gir,
          curve: Interval(.3 + .12 * i, .46 + .12 * i, curve: Curves.easeOut),
        ),
        child: Row(
          children: [
            cevap.$1,
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                cevap.$2,
                maxLines: 2,
                // Saatler ve birim Arapçada da soldan sağa.
                textDirection: TextDirection.ltr,
                textAlign: Directionality.of(context) == TextDirection.rtl
                    ? TextAlign.end
                    : TextAlign.start,
                overflow: TextOverflow.ellipsis,
                style: dar(24, k: 760, g: 76, sat: 1.1),
              ),
            ),
          ],
        ),
      );
    }
    return ValueListenableBuilder<int>(
      valueListenable: _adim,
      builder: (_, n, _) => TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: n < i ? .42 : 1),
        duration: const Duration(milliseconds: 420),
        curve: Curves.easeOut,
        builder: (_, g, c) => Opacity(opacity: g, child: c),
        child: Row(
          children: [
            Tik(acik: n > i),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                context.sayi(adim),
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: yazi(punto, k: n == i ? 700 : 560, sat: 1.25),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BoyaDirek extends CustomPainter {
  final Animation<double> gir, boya;
  final double en, yuk;
  final int kac;
  _BoyaDirek({
    required this.gir,
    required this.boya,
    required this.en,
    required this.yuk,
    required this.kac,
  }) : super(repaint: Listenable.merge([gir, boya, DirekResim.degisti]));

  @override
  void paint(Canvas c, Size z) {
    final sol = z.width - en - 8, bir = yuk / kac;
    // Adımlar boyunca hızlanıp yavaşlamadan yürür; bir adım iki bant.
    final v = boya.value * kac;
    final y = yuk - v * bir;
    final alt = z.height + 30;
    direkGolgesi(c, Rect.fromLTRB(sol, 0, sol + en, alt), g: .5);
    celikCiz(
      c,
      Rect.fromLTRB(sol, 0, sol + en, y),
      ustDeger: kac.toDouble(),
      cm: bir,
      bant: .5,
    );
    direkCiz(
      c,
      Rect.fromLTRB(sol, y, sol + en, alt),
      ustDeger: v,
      cm: bir,
      bant: .5,
    );
    for (var i = 0; i < kac; i++) {
      final f = ((gir.value - .3 - i * .12) / .14).clamp(0.0, 1.0);
      fircaCizgisi(
        c,
        sol,
        sol - 26,
        yuk - (i + .5) * bir,
        renk: Renk.kemik,
        kalin: 3.6,
        f: Hareket.agir.transform(f),
      );
    }
    if (boya.value > 0) {
      c.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTRB(sol - 7, y - 2.5, sol + en + 7, y + 2.5),
          const Radius.circular(2.5),
        ),
        Paint()..color = Renk.mor2,
      );
    }
  }

  @override
  bool shouldRepaint(_BoyaDirek e) =>
      e.yuk != yuk || e.en != en || e.kac != kac;
}
