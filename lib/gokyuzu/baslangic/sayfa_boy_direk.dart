import 'dart:async';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import '../../utils/haptics.dart';
import '../ekranlar/olc_direk.dart';
import '../sahne.dart' show SahneResimleri;
import '../tema.dart';
import 'durum.dart';
import '../../utils/num_format.dart';

// Boy sorularının aleti: Ölç ekranındaki boyalı direk ve mor kol, soru
// boyunda. Kol yerinde durur, direk arkasından kayar.

/// Direkte kalan eski bir çizgi. [deger] santim ya da inç.
typedef BoyIzi = ({double deger, String ad});

/// Aletin yerleşimi; hepsi kutunun boyundan çıkar.
class BoyYeri {
  final Size z;

  /// Sayının puntosu ve üst kenarı.
  final double punto, sayiUst;

  /// Kolun alt kenarı: seçilen boy tam burasıdır.
  final double kol;

  /// Direğin eni.
  static const direk = 88.0;
  static const kalin = 11.0, tutamak = 42.0;
  const BoyYeri._(this.z, this.punto, this.sayiUst, this.kol);

  factory BoyYeri.icin(Size z, double sayiUst) {
    final p = (z.height * .28).clamp(76.0, 112.0);
    return BoyYeri._(z, p, sayiUst, sayiUst + p * .8 + 12 + kalin);
  }

  /// Direğin yanındaki sütunun başı.
  double get yan => direk + 18;
}

/// Dikey direkle boy seçme. Direği ya da kolu sürüklemek, direkte bir yere
/// dokunmak yeter; titreşimi kendisi verir.
class BoyAleti extends StatefulWidget {
  /// Santim ya da toplam inç.
  final int deger, enAz, enCok;
  final bool inc;
  final ValueChanged<int> sec;
  final List<BoyIzi> izler;

  /// Gencin başının tepesi. [kafaKolda] ise hep kolun altındadır.
  final double? kafa;
  final bool kafaKolda;

  /// Kol ile [kafa] arasındaki farkın yazısı: "+13 cm".
  final String? fark;

  /// Kol sayının altını baştan sona çizsin.
  final bool uzunKol;

  /// Bir santimin kaç piksel olduğu.
  final double cmPx;

  /// Sayının üstünde bırakılan yer (birim düğmesi, soru).
  final double sayiUst;
  final String etiket;

  /// Aletin üstündeki parçalar.
  final List<Widget> Function(BoyYeri y)? ustu;

  const BoyAleti({
    super.key,
    required this.deger,
    required this.enAz,
    required this.enCok,
    required this.inc,
    required this.sec,
    required this.etiket,
    this.izler = const [],
    this.kafa,
    this.kafaKolda = false,
    this.fark,
    this.uzunKol = false,
    this.cmPx = 9,
    this.sayiUst = 50,
    this.ustu,
  });

  /// Direğin, gencin ve kolun görselleri. Bir kez açılır, bellekte kalır.
  static Future<void> hazirla() async {
    try {
      await Future.wait([
        DirekResim.yukle(),
        if (_BoyAletiState._profil == null)
          SahneResimleri.coz(
            'assets/gokyuzu/profil.webp',
            820,
          ).then((i) => _BoyAletiState._profil = i),
        if (_BoyAletiState._temas == null)
          SahneResimleri.coz(
            'assets/gokyuzu/temas.webp',
            820,
          ).then((i) => _BoyAletiState._temas = i),
      ]);
    } catch (e) {
      debugPrint('Boy aletinin görselleri açılmadı: $e');
    }
  }

  @override
  State<BoyAleti> createState() => _BoyAletiState();
}

class _BoyAletiState extends State<BoyAleti>
    with SingleTickerProviderStateMixin {
  static ui.Image? _profil, _temas;

  late int _i;
  late final _c = AnimationController.unbounded(
    vsync: this,
    value: widget.deger.toDouble(),
  );
  bool _tut = false, _ilk = true;
  int _yon = 1;

  double get _px => widget.inc ? widget.cmPx * 2.54 : widget.cmPx;

  @override
  void initState() {
    super.initState();
    _i = widget.deger;
    unawaited(_yukle());
  }

  Future<void> _yukle() async {
    await BoyAleti.hazirla();
    if (mounted) setState(() {});
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_ilk) return;
    _ilk = false;
    if (MediaQuery.disableAnimationsOf(context)) return;
    // Sayfa girerken direk bir kez kayıp yerine oturur.
    _c.value = widget.deger - (widget.inc ? 4 : 9);
    _c.animateTo(
      widget.deger.toDouble(),
      duration: const Duration(milliseconds: 1000),
      curve: Hareket.agir,
    );
  }

  @override
  void didUpdateWidget(BoyAleti e) {
    super.didUpdateWidget(e);
    if (e.inc != widget.inc) {
      _i = widget.deger;
      _c.value = _i.toDouble();
    } else if (!_tut && widget.deger != _i) {
      _i = widget.deger;
      _git(_i);
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  void _git(int i, [Duration sure = Hareket.orta]) => _c.animateTo(
    i.toDouble(),
    duration: MediaQuery.disableAnimationsOf(context) ? Duration.zero : sure,
    curve: Hareket.agir,
  );

  void _bildir(int i) {
    if (i == _i) return;
    _i = i;
    Haptics.select();
    widget.sec(i);
  }

  void _al(int i, [Duration sure = Hareket.orta]) {
    final h = i.clamp(widget.enAz, widget.enCok);
    _bildir(h);
    _git(h, sure);
  }

  String _yaz(int v) => widget.inc ? BaslangicDurum.incYaz(v) : '$v';
  String _oku(int v) => widget.inc ? _yaz(v) : '$v ${birimL('cm')}';

  @override
  Widget build(BuildContext context) {
    final ters = Directionality.of(context) == TextDirection.rtl;
    return LayoutBuilder(
      builder: (context, k) {
        final yer = BoyYeri.icin(k.biggest, widget.sayiUst);
        bool direkte(Offset o) {
          final x = ters ? yer.z.width - o.dx : o.dx;
          return x < BoyYeri.direk + 6 && (o.dy - yer.kol + 6).abs() > 26;
        }

        return Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned.fill(
              child: Semantics(
                slider: true,
                label: widget.etiket,
                value: _oku(widget.deger),
                increasedValue: _oku(math.min(widget.enCok, widget.deger + 1)),
                decreasedValue: _oku(math.max(widget.enAz, widget.deger - 1)),
                onIncrease: () => _al(_i + 1),
                onDecrease: () => _al(_i - 1),
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onVerticalDragStart: (e) {
                    _tut = true;
                    // Direk parmakla iner, kol parmakla kalkar.
                    _yon = direkte(e.localPosition) ? 1 : -1;
                    _c.stop();
                  },
                  onVerticalDragUpdate: (e) {
                    _c.value = (_c.value + _yon * e.delta.dy / _px).clamp(
                      widget.enAz - .8,
                      widget.enCok + .8,
                    );
                    _bildir(_c.value.round().clamp(widget.enAz, widget.enCok));
                  },
                  onVerticalDragEnd: (e) {
                    _tut = false;
                    final hiz = _yon * e.velocity.pixelsPerSecond.dy / _px;
                    _al(
                      (_c.value + hiz * .16).round(),
                      hiz.abs() > 12 ? Hareket.uzun : Hareket.orta,
                    );
                  },
                  onVerticalDragCancel: () {
                    _tut = false;
                    _git(_i);
                  },
                  onTapUp: (e) {
                    if (!direkte(e.localPosition)) return;
                    _al(
                      (_c.value + (yer.kol - e.localPosition.dy) / _px).round(),
                    );
                  },
                  child: RepaintBoundary(
                    child: CustomPaint(
                      painter: _DirekBoya(
                        c: _c,
                        w: widget,
                        yer: yer,
                        px: _px,
                        yaz: _yaz,
                        profil: _profil,
                        temas: _temas,
                        ters: ters,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            ...?widget.ustu?.call(yer),
          ],
        );
      },
    );
  }
}

class _DirekBoya extends CustomPainter {
  final AnimationController c;
  final BoyAleti w;
  final BoyYeri yer;
  final double px;
  final String Function(int) yaz;
  final ui.Image? profil, temas;
  final bool ters;
  _DirekBoya({
    required this.c,
    required this.w,
    required this.yer,
    required this.px,
    required this.yaz,
    required this.profil,
    required this.temas,
    required this.ters,
  }) : super(repaint: Listenable.merge([c, DirekResim.degisti]));

  static const _d = BoyYeri.direk;

  /// Direğin tepesi bu kadar yerde göğe karışır.
  static const _erime = 60.0;

  double get _bant => w.inc ? 4 : 10;

  @override
  void paint(Canvas canvas, Size z) {
    // Direk ve genç aletin altındaki yazılara taşmaz.
    canvas.clipRect(
      Rect.fromLTRB(-Olcu.kenar, -20, z.width + Olcu.kenar, z.height),
    );
    final v = c.value;
    double y(double b) => yer.kol + (v - b) * px;

    // Alet sağdan sola dillerde aynalanır; yazılar aynalanmaz.
    void aynali(VoidCallback f) {
      canvas.save();
      if (ters) {
        canvas.translate(z.width, 0);
        canvas.scale(-1, 1);
      }
      f();
      canvas.restore();
    }

    aynali(() {
      _direk(canvas, z.height, v);
      _izler(canvas, z.height, y);
    });
    _yazilar(canvas, z, y);

    final kafa = w.kafaKolda ? v : w.kafa;
    aynali(() {
      if (kafa != null) _genc(canvas, z, y(kafa));
      // Alt uç zemine karışır.
      final alt = Rect.fromLTRB(
        -Olcu.kenar,
        z.height - 120,
        z.width + Olcu.kenar,
        z.height + 1,
      );
      canvas.drawRect(
        alt,
        Paint()
          ..shader = ui.Gradient.linear(
            alt.topLeft,
            alt.bottomLeft,
            const [Color(0x000F131A), Color(0xB30F131A), Renk.zemin],
            const [0, .6, .98],
          ),
      );
      _kol(canvas, z.width);
    });
    _sayi(canvas, z, v);
    if (w.fark != null && kafa != null) _fark(canvas, z, y(kafa));
  }

  /// Direk: gövde olduğu gibi, tepesi ince dilimlerle sönerek.
  void _direk(Canvas c, double boy, double v) {
    direkGolgesi(c, Rect.fromLTRB(0, _erime * .6, _d, boy), g: .3, bul: 12);
    double tepe(double y) => v + (yer.kol - y) / px;
    direkCiz(
      c,
      Rect.fromLTRB(0, _erime, _d, boy),
      ustDeger: tepe(_erime),
      cm: px,
      bant: _bant,
    );
    final boya = DirekResim.boya;
    if (boya == null) return;
    final ust = tepe(0);
    final n = (ust / _bant).ceil();
    final bas = ((n + 5) / 6).floor() * 6 + 1;
    final h = px * _bant * 6;
    const adim = 2.0;
    for (var s = 0.0; s < _erime; s += adim) {
      final r = Rect.fromLTWH(0, s, _d, adim);
      final g = yumusak(s + adim / 2, 0, _erime);
      c.save();
      c.clipRect(r, doAntiAlias: false);
      for (var y = -(bas * _bant - ust) * px; y < r.bottom; y += h) {
        if (y + h > r.top) {
          resimCiz(c, boya, Rect.fromLTWH(0, y, _d, h + .4), saydam: g);
        }
      }
      resimCiz(c, DirekResim.golge!, r, saydam: g);
      resimCiz(c, DirekResim.parla!, r, saydam: g);
      c.restore();
    }
  }

  Color _renk(double b) => maviBant((b / _bant + .001).floor())
      ? Renk.kemik
      : const Color(0xFF1A2230);

  void _izler(Canvas c, double boy, double Function(double) y) {
    final p = Paint();
    for (var k = (w.inc ? 107 : 230); k >= 20; k--) {
      final yy = y(k.toDouble());
      if (yy < 4) continue;
      if (yy > boy) break;
      if (k % _bant == 0) continue;
      final u = k % (w.inc ? 2 : 5) == 0 ? 25.0 : 14.0;
      p.color = _renk(
        k.toDouble(),
      ).withValues(alpha: .92 * yumusak(yy, 4, _erime));
      c.drawRect(Rect.fromLTWH(_d - u, yy - .75, u, 1.5), p);
    }
    for (final i in w.izler) {
      final yy = y(i.deger);
      if (yy < 6 || yy > boy) continue;
      fircaCizgisi(
        c,
        0,
        _d,
        yy,
        renk: _renk(i.deger).withValues(alpha: .94 * yumusak(yy, 4, _erime)),
        kalin: 2.8,
      );
    }
  }

  void _yazilar(Canvas c, Size z, double Function(double) y) {
    // İz adları önce yerleşir, direğin sayıları onlara yer açar.
    final dolu = <double>[], kutular = <(double, double)>[];
    double x(double v) => ters ? z.width - _d + v : v;
    final sol = x(ters ? 30 : 11);
    final tutUst = yer.kol - BoyYeri.kalin / 2 - BoyYeri.tutamak / 2;
    // Tutamağın altına giren yazı söner.
    double acik(double ust, double alt) =>
        yumusak(math.max(tutUst - alt, ust - tutUst - BoyYeri.tutamak), 0, 12);
    for (final i in w.izler) {
      final yy = y(i.deger);
      if (yy < 20 || yy > z.height - 20) continue;
      if (dolu.any((q) => (q - yy).abs() < 17)) continue;
      dolu.add(yy);
      // Ad çizginin altında; altı tutamağa ya da iki bandın sınırına denk
      // geliyorsa üstünde.
      final bant = (i.deger / _bant + .001).floor();
      final altSinir = y(bant * _bant.toDouble()) - yy;
      final ustBos =
          yy - y((bant + 1) * _bant.toDouble()) > 16 &&
          (yy < tutUst || yy - 20 > tutUst + BoyYeri.tutamak);
      final ustte =
          (yy < tutUst && yy + 28 > tutUst) ||
          (altSinir > 3 && altSinir < 17 && ustBos);
      kutular.add(ustte ? (yy - 15, yy) : (yy, yy + 17));
      metinCiz(
        c,
        i.ad,
        sol,
        ustte ? yy - 5 : yy + 14.5,
        yazi(12.5, k: 720, renk: _renk(i.deger - (ustte ? 0 : 1)), sat: 1),
        saydam: yumusak(yy, 10, _erime) * (ustte ? 1 : acik(yy + 4, yy + 16)),
      );
    }
    for (var b = 0; b < 240 / _bant; b++) {
      final deger = b * _bant;
      final yy = y(deger);
      if (yy < 16 || yy > z.height + 40) continue;
      // Yazı çizginin 9 px üstünde, 26 px boyunda.
      final kutu = (yy - 32, yy - 8);
      if (kutular.any((q) => q.$2 > kutu.$1 && q.$1 < kutu.$2)) continue;
      metinCiz(
        c,
        yaz(deger.round()),
        sol,
        yy - 9,
        dar(w.inc ? 27 : 31, g: 62, renk: _renk(deger)),
        saydam: .95 * yumusak(yy, 24, _erime + 20) * acik(kutu.$1, kutu.$2),
      );
    }
  }

  /// Ölç ekranındaki genç; [tepe] başının değdiği yer.
  void _genc(Canvas c, Size z, double tepe) {
    if (profil == null) return;
    final k = _kafaOlcek(z);
    final sol = _d - 112 * k;
    final kal = tepe - yer.kol;
    // Kol başın altına inerse genç söner, kol yüzün önünde durmaz.
    final g = kal >= 0 ? 1.0 : 1 - (-kal / 26).clamp(0.0, 1.0);
    if (g == 0) return;
    final r = Rect.fromLTWH(sol, tepe - 24 * k, 372 * k, 372 * k * 1400 / 1304);
    resimCiz(c, profil!, r, saydam: g);
    final t = (1 - kal.abs() / 9).clamp(0.0, 1.0);
    if (temas != null && t > 0) {
      resimCiz(
        c,
        temas!,
        Rect.fromLTWH(r.left, r.top, r.width, r.width * 154 / 1304),
        saydam: t,
      );
    }
  }

  /// Genç aletin dibine kadar iner, enine de sığar.
  double _kafaOlcek(Size z) => math.min(
    math.max(.44, (z.height - yer.kol) / (w.kafaKolda ? 285 : 372)),
    (z.width - _d) / 215,
  );

  void _kol(Canvas c, double en) {
    final uc = w.uzunKol
        ? en
        : math.min(en, _d + math.max(120.0, 206 * _kafaOlcek(yer.z)));
    final i = Rect.fromLTRB(_d - 20, yer.kol - BoyYeri.kalin, uc, yer.kol);
    c.drawRRect(
      RRect.fromRectAndCorners(
        i,
        topRight: const Radius.circular(4),
        bottomRight: const Radius.circular(4),
      ),
      Paint()
        ..shader = ui.Gradient.linear(
          i.topLeft,
          i.bottomLeft,
          const [
            Color(0xFFA77BFF),
            Color(0xFF7F43F0),
            Color(0xFF6D28D9),
            Color(0xFF4A169E),
          ],
          const [0, .14, .52, 1],
        ),
    );
    morTutamak(
      c,
      Rect.fromLTWH(
        -7,
        yer.kol - (BoyYeri.kalin + BoyYeri.tutamak) / 2,
        _d + 14,
        BoyYeri.tutamak,
      ),
    );
  }

  void _sayi(Canvas c, Size z, double v) {
    final m = Makara(yaz: yaz, punto: yer.punto, hane: yer.punto * .4244);
    final s = yaz(v.round());
    final birim = w.inc ? '' : birimL('cm');
    final st = yazi(yer.punto * .2, k: 640, renk: const Color(0xFFE3DCCF));
    final be = birim.isEmpty ? 0.0 : metin(birim, st).width + 8;
    final en = m.genislik(s);
    final x = ters ? z.width - yer.yan - en - be : yer.yan - 2;
    m.ciz(
      c,
      Offset(x, yer.sayiUst),
      v.clamp(w.enAz, w.enCok).toDouble(),
      enCok: z.width - yer.yan - be,
    );
    if (birim.isNotEmpty) {
      metinCiz(c, birim, x + en + 8, yer.sayiUst + yer.punto * .7, st);
    }
  }

  /// Bugünkü boydan kola uzanan ölçü çizgisi.
  void _fark(Canvas c, Size z, double alt) {
    final bosluk = alt - yer.kol;
    final g = yumusak(bosluk, 26, 40);
    if (g == 0) return;
    final son = math.min(alt - 3, z.height - 30);
    double x(double v) => ters ? z.width - v : v;
    final p = Paint()
      ..color = Renk.lila.withValues(alpha: g)
      ..strokeWidth = 2.2
      ..strokeCap = StrokeCap.round;
    const xx = _d + 22.0;
    c.drawLine(Offset(x(xx), yer.kol + 8), Offset(x(xx), son), p);
    c.drawLine(
      Offset(x(xx - 6), yer.kol + 8),
      Offset(x(xx + 6), yer.kol + 8),
      p,
    );
    if (son == alt - 3) {
      c.drawLine(Offset(x(xx - 6), son), Offset(x(xx + 6), son), p);
    }
    final punto = math.min(40.0, 14 + bosluk * .24);
    metinCiz(
      c,
      w.fark!,
      x(xx + 18),
      (yer.kol + 8 + math.min(son, yer.kol + 170)) / 2 + punto * .36,
      dar(punto, renk: const Color(0xFFD9CBFF)),
      yan: ters ? 1 : 0,
      saydam: g,
    );
  }

  @override
  bool shouldRepaint(_DirekBoya e) => true;
}

/// Ölç ekranındaki kolun tutamağı: boyalı mor metal, ortasında iki ok.
void morTutamak(Canvas c, Rect b, {double kose = 9, double ok = 1}) {
  final br = RRect.fromRectAndRadius(b, Radius.circular(kose));
  c.drawRRect(
    br.shift(const Offset(-2, 5)),
    Paint()
      ..color = const Color(0x59000000)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 5),
  );
  c.drawRRect(
    br,
    Paint()
      ..shader = ui.Gradient.linear(
        b.centerLeft,
        b.centerRight,
        const [
          Color(0xFF2B0D62),
          Color(0xFF4A179F),
          Color(0xFF6325C7),
          Color(0xFF8A54F5),
          Color(0xFF9B6BFA),
          Color(0xFF7436E4),
          Color(0xFF4B1A9C),
        ],
        const [0, .14, .38, .7, .76, .86, 1],
      ),
  );
  c.save();
  c.clipRRect(br);
  c.drawRect(
    Rect.fromLTWH(b.left, b.top, b.width, 1.4),
    Paint()..color = const Color(0x6BFFEEE1),
  );
  c.drawRect(
    Rect.fromLTWH(b.left, b.bottom - 2, b.width, 2),
    Paint()..color = const Color(0x8014023C),
  );
  c.restore();
  final p = Paint()
    ..color = Renk.kemik
    ..style = PaintingStyle.stroke
    ..strokeWidth = 2.1 * ok
    ..strokeCap = StrokeCap.round
    ..strokeJoin = StrokeJoin.round;
  for (final y in [-1, 1]) {
    c.drawPath(
      Path()
        ..moveTo(b.center.dx - 4.8 * ok, b.center.dy + y * 4.4 * ok)
        ..relativeLineTo(4.8 * ok, y * 4.6 * ok)
        ..relativeLineTo(4.8 * ok, -y * 4.6 * ok),
      p,
    );
  }
}

/// Alet sığmayacak kadar kısa kalırsa (büyük yazı, küçük ekran) taşmak
/// yerine kayar.
class Sigar extends StatelessWidget {
  final double enAz;
  final Widget child;
  const Sigar({super.key, required this.enAz, required this.child});
  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (_, k) => k.maxHeight >= enAz
        ? child
        : SingleChildScrollView(
            clipBehavior: Clip.none,
            child: SizedBox(height: enAz, child: child),
          ),
  );
}
