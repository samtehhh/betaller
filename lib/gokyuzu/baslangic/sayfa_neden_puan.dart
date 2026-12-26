import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../parcalar.dart';
import '../puan.dart';
import '../tema.dart';
import 'durum.dart';
import 'gok.dart' show belir;
import 'ortak.dart';

/// Puan sayfası. Sistemin penceresi kendiliğinden gelir; iki düğme ondan
/// sonra belirir, sayfa aynı anda iki kez sormasın.
class PuanSayfasi extends StatelessWidget {
  final BaslangicDurum d;
  const PuanSayfasi(this.d, {super.key});

  @override
  Widget build(BuildContext context) {
    final l = d.l, acik = d.puanDugmeleri;
    final kisa = kisaEkran(context);
    final soru = SoruSayfasi(
      baslik_: l.obRateTitle,
      alt: l.obRateDesc,
      kayar: false,
      ara: kisa ? 10 : 14,
      dipYuk: 112,
      dip: IgnorePointer(
        ignoring: !acik,
        child: ExcludeSemantics(
          excluding: !acik,
          child: AnimatedOpacity(
            opacity: acik ? 1 : 0,
            duration: MediaQuery.disableAnimationsOf(context)
                ? Duration.zero
                : const Duration(milliseconds: 320),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                AnaDugme(l.obRateCta, dokun: d.puanVer),
                const SizedBox(height: 4),
                SessizDugme(l.obRateLater, dokun: d.puanSonra),
              ],
            ),
          ),
        ),
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          const Positioned.fill(child: _Yuz()),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Align(
              alignment: AlignmentDirectional.topStart,
              child: PuanLevhasi(yildiz: kisa ? 37 : 42, canli: true),
            ),
          ),
        ],
      ),
    );
    return Stack(
      children: [
        Positioned.fill(bottom: 96, child: _Batim(d.sayfa)),
        Positioned.fill(child: soru),
      ],
    );
  }
}

/// Ana düğmenin altındaki ikinci yol: yüzeysiz, 52 dp.
class SessizDugme extends StatelessWidget {
  final String ad;
  final VoidCallback? dokun;
  const SessizDugme(this.ad, {super.key, required this.dokun});
  @override
  Widget build(BuildContext context) => Basilir(
    dokun: dokun,
    etiket: ad,
    child: Container(
      height: 52,
      width: double.infinity,
      alignment: Alignment.center,
      child: ExcludeSemantics(
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            context.sayi(ad),
            maxLines: 1,
            style: yazi(16.5, k: 640, renk: const Color(0xFFD4D0C8)),
          ),
        ),
      ),
    ),
  );
}

/// Gün batımı: soruların göğü düğmelere kadar aydınlanır. Sayfa kayarken gök
/// yerinde durur, yalnız belirir.
class _Batim extends StatelessWidget {
  final PageController sayfa;
  const _Batim(this.sayfa);
  @override
  Widget build(BuildContext context) {
    final z = MediaQuery.sizeOf(context);
    final ters = Directionality.of(context) == TextDirection.rtl;
    return IgnorePointer(
      child: AnimatedBuilder(
        animation: sayfa,
        builder: (_, _) {
          final uzak = sayfa.hasClients && sayfa.position.haveDimensions
              ? Soru.rate.index - (sayfa.page ?? 0.0 + Soru.rate.index)
              : 0.0;
          return Transform.translate(
            offset: Offset((ters ? 1 : -1) * uzak * z.width, 0),
            child: Image.asset(
              'assets/gokyuzu/levha-boyum.webp',
              fit: BoxFit.cover,
              alignment: Alignment.bottomCenter,
              opacity: AlwaysStoppedAnimation((1 - uzak.abs()).clamp(0.0, 1.0)),
              gaplessPlayback: true,
              excludeFromSemantics: true,
            ),
          );
        },
      ),
    );
  }
}

/// Uygulamanın yüzü batan güne bakar. Omuzları düğmelerin arkasında zemine
/// karışır.
class _Yuz extends StatelessWidget {
  const _Yuz();
  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, k) {
      const oran = 1304 / 1400;
      final boy = math.min(k.maxHeight - 56, (k.maxWidth + 90) / oran);
      if (boy < 120) return const SizedBox.shrink();
      final en = boy * oran;
      return Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            // Baş görselin sağ yarısında; sola çekilince baktığı yer açılır.
            // Omuz ekranın kenarında biter, boşlukta kesilmez.
            left: math.min(
              k.maxWidth * .47 - en * .56,
              (k.maxWidth - MediaQuery.sizeOf(context).width) / 2,
            ),
            bottom: -SoruDibi.pay - 26,
            width: en,
            child: Image.asset(
              'assets/gokyuzu/profil.webp',
              fit: BoxFit.fitWidth,
              cacheWidth: (en * MediaQuery.devicePixelRatioOf(context)).round(),
              frameBuilder: belir,
              gaplessPlayback: true,
              excludeFromSemantics: true,
            ),
          ),
          Positioned(
            left: -Olcu.kenar * 20,
            right: -Olcu.kenar * 20,
            bottom: -SoruDibi.pay - 27,
            height: boy * .4,
            child: const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0x000F131A), Color(0x8C0F131A), Renk.zemin],
                  stops: [0, .6, 1],
                ),
              ),
            ),
          ),
        ],
      );
    },
  );
}
