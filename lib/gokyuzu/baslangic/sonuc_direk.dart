import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../widgets/height_silhouette.dart' show CensoredText;
import '../ekranlar/olc_direk.dart';
import '../tema.dart';

/// Direğin henüz boyanmamış kısmı: aynı hizadaki bantlar, yalnız çelik.
void celikCiz(
  Canvas c,
  Rect r, {
  required double ustDeger,
  required double cm,
  required double bant,
}) {
  if (r.height <= 0) return;
  c.save();
  c.clipRect(r);
  c.drawRect(r, Paint()..color = const Color(0xFF4A5467));
  final koyu = Paint()..color = const Color(0xFF3A4351);
  for (var b = (ustDeger / bant).ceil() + 1; ; b--) {
    final y = r.top + (ustDeger - b * bant) * cm;
    if (y > r.bottom) break;
    if (b.isEven) {
      c.drawRect(Rect.fromLTWH(r.left, y, r.width, bant * cm), koyu);
    }
  }
  if (DirekResim.golge case final g?) resimCiz(c, g, r);
  if (DirekResim.parla case final p?) resimCiz(c, p, r, saydam: .55);
  c.restore();
}

/// Direkteki bir boy: adı, yazılışı ve yeri.
class DirekIzi {
  final double cm;
  final String ad, deger;
  const DirekIzi({required this.cm, required this.ad, required this.deger});
}

/// Bugünden varılacak yere: direk bugünkü boya kadar boyalı, üstü çelik.
/// İki çizginin arası gerçek ölçekte; soldaki kısa çentikler 1 cm (inçte 1).
class BoyDiregi extends StatefulWidget {
  final DirekIzi simdi, ust;

  /// Direğin öteki yanına yazılan boy (hayalindeki).
  final DirekIzi? yan;

  /// İki çizginin arasına yazılan fark.
  final String? fark;
  final bool inc;
  final double yuk;

  /// Üst çizginin değerinin puntosu.
  final double punto;
  const BoyDiregi({
    super.key,
    required this.simdi,
    required this.ust,
    this.yan,
    this.fark,
    this.inc = false,
    this.yuk = 280,
    this.punto = 64,
  });

  @override
  State<BoyDiregi> createState() => _BoyDiregiState();
}

class _BoyDiregiState extends State<BoyDiregi>
    with SingleTickerProviderStateMixin {
  late final _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1300),
  );
  late final _yuksel = CurvedAnimation(
    parent: _c,
    curve: const Interval(.12, .86, curve: Hareket.agir),
  );
  late final _son = CurvedAnimation(
    parent: _c,
    curve: const Interval(.55, 1, curve: Curves.easeOut),
  );
  bool _basladi = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_basladi) return;
    _basladi = true;
    DirekResim.yukle();
    MediaQuery.disableAnimationsOf(context) ? _c.value = 1 : _c.forward();
  }

  @override
  void dispose() {
    _yuksel.dispose();
    _son.dispose();
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Directionality(
    // Direk hep sağda, sayılar solunda; Arapçada da birim sayıdan sonra.
    textDirection: TextDirection.ltr,
    child: MediaQuery.withClampedTextScaling(
      maxScaleFactor: 1.15,
      child: Builder(builder: _kur),
    ),
  );

  Widget _kur(BuildContext context) {
    final w = widget;
    final olcek = math.max(1, MediaQuery.textScalerOf(context).scale(10) / 10);
    final ust = (w.punto + 30) * olcek, alt = 92.0;
    // Üst çizginin yazısı ve ondan yüksek olabilen yan çizgi sığsın;
    // artan yükseklik boşluk olarak kalmasın.
    final farkUst = math.max(.5, w.ust.cm - w.simdi.cm);
    final farkYan = math.max(.0, (w.yan?.cm ?? 0) - w.simdi.cm);
    final cm = math
        .min(
          (w.yuk - ust - alt) / farkUst,
          farkYan > 0 ? (w.yuk - 8 - alt) / farkYan : double.infinity,
        )
        .clamp(.8, 15.0);
    final yuk = alt + math.max(ust + farkUst * cm, 8 + farkYan * cm);
    final ySimdi = yuk - alt;
    double y(double b) => ySimdi - (b - w.simdi.cm) * cm;
    final yUst = y(w.ust.cm);
    const adStil = Color(0xFFE3DCCF);
    return LayoutBuilder(
      builder: (_, k) {
        const en = 58.0;
        final yanEn = w.yan == null ? 14.0 : math.min(96.0, k.maxWidth * .26);
        final sol = k.maxWidth - yanEn - en;
        Widget tek(
          Widget c, [
          AlignmentGeometry a = AlignmentDirectional.bottomStart,
        ]) => FittedBox(fit: BoxFit.scaleDown, alignment: a, child: c);
        return SizedBox(
          height: yuk,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned.fill(
                child: RepaintBoundary(
                  child: CustomPaint(
                    painter: _DirekBoya(
                      yuksel: _yuksel,
                      sol: sol,
                      en: en,
                      ySimdi: ySimdi,
                      yUst: yUst,
                      yYan: w.yan == null ? null : y(w.yan!.cm),
                      simdi: w.simdi.cm,
                      cm: cm,
                      inc: w.inc,
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 0,
                width: sol - 14,
                bottom: yuk - yUst + 4,
                child: FadeTransition(
                  opacity: _son,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        w.ust.ad,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: yazi(16, k: 620, renk: adStil, sat: 1.2),
                      ),
                      tek(
                        CensoredText(
                          w.ust.deger,
                          style: dar(w.punto, k: 850, g: 66, sat: .98),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              if (w.fark != null && ySimdi - yUst >= 34)
                Positioned(
                  left: 0,
                  width: sol - 14,
                  top: yUst,
                  height: ySimdi - yUst,
                  child: Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: FadeTransition(
                      opacity: _son,
                      child: tek(
                        CensoredText(
                          w.fark!,
                          style: dar(24, k: 700, g: 78, renk: Renk.lila),
                        ),
                        AlignmentDirectional.centerStart,
                      ),
                    ),
                  ),
                ),
              Positioned(
                left: 0,
                width: sol - 14,
                top: ySimdi + 7,
                child: tek(
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text(w.simdi.ad, style: yazi(16, k: 620, renk: adStil)),
                      const SizedBox(width: 7),
                      Text(w.simdi.deger, style: dar(30, g: 72)),
                    ],
                  ),
                  AlignmentDirectional.topStart,
                ),
              ),
              if (w.yan case final h?)
                Positioned(
                  left: sol + en + 12,
                  right: 0,
                  top: y(h.cm) + 5,
                  child: FadeTransition(
                    opacity: _son,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        tek(
                          Text(h.deger, style: dar(23, g: 72)),
                          AlignmentDirectional.topStart,
                        ),
                        Text(
                          context.sayi(h.ad),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: yazi(14, k: 560, renk: Renk.ikinci, sat: 1.2),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

class _DirekBoya extends CustomPainter {
  final Animation<double> yuksel;
  final double sol, en, ySimdi, yUst, simdi, cm;
  final double? yYan;
  final bool inc;
  _DirekBoya({
    required this.yuksel,
    required this.sol,
    required this.en,
    required this.ySimdi,
    required this.yUst,
    required this.yYan,
    required this.simdi,
    required this.cm,
    required this.inc,
  }) : super(repaint: Listenable.merge([yuksel, DirekResim.degisti]));

  @override
  void paint(Canvas c, Size z) {
    final t = yuksel.value;
    final tepe = math.min(yUst, yYan ?? yUst);
    final u = ySimdi + (tepe - ySimdi) * t;
    final birim = inc ? 2.54 : 1.0;
    final kac = (inc ? const [1, 2, 4, 6, 12, 24] : const [1, 2, 5, 10, 20, 50])
        .firstWhere((n) => n * birim * cm >= 20, orElse: () => inc ? 24 : 50);
    final bant = kac * birim;
    double deger(double y) => simdi + (ySimdi - y) / cm;

    direkGolgesi(c, Rect.fromLTRB(sol, u, sol + en, z.height), g: .5);
    celikCiz(
      c,
      Rect.fromLTRB(sol, u, sol + en, ySimdi),
      ustDeger: deger(u),
      cm: cm,
      bant: bant,
    );
    direkCiz(
      c,
      Rect.fromLTRB(sol, ySimdi, sol + en, z.height),
      ustDeger: simdi,
      cm: cm,
      bant: bant,
    );
    // Çentikler: her birim bir çizgi, bant başları uzun.
    final p = Paint();
    if (birim * cm >= 4) {
      for (
        var n = (deger(z.height) / birim).ceil();
        n * birim <= deger(u);
        n++
      ) {
        final y = ySimdi - (n * birim - simdi) * cm;
        final uzun = n % kac == 0;
        p.color = Renk.kemik.withValues(alpha: uzun ? .8 : .36);
        final h = uzun ? 10.0 : 5.0;
        c.drawRect(Rect.fromLTWH(sol - 4 - h, y - .75, h, 1.5), p);
      }
    }
    // Ayağı zemine karışır.
    final perde = Rect.fromLTRB(
      sol - 18,
      z.height - 58,
      sol + en + 6,
      z.height + 14,
    );
    c.drawRect(
      perde,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0x000F131A), Renk.zemin],
          stops: [0, .78],
        ).createShader(perde),
    );
    final cek = ((t - .5) / .5).clamp(0.0, 1.0);
    fircaCizgisi(c, sol + en, 0, yUst, renk: Renk.kemik, kalin: 3.6, f: cek);
    if (yYan case final y?) {
      fircaCizgisi(c, sol, z.width, y, renk: Renk.kemik, kalin: 3, f: cek);
    }
    c.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTRB(0, ySimdi - 2.25, sol + en + 7, ySimdi + 2.25),
        const Radius.circular(2.25),
      ),
      p..color = Renk.mor2,
    );
  }

  @override
  bool shouldRepaint(_DirekBoya e) =>
      e.sol != sol ||
      e.ySimdi != ySimdi ||
      e.yUst != yUst ||
      e.yYan != yYan ||
      e.simdi != simdi ||
      e.cm != cm ||
      e.inc != inc;
}
