import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../utils/haptics.dart';
import '../parcalar.dart';
import '../tema.dart';

// ─────────────────────────────────────────────────────────────────────────
// Sayı aletleri
// ─────────────────────────────────────────────────────────────────────────

/// Aletin üstündeki dev sayı ve yanında küçük birimi.
class BuyukDeger extends StatelessWidget {
  final String sayi;
  final String? birim;
  final double punto;

  /// "Bilmiyorum" seçiliyken sönük.
  final bool sonuk;
  const BuyukDeger(
    this.sayi, {
    super.key,
    this.birim,
    this.punto = 104,
    this.sonuk = false,
  });

  @override
  Widget build(BuildContext context) => FittedBox(
    fit: BoxFit.scaleDown,
    child: Text.rich(
      TextSpan(
        children: [
          TextSpan(
            text: sayi,
            style: dar(
              punto,
              k: 850,
              g: 64,
              renk: sonuk ? const Color(0xFF515966) : Renk.kemik,
              sat: .95,
            ),
          ),
          if (birim != null)
            TextSpan(
              text: '\u00A0$birim',
              style: yazi(
                punto * .21,
                k: 620,
                renk: sonuk ? const Color(0xFF515966) : Renk.ikinci,
              ),
            ),
        ],
      ),
      // "170 cm" soldan sağa, "7.5 ساعات" sağdan sola.
      textDirection: yaziYonu(birim ?? sayi),
      maxLines: 1,
      textScaler: TextScaler.noScaling,
    ),
  );
}

/// Yatay cetvel: sürükleyince kayar, bırakınca ağırca en yakın adıma oturur,
/// dokunulan yere gider. Ortadaki mor çizgi seçilen değer.
class SayiCetveli extends StatefulWidget {
  final double deger;
  final double enAz, enCok, adim;
  final ValueChanged<double> sec;

  /// Kaç adımda bir uzun, yazılı çentik; kaç adımda bir orta boy çentik.
  final int buyuk;
  final int? orta;

  /// Uzun çentiğin altındaki yazı.
  final String Function(double) yaz;

  /// Ekran okuyucunun okuduğu değer.
  final String? okunan;
  final String? etiket;

  /// Bir adımın eni.
  final double px;

  /// "Bilmiyorum" seçiliyken sönük durur; dokununca yine çalışır.
  final bool sonuk;

  const SayiCetveli({
    super.key,
    required this.deger,
    required this.enAz,
    required this.enCok,
    required this.adim,
    required this.sec,
    required this.yaz,
    this.buyuk = 10,
    this.orta = 5,
    this.okunan,
    this.etiket,
    this.px = 11,
    this.sonuk = false,
  });

  @override
  State<SayiCetveli> createState() => _SayiCetveliState();
}

class _SayiCetveliState extends State<SayiCetveli>
    with SingleTickerProviderStateMixin {
  int _sira(double v) => ((v - widget.enAz) / widget.adim).round();
  int get _son => _sira(widget.enCok);

  late int _i = _sira(widget.deger);
  late final _c = AnimationController.unbounded(
    vsync: this,
    value: _i.toDouble(),
  );
  bool _tut = false;

  @override
  void didUpdateWidget(SayiCetveli e) {
    super.didUpdateWidget(e);
    if (e.enAz != widget.enAz || e.adim != widget.adim) {
      _i = _sira(widget.deger);
      _c.value = _i.toDouble();
    } else if (!_tut && _sira(widget.deger) != _i) {
      _i = _sira(widget.deger);
      _git(_i);
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  void _git(int i) => _c.animateTo(
    i.toDouble(),
    duration: MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : Hareket.orta,
    curve: Hareket.agir,
  );

  void _bildir(int i) {
    if (i == _i) return;
    _i = i;
    Haptics.select();
    widget.sec(widget.enAz + i * widget.adim);
  }

  void _al(int i) {
    final h = i.clamp(0, _son);
    _bildir(h);
    _git(h);
  }

  @override
  Widget build(BuildContext context) {
    final yon = Directionality.of(context) == TextDirection.rtl ? -1.0 : 1.0;
    return Semantics(
      slider: true,
      label: widget.etiket,
      value: widget.okunan ?? widget.yaz(widget.deger),
      increasedValue: widget.yaz(
        math.min(widget.enCok, widget.deger + widget.adim),
      ),
      decreasedValue: widget.yaz(
        math.max(widget.enAz, widget.deger - widget.adim),
      ),
      onIncrease: () => _al(_i + 1),
      onDecrease: () => _al(_i - 1),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onHorizontalDragStart: (_) {
          _tut = true;
          _c.stop();
        },
        onHorizontalDragUpdate: (e) {
          _c.value = (_c.value - yon * e.delta.dx / widget.px).clamp(
            -1.5,
            _son + 1.5,
          );
          _bildir(_c.value.round().clamp(0, _son));
        },
        onHorizontalDragEnd: (e) {
          _tut = false;
          _al(
            (_c.value - yon * e.velocity.pixelsPerSecond.dx / widget.px * .16)
                .round(),
          );
        },
        onHorizontalDragCancel: () {
          _tut = false;
          _git(_i);
        },
        onTapUp: (e) {
          final k = context.findRenderObject()! as RenderBox;
          _al(
            (_c.value +
                    yon * (e.localPosition.dx - k.size.width / 2) / widget.px)
                .round(),
          );
        },
        child: RepaintBoundary(
          child: CustomPaint(
            size: const Size(double.infinity, 84),
            painter: _SayiBoya(_c, widget, _son, yon),
          ),
        ),
      ),
    );
  }
}

class _SayiBoya extends CustomPainter {
  final Animation<double> c;
  final SayiCetveli w;
  final int son;
  final double yon;
  _SayiBoya(this.c, this.w, this.son, this.yon) : super(repaint: c);

  /// Çentik ve saydamlık (yirmide bir) başına hazır yazı.
  final _tp = <(int, int), TextPainter>{};

  @override
  void paint(Canvas canvas, Size z) {
    final o = z.width / 2;
    final p = Paint();
    canvas.clipRect(Offset.zero & z);
    final kac = o / w.px + 2;
    final ilk = math.max(0, (c.value - kac).floor());
    final bit = math.min(son, (c.value + kac).ceil());
    for (var i = ilk; i <= bit; i++) {
      final x = o + yon * (i - c.value) * w.px;
      final u = ((x - o).abs() / (o * 1.1)).clamp(0.0, 1.0);
      final g = (1 - u * u) * (w.sonuk ? .35 : 1);
      final uzun = i % w.buyuk == 0;
      final orta = w.orta != null && i % w.orta! == 0;
      final h = uzun
          ? 34.0
          : orta
          ? 23.0
          : 12.0;
      p.color = Renk.kemik.withValues(
        alpha:
            g *
            (uzun
                ? .95
                : orta
                ? .7
                : .36),
      );
      canvas.drawRect(Rect.fromLTWH(x - .9, 0, 1.8, h), p);
      if (!uzun) continue;
      final ad = w.yaz(w.enAz + i * w.adim);
      // Kenara gelen sayı kesilmesin, oraya varmadan sönsün.
      final yarim = ad.length * 4.6;
      final sayi =
          ((o - (x - o).abs() - yarim) / 30).clamp(0.0, 1.0) *
          (w.sonuk ? .4 : 1);
      final a = (sayi * 20).round();
      if (a == 0) continue;
      final t = _tp.putIfAbsent(
        (i, a),
        () => TextPainter(
          text: TextSpan(
            text: ad,
            style: yazi(
              16,
              k: 650,
              sat: 1,
              renk: Renk.kemik.withValues(alpha: a / 20),
            ),
          ),
          textDirection: yaziYonu(ad),
        )..layout(),
      );
      t.paint(canvas, Offset(x - t.width / 2, 46));
    }
    p.color = w.sonuk ? Renk.mor2.withValues(alpha: .4) : Renk.mor2;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(o - 2.5, 0, 5, 42),
        const Radius.circular(2.5),
      ),
      p,
    );
  }

  @override
  bool shouldRepaint(_SayiBoya e) =>
      e.w.sonuk != w.sonuk || e.w.enAz != w.enAz || e.w.adim != w.adim;
}

// ─────────────────────────────────────────────────────────────────────────
// Çark
// ─────────────────────────────────────────────────────────────────────────

/// Yan yana çarkların arkasındaki koyu yuva ve üstünde sönen kenarlar.
class CarkYuvasi extends StatelessWidget {
  final double yuk;
  final List<Widget> carklar;
  const CarkYuvasi({super.key, required this.yuk, required this.carklar});
  @override
  Widget build(BuildContext context) => SizedBox(
    height: yuk,
    child: Stack(
      alignment: Alignment.center,
      children: [
        const SizedBox(
          height: Cark.satir + 6,
          width: double.infinity,
          child: CustomPaint(
            painter: YuzeyBoya(
              renkler: [Color(0xFF2E3643), Renk.tus],
              duraklar: null,
              kose: Olcu.dugmeKose,
              isik: .18,
              golge: 0,
              altKoyu: .2,
            ),
          ),
        ),
        Row(children: carklar),
      ],
    ),
  );
}

/// Tek çark. Rakam, ay adı, saat; seçilen satır kemik, ötekiler uzaklaştıkça
/// söner. Dokunulan satır ortaya gelir.
class Cark extends StatelessWidget {
  static const satir = 46.0;
  final FixedExtentScrollController denetci;
  final int adet, secili;
  final String Function(int) yaz;
  final ValueChanged<int> sec;
  final String? etiket;
  const Cark({
    super.key,
    required this.denetci,
    required this.adet,
    required this.secili,
    required this.yaz,
    required this.sec,
    this.etiket,
  });

  void _git(int i) =>
      denetci.animateToItem(i, duration: Hareket.orta, curve: Hareket.agir);

  @override
  Widget build(BuildContext context) => Semantics(
    label: etiket,
    value: yaz(secili),
    increasedValue: secili + 1 < adet ? yaz(secili + 1) : null,
    decreasedValue: secili > 0 ? yaz(secili - 1) : null,
    onIncrease: secili + 1 < adet ? () => _git(secili + 1) : null,
    onDecrease: secili > 0 ? () => _git(secili - 1) : null,
    child: ExcludeSemantics(
      child: ListWheelScrollView.useDelegate(
        controller: denetci,
        itemExtent: satir,
        diameterRatio: 2.4,
        physics: const FixedExtentScrollPhysics(),
        onSelectedItemChanged: (i) {
          Haptics.select();
          sec(i);
        },
        childDelegate: ListWheelChildBuilderDelegate(
          childCount: adet,
          builder: (_, i) {
            final uzak = (i - secili).abs();
            return GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => _git(i),
              child: Center(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    yaz(i),
                    textScaler: TextScaler.noScaling,
                    style: uzak == 0
                        ? dar(28, g: 75)
                        : dar(
                            24,
                            k: 600,
                            g: 75,
                            renk: Renk.ikinci.withValues(
                              alpha: uzak == 1 ? .75 : .38,
                            ),
                          ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    ),
  );
}

// ─────────────────────────────────────────────────────────────────────────
// Bildirim
// ─────────────────────────────────────────────────────────────────────────

/// Telefona düşen bildirimin kendisi: simge, uygulama adı, ne zaman, başlık,
/// metin. Uygulamanın gerçekten yolladığı sözlerle doldurulur.
class BildirimKagidi extends StatelessWidget {
  final String baslik_, metin;

  /// "şimdi"
  final String zaman;
  const BildirimKagidi({
    super.key,
    required this.baslik_,
    required this.metin,
    required this.zaman,
  });

  @override
  Widget build(BuildContext context) {
    final kucuk = yazi(13, k: 560, renk: const Color(0xFF5A606B), sat: 1.2);
    return CustomPaint(
      painter: const YuzeyBoya(
        renkler: [Color(0xFFFBF6EC), Color(0xFFE6DCCA)],
        duraklar: null,
        kose: 20,
        isik: .9,
        golge: .42,
        altKoyu: .18,
      ),
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(13, 13, 16, 14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.asset(
                'assets/gokyuzu/ikon.webp',
                width: 42,
                height: 42,
                cacheWidth: 126,
                fit: BoxFit.cover,
                excludeFromSemantics: true,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(child: Text('BeTaller', style: kucuk)),
                      Text(context.sayi(zaman), style: kucuk),
                    ],
                  ),
                  const SizedBox(height: 1),
                  Text(
                    baslik_,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: yazi(16, k: 720, renk: Renk.murekkep, sat: 1.22),
                  ),
                  const SizedBox(height: 1),
                  Text(
                    context.sayi(metin),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: yazi(
                      14.5,
                      k: 480,
                      renk: const Color(0xFF3A414D),
                      sat: 1.3,
                    ),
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
