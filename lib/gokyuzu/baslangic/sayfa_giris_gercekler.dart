import 'package:flutter/material.dart';
import 'package:intl/intl.dart' show Intl, NumberFormat;

import '../ekranlar/olc_direk.dart';
import '../parcalar.dart' show TekSatir;
import '../tema.dart';
import 'durum.dart';
import 'ortak.dart';

/// "Boy potansiyelin hakkında gerçekler": payı gösteren direk, beş başlık.
class GerceklerSayfasi extends StatelessWidget {
  final BaslangicDurum d;
  const GerceklerSayfasi(this.d, {super.key});

  @override
  Widget build(BuildContext context) {
    final l = d.l;
    return SoruSayfasi(
      baslik_:
          [
                l.heightPotentialFading,
                l.fadingAway,
                // Japonca ve Çincede iki parça bitişik yazılır.
              ]
              .join(RegExp('^(ja|zh)').hasMatch(l.localeName) ? '' : ' ')
              // Bazı dillerde metin ".." ile bitiyor, başlıkta nokta durmaz.
              .replaceAll(RegExp(r'[.…。।]+$'), ''),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            cumle(context, l.criticalWindow),
            style: yazi(18, k: 750, sat: 1.3),
          ),
          const SizedBox(height: 4),
          Text(
            context.sayi(l.painHookDesc),
            style: yazi(16, k: 480, renk: const Color(0xFFE3DCCF), sat: 1.42),
          ),
          const SizedBox(height: 28),
          const _Pay(),
          const SizedBox(height: 18),
          _Yazi(l.painGeneticTitle, l.painGeneticDesc),
          const SizedBox(height: 30),
          _Satir(
            resim: 'assets/exercises/evening_yoga.jpg',
            yer: const Alignment(0, -.1),
            etiket: l.painSleepTag,
            ad: l.painSleepTitle,
            metin: l.painSleepDesc,
          ),
          _Satir(
            resim: 'assets/gokyuzu/levha-sabah.webp',
            yer: const Alignment(0, .4),
            on: 'assets/gokyuzu/profil.webp',
            etiket: l.painPostureTag,
            ad: l.painPostureTitle,
            metin: d.inc ? l.painPostureDescIn : l.painPostureDesc,
          ),
          const SizedBox(height: 6),
          _Foto(
            'assets/gokyuzu/antrenman-el.webp',
            etiket: l.painExerciseTag,
            yuk: 178,
            yer: const Alignment(.4, 0),
          ),
          const SizedBox(height: 16),
          _Yazi(l.painExerciseTitle, l.painExerciseDesc),
          const SizedBox(height: 30),
          _Satir(
            resim: 'assets/gokyuzu/ufuk-sahan.webp',
            yer: const Alignment(.15, 0),
            etiket: l.painNutritionTag,
            ad: l.painNutritionTitle,
            metin: l.painNutritionDesc,
          ),
          _Satir(
            resim: 'assets/exercises/swimming_basketball.jpg',
            yer: const Alignment(0, .1),
            etiket: l.painTrackingTag,
            ad: l.painTrackingTitle,
            metin: l.painTrackingDesc,
          ),
          Karsilik('${l.designedForYou}. ${l.designedForYouDesc}', ust: 8),
        ],
      ),
    );
  }
}

/// Göğün üstünde de okunan ikinci metin rengi.
const _soluk = Color(0xFFCBC6BC);

class _Yazi extends StatelessWidget {
  final String ad, metin;
  const _Yazi(this.ad, this.metin);
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(context.sayi(ad), style: baslik(23)),
      const SizedBox(height: 5),
      Text(context.sayi(metin), style: ince(15.5, _soluk)),
    ],
  );
}

/// Boyun %60'ı doğuştan, %40'ı yapılanlardan: direğin boyalı kısmı bizim.
class _Pay extends StatelessWidget {
  const _Pay();

  @override
  Widget build(BuildContext context) {
    final y = NumberFormat.percentPattern(Intl.defaultLocale ?? 'en');
    return ExcludeSemantics(
      child: LayoutBuilder(
        builder: (_, k) => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                SizedBox(
                  width: k.maxWidth * .6 + 6,
                  child: Text(
                    y.format(.6),
                    textScaler: TextScaler.noScaling,
                    style: dar(52, renk: Renk.sonuk),
                  ),
                ),
                Expanded(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: AlignmentDirectional.bottomStart,
                    child: Text(
                      y.format(.4),
                      textScaler: TextScaler.noScaling,
                      style: dar(84, k: 850, sat: .92),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            CustomPaint(
              size: Size(k.maxWidth, 38),
              painter: _PayBoya(
                Directionality.of(context) == TextDirection.rtl,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PayBoya extends CustomPainter {
  final bool ters;
  _PayBoya(this.ters) : super(repaint: DirekResim.degisti);

  /// Boyanmamış çelik: rengi alınmış, koyulaştırılmış direk.
  static const _celik = ColorFilter.matrix([
    .11, .16, .05, 0, 26, //
    .11, .16, .05, 0, 32,
    .11, .16, .05, 0, 41,
    0, 0, 0, 1, 0,
  ]);

  @override
  void paint(Canvas c, Size z) {
    final ust = Rect.fromLTWH(0, 3, z.width, 32);
    if (ters) {
      c.translate(z.width, 0);
      c.scale(-1, 1);
    }
    direkGolgesi(c, ust.deflate(2), g: .5);
    // Bir bant %10'dur.
    final bant = z.width / 10;
    final b = Rect.fromLTRB(z.width * .6 + 3, ust.top, z.width, ust.bottom);
    yatayDirekCiz(
      c,
      Rect.fromLTRB(0, ust.top, z.width * .6 - 3, ust.bottom),
      cm: bant,
      suz: _celik,
    );
    yatayDirekCiz(c, b, cm: bant);
  }

  @override
  bool shouldRepaint(_PayBoya e) => e.ters != ters;
}

/// Fotoğraf ve üstünde kısa adı.
class _Foto extends StatelessWidget {
  final String yol, etiket;
  final double yuk;
  final double? en;
  final Alignment yer;

  /// Fotoğrafın önündeki kesilmiş kişi.
  final String? on;
  const _Foto(
    this.yol, {
    required this.etiket,
    required this.yuk,
    this.en,
    this.yer = Alignment.center,
    this.on,
  });

  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: BorderRadius.circular(18),
    child: SizedBox(
      width: en ?? double.infinity,
      height: yuk,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            yol,
            fit: BoxFit.cover,
            alignment: yer,
            cacheWidth: en == null ? 1060 : 480,
            excludeFromSemantics: true,
          ),
          if (on != null)
            Positioned(
              left: -16,
              right: -4,
              bottom: -12,
              child: Image.asset(
                on!,
                fit: BoxFit.fitWidth,
                cacheWidth: 500,
                excludeFromSemantics: true,
              ),
            ),
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0x000F131A), Color(0xC70F131A)],
                stops: [.52, 1],
              ),
            ),
          ),
          PositionedDirectional(
            start: 12,
            end: 8,
            bottom: 10,
            child: TekSatir(etiket, yazi(14.5, k: 650, sat: 1.2)),
          ),
        ],
      ),
    ),
  );
}

class _Satir extends StatelessWidget {
  final String resim, etiket, ad, metin;
  final String? on;
  final Alignment yer;
  const _Satir({
    required this.resim,
    required this.etiket,
    required this.ad,
    required this.metin,
    required this.yer,
    this.on,
  });

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 24),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _Foto(resim, etiket: etiket, en: 116, yuk: 156, yer: yer, on: on),
        const SizedBox(width: 16),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(context.sayi(ad), style: baslik(20)),
                const SizedBox(height: 5),
                Text(context.sayi(metin), style: ince(14.5, _soluk)),
              ],
            ),
          ),
        ),
      ],
    ),
  );
}

/// Bütçe sayfası. `kButceGoster` ile gizli; açılırsa eksiksiz çalışır.
class ButceSayfasi extends StatelessWidget {
  final BaslangicDurum d;
  const ButceSayfasi(this.d, {super.key});

  @override
  Widget build(BuildContext context) {
    final l = d.l;
    final satirlar = [
      (l.obBudgetLocalTitle, l.obBudgetLocalDesc),
      (l.obBudgetWeekTitle, l.obBudgetWeekDesc),
      (l.obBudgetAllTitle, l.obBudgetAllDesc),
    ];
    return SoruSayfasi(
      baslik_: l.obBudgetTitle,
      alt: l.obBudgetDesc,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (d.haftalikFiyat != null)
            Text(
              context.sayi(l.obBudgetWeek(d.haftalikFiyat!)),
              style: baslik(22),
            ),
          if (d.denemeGunu != null) ...[
            const SizedBox(height: 4),
            Text(
              context.sayi(l.obBudgetTrial('${d.denemeGunu}')),
              style: ince(15.5),
            ),
          ],
          for (final (ad, metin) in satirlar) ...[
            const SizedBox(height: 22),
            _Yazi(ad, metin),
          ],
        ],
      ),
    );
  }
}
