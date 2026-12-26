// BAŞLANGIÇ SORULARININ ORTAK PARÇALARI
//
// Her sayfa dosyası tek işlev açar: `Widget boySayfasi(Soru s, BaslangicDurum
// d)`. Ekran onu bir `ListenableBuilder` içinde çağırır: `d`de ne değişirse
// açık sayfa kendiliğinden yeniden kurulur, `setState` gerekmez. Metinler
// `d.l` (AppLocalizations), hareket azaltma `d.hareketAz`.
//
// Kalıp:
//   SoruSayfasi(
//     baslik_: d.l.obWhyTitle,
//     alt: d.l.obWhySubtitle,
//     child: Column(children: [
//       SecenekListesi(secenekler: [...], secili: d.nedenler.contains,
//         sec: d.nedenSec),
//       Karsilik(metin),
//     ]),
//   )
//
// * SoruSayfasi başlığın, kenarın ve alt düğmenin yerini sabitler. İçerik
//   kayar; alet ekranı (direk, şerit) kalan yüksekliği doldursun istersen
//   `kayar: false` ver, child o zaman bütün boşluğu alır. Çocuklar zaten
//   20 kenar payının içindedir; kenardan kenara çizim için `TamEn`.
// * Alt düğme ekranındır (`BaslangicEkrani`). Kendi düğmesi olan üç sayfa
//   (pastHeights, rate, notifications) `dip:` verir ve boyunu `dipYuk` ile
//   söyler (56'lık düğme + 4 + 52'lik ikinci düğme = 112); aynı yere, aynı
//   payla konur.
// * Akış testi metinlerle ve şu anahtarlarla yürür, koru:
//   `ebeveyn-bilinmiyor-baba` / `-anne` (BilmiyorumSatiri).
// * SecenekSatiri/SecenekListesi: seçince kemik yüz + mürekkep yazı + tik.
//   Simge istenirse `simge: (renk) => Simge(Cizim.zil, renk: renk)`.
// * Karsilik: BeTaller'ın cevaba verdiği söz. null verilirse yer kaplamaz,
//   yenisi gelince görünecek kadar kaydırır. Listenin en altına konur.
// * BilmiyorumSatiri: yüzeysiz onay satırı ("Bilmiyorum", "Emin değilim").
// Aletler ortak_alet.dart'ta, bu dosyadan dışa açılır:
// * SayiCetveli + BuyukDeger: yatay cetvelle sayı seçme (kilo, ayakkabı,
//   protein, kalori). Titreşimi kendisi verir.
// * Cark/CarkYuvasi: tekerlekler. BildirimKagidi: kilit ekranındaki bildirim.
// * Kısa ekranda (iPhone SE) `kisaEkran(context)` true döner: boşlukları kıs.
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../utils/haptics.dart';
import '../../utils/text_case.dart';
import '../parcalar.dart';
import '../tema.dart';

export 'ortak_alet.dart';

/// 375×667 gibi ekranlar.
bool kisaEkran(BuildContext c) => MediaQuery.sizeOf(c).height < 700;

/// Çevirilerde büyük harfle duran kısa etiketleri cümle yazımına çevirir:
/// "KRİTİK PENCERE" → "Kritik pencere".
String cumle(BuildContext c, String s) {
  if (s.length < 2 || s != s.upperIn(c)) return s;
  final dil = Localizations.localeOf(c).languageCode;
  // Almancada ad büyük harfle başlar: "Kritisches Zeitfenster".
  if (dil == 'de') {
    return [
      for (final k in s.toLowerCase().split(' '))
        k.isEmpty ? k : k[0].toUpperCase() + k.substring(1),
    ].join(' ');
  }
  final kucuk = dil == 'tr'
      ? s.replaceAll('I', 'ı').replaceAll('İ', 'i').toLowerCase()
      : s.toLowerCase();
  return kucuk.characters.first.upperIn(c) +
      kucuk.characters.skip(1).toString();
}

/// Başlığın başladığı yer: güvenli alan + düğme sırası + boşluk.
double soruUstu(BuildContext c) =>
    MediaQuery.viewPaddingOf(c).top + (kisaEkran(c) ? 58 : 64);

/// Alt düğmenin altındaki pay; klavye açıkken güvenli alan sayılmaz.
double _dipPay(BuildContext c) =>
    math.max(16, MediaQuery.paddingOf(c).bottom + 8);

/// Ekranın dibine sabit düğme alanı: içerik altına girerken söner.
class SoruDibi extends StatelessWidget {
  final Widget child;
  const SoruDibi({super.key, required this.child});

  /// İçeriğin düğmenin üstünde sönmeye başladığı pay.
  static const pay = 16.0;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: const BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Color(0x000F131A), Color(0xE60F131A), Renk.zemin],
        stops: [0, .1, .18],
      ),
    ),
    child: Center(
      heightFactor: 1,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: Olcu.enGenis),
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            Olcu.kenar,
            pay,
            Olcu.kenar,
            _dipPay(context),
          ),
          child: child,
        ),
      ),
    ),
  );
}

/// Bir sorunun iskeleti: başlık göğün üstünde hep aynı yerde, altında içerik.
class SoruSayfasi extends StatefulWidget {
  final String baslik_;
  final String? alt;

  /// [alt] yerine geçen hazır parça.
  final Widget? altParca;
  final Widget child;

  /// false: içerik kaymaz, başlıkla düğme arasındaki boşluğu doldurur.
  final bool kayar;

  /// Sayfanın kendi düğmeleri ve yaklaşık yükseklikleri.
  final Widget? dip;
  final double dipYuk;

  /// Başlık ile içerik arası.
  final double? ara;

  const SoruSayfasi({
    super.key,
    required this.baslik_,
    this.alt,
    this.altParca,
    required this.child,
    this.kayar = true,
    this.dip,
    this.dipYuk = 56,
    this.ara,
  });

  @override
  State<SoruSayfasi> createState() => _SoruSayfasiState();
}

class _SoruSayfasiState extends State<SoruSayfasi> {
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
    final kisa = kisaEkran(context);
    final ust = soruUstu(context);
    final altPay = widget.dipYuk + _dipPay(context);
    final bas = [
      Semantics(
        header: true,
        child: Text(
          context.sayi(widget.baslik_),
          style: baslik(kisa ? 29 : 34),
        ),
      ),
      if (widget.altParca != null || widget.alt != null) ...[
        SizedBox(height: kisa ? 6 : 8),
        widget.altParca ??
            Text(
              context.sayi(widget.alt!),
              style: yazi(
                kisa ? 15 : 16,
                k: 500,
                renk: const Color(0xFFE3DCCF),
                sat: 1.35,
              ),
            ),
      ],
      SizedBox(height: widget.ara ?? (kisa ? 16 : 18)),
    ];
    Widget sigdir(Widget c) => Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: Olcu.enGenis),
        child: SizedBox(width: double.infinity, child: c),
      ),
    );
    final govde = widget.kayar
        ? SingleChildScrollView(
            controller: _k,
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            child: sigdir(
              Padding(
                padding: EdgeInsets.fromLTRB(
                  Olcu.kenar,
                  ust,
                  Olcu.kenar,
                  SoruDibi.pay + 2,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [...bas, widget.child],
                ),
              ),
            ),
          )
        : sigdir(
            Padding(
              padding: EdgeInsets.fromLTRB(
                Olcu.kenar,
                ust,
                Olcu.kenar,
                SoruDibi.pay,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ...bas,
                  Expanded(child: widget.child),
                ],
              ),
            ),
          );
    return Stack(
      children: [
        // Uzun sayfa kaydıkça gök kararır; yazılar parlak göğe binmez.
        if (widget.kayar)
          Positioned.fill(
            child: IgnorePointer(
              child: ValueListenableBuilder<double>(
                valueListenable: _y,
                builder: (_, v, _) => ColoredBox(
                  color: Renk.zemin.withValues(
                    alpha: .94 * yumusak(v, 20, 260),
                  ),
                ),
              ),
            ),
          ),
        Positioned.fill(bottom: altPay, child: govde),
        if (widget.kayar) _UstOrtu(_y),
        if (widget.dip != null)
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: SoruDibi(child: widget.dip!),
          ),
      ],
    );
  }
}

/// İçerik düğme sırasının altına kayınca beliren örtü.
class _UstOrtu extends StatelessWidget {
  final ValueNotifier<double> y;
  const _UstOrtu(this.y);
  @override
  Widget build(BuildContext context) => Positioned(
    left: 0,
    right: 0,
    top: 0,
    child: IgnorePointer(
      child: ValueListenableBuilder<double>(
        valueListenable: y,
        builder: (_, v, _) {
          final g = yumusak(v, 4, 44);
          if (g == 0) return const SizedBox.shrink();
          return SizedBox(
            height: soruUstu(context) + 6,
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Renk.zemin.withValues(alpha: g),
                    Renk.zemin.withValues(alpha: g * .96),
                    Renk.zemin.withValues(alpha: 0),
                  ],
                  stops: const [0, .74, 1],
                ),
              ),
            ),
          );
        },
      ),
    ),
  );
}

/// Kenar payının dışına, ekranın iki ucuna kadar uzanan parça.
class TamEn extends StatelessWidget {
  final Widget child;
  final double yuk;
  const TamEn({super.key, required this.yuk, required this.child});
  @override
  Widget build(BuildContext context) => SizedBox(
    height: yuk,
    child: LayoutBuilder(
      builder: (_, k) => OverflowBox(
        maxWidth: k.maxWidth + 2 * Olcu.kenar,
        minWidth: k.maxWidth + 2 * Olcu.kenar,
        child: child,
      ),
    ),
  );
}

// ─────────────────────────────────────────────────────────────────────────
// Seçenekler
// ─────────────────────────────────────────────────────────────────────────

/// Tek cevap. Seçilince kemiğe döner, sağında tik kalır.
class SecenekSatiri extends StatelessWidget {
  final String ad;
  final String? alt;
  final bool secili;
  final VoidCallback dokun;

  /// Yazının renginde çizilen sade simge.
  final Widget Function(Color renk)? simge;

  /// En az yükseklik; az seçenekli sayfada satırlar büyür.
  final double yuk;
  const SecenekSatiri({
    super.key,
    this.yuk = 58,
    required this.ad,
    this.alt,
    required this.secili,
    required this.dokun,
    this.simge,
  });

  @override
  Widget build(BuildContext context) => Basilir(
    etiket: alt == null ? ad : '$ad, $alt',
    secili: secili,
    titre: false,
    dokun: () {
      Haptics.select();
      dokun();
    },
    child: TweenAnimationBuilder<double>(
      tween: Tween(end: secili ? 1 : 0),
      duration: MediaQuery.disableAnimationsOf(context)
          ? Duration.zero
          : const Duration(milliseconds: 260),
      curve: Hareket.agir,
      builder: (_, v, _) {
        final renk = Color.lerp(Renk.kemik, Renk.murekkep, v)!;
        return CustomPaint(
          painter: YuzeyBoya(
            renkler: [
              Color.lerp(const Color(0xFF2A3240), const Color(0xFFFBF6EC), v)!,
              Color.lerp(const Color(0xFF212833), const Color(0xFFE9E0CF), v)!,
            ],
            duraklar: null,
            kose: 16,
            isik: .16 + .74 * v,
            golge: .3,
            altKoyu: .2,
          ),
          child: Container(
            constraints: BoxConstraints(minHeight: yuk),
            padding: const EdgeInsetsDirectional.fromSTEB(18, 9, 14, 9),
            child: ExcludeSemantics(
              child: Row(
                children: [
                  if (simge != null) ...[
                    simge!(
                      Color.lerp(const Color(0xFFC9C5BC), Renk.murekkep, v)!,
                    ),
                    const SizedBox(width: 14),
                  ],
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          context.sayi(ad),
                          style: alt == null
                              ? yazi(16.5, k: 620, renk: renk, sat: 1.22)
                              : dar(26, g: 75, renk: renk, sat: 1.1),
                        ),
                        if (alt != null)
                          Text(
                            context.sayi(alt!),
                            style: yazi(
                              14.5,
                              k: 500,
                              renk: Color.lerp(
                                Renk.ikinci,
                                const Color(0xFF4B5260),
                                v,
                              )!,
                              sat: 1.25,
                            ),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Tik(acik: secili),
                ],
              ),
            ),
          ),
        );
      },
    ),
  );
}

/// Bir seçenek: kimlik, yazı, isteğe bağlı alt yazı ve simge.
typedef SecenekVeri = ({
  String id,
  String ad,
  String? alt,
  Widget Function(Color renk)? simge,
});

class SecenekListesi extends StatelessWidget {
  final List<SecenekVeri> secenekler;
  final bool Function(String id) secili;
  final ValueChanged<String> sec;
  const SecenekListesi({
    super.key,
    required this.secenekler,
    required this.secili,
    required this.sec,
  });

  @override
  Widget build(BuildContext context) {
    final kisa = kisaEkran(context);
    final ara = kisa ? 7.0 : 8.0;
    final yuk = secenekler.length < 4 && !kisa ? 76.0 : 58.0;
    return Column(
      children: [
        for (final (i, s) in secenekler.indexed)
          Padding(
            padding: EdgeInsets.only(top: i == 0 ? 0 : ara),
            child: SecenekSatiri(
              key: ValueKey('secenek-${s.id}'),
              ad: s.ad,
              alt: s.alt,
              simge: s.simge,
              yuk: yuk,
              secili: secili(s.id),
              dokun: () => sec(s.id),
            ),
          ),
      ],
    );
  }
}

/// "Bilmiyorum" satırı: yüzeyi yok, solunda onay kutusu. [alt] yalnız
/// seçiliyken açılır.
class BilmiyorumSatiri extends StatelessWidget {
  final String ad;
  final String? alt;
  final bool secili;
  final ValueChanged<bool> sec;
  const BilmiyorumSatiri({
    super.key,
    required this.ad,
    this.alt,
    required this.secili,
    required this.sec,
  });

  @override
  Widget build(BuildContext context) => Basilir(
    etiket: ad,
    secili: secili,
    titre: false,
    gomul: 1,
    dokun: () {
      Haptics.select();
      sec(!secili);
    },
    child: Container(
      constraints: const BoxConstraints(minHeight: 52),
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Tik(acik: secili),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ExcludeSemantics(
                  child: Text(
                    context.sayi(ad),
                    style: yazi(16, k: 600, sat: 1.25),
                  ),
                ),
                if (alt != null)
                  AnimatedSize(
                    duration: MediaQuery.disableAnimationsOf(context)
                        ? Duration.zero
                        : Hareket.kisa,
                    curve: Hareket.agir,
                    alignment: AlignmentDirectional.topStart,
                    child: secili
                        ? Padding(
                            padding: const EdgeInsets.only(top: 2),
                            child: Text(context.sayi(alt!), style: ince(14.5)),
                          )
                        : const SizedBox(width: double.infinity),
                  ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

/// BeTaller'ın son cevaba verdiği söz: uygulamanın simgesi ve cümle.
/// [metin] null ise yer kaplamaz; değişince görünür olacak kadar kaydırır.
class Karsilik extends StatefulWidget {
  final String? metin;

  /// Üstteki parçayla arası.
  final double ust;
  const Karsilik(this.metin, {super.key, this.ust = 14});
  @override
  State<Karsilik> createState() => _KarsilikState();
}

class _KarsilikState extends State<Karsilik> {
  @override
  void didUpdateWidget(Karsilik e) {
    super.didUpdateWidget(e);
    final m = widget.metin;
    if (m == null || m.isEmpty || m == e.metin) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || Scrollable.maybeOf(context) == null) return;
      Scrollable.ensureVisible(
        context,
        duration: MediaQuery.disableAnimationsOf(context)
            ? Duration.zero
            : const Duration(milliseconds: 360),
        curve: Hareket.agir,
        alignmentPolicy: ScrollPositionAlignmentPolicy.keepVisibleAtEnd,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final m = widget.metin;
    final bos = m == null || m.isEmpty;
    final Widget ic = bos
        ? const SizedBox(key: ValueKey(''), width: double.infinity)
        : Padding(
            key: ValueKey(m),
            // Alttaki pay düğmenin üstündeki sönmenin yeridir.
            padding: EdgeInsets.only(top: widget.ust, bottom: 16),
            child: Semantics(
              liveRegion: true,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(9),
                    child: Image.asset(
                      'assets/gokyuzu/ikon.webp',
                      width: 34,
                      height: 34,
                      cacheWidth: 102,
                      fit: BoxFit.cover,
                      excludeFromSemantics: true,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 1),
                      child: Text(
                        context.sayi(m),
                        style: yazi(15.5, k: 520, sat: 1.38),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
    if (MediaQuery.disableAnimationsOf(context)) return ic;
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 380),
      reverseDuration: const Duration(milliseconds: 120),
      switchInCurve: const Interval(.2, 1, curve: Hareket.agir),
      layoutBuilder: (simdi, eski) => Stack(
        alignment: AlignmentDirectional.topStart,
        children: [...eski, ?simdi],
      ),
      transitionBuilder: (c, a) => AnimatedBuilder(
        animation: a,
        builder: (_, c) => Opacity(
          opacity: a.value.clamp(0, 1),
          child: Transform.translate(
            offset: Offset(0, 12 * (1 - a.value)),
            child: c,
          ),
        ),
        child: c,
      ),
      child: ic,
    );
  }
}
