import 'dart:async';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/physics.dart';

import '../../utils/haptics.dart';
import '../../utils/num_format.dart';
import '../../utils/saat.dart';
import '../ekranlar/bildirim_saat.dart' show GunGogu;
import '../gun.dart';
import '../parcalar.dart';
import '../sahne.dart' show SahneResimleri;
import '../tema.dart';
import 'durum.dart';
import 'ortak.dart';

// ─────────────────────────────────────────────────────────────────────────
// Uyku, yatış, antrenman saati
// ─────────────────────────────────────────────────────────────────────────

double _punto(BuildContext c) => kisaEkran(c) ? 84 : 104;

/// Ekran boyunun payı kadar şerit: iPhone SE'de de düğmenin üstünde kalır.
double _seritYuk(BuildContext c, double pay) =>
    (MediaQuery.sizeOf(c).height * pay).clamp(140.0, 300.0);

/// Uyunan saat gecenin boyudur: sağ ucu çekince gece uzar, güneş hep
/// uyandığın yerde doğar.
class UykuSayfasi extends StatelessWidget {
  final BaslangicDurum d;
  const UykuSayfasi(this.d, {super.key});

  static String yaz(double s) =>
      s == s.roundToDouble() ? '${s.round()}' : s.fixedL(1);

  @override
  Widget build(BuildContext context) {
    final l = d.l;
    return SoruSayfasi(
      baslik_: l.sleepQuestion,
      alt: l.obSleepSub,
      child: Column(
        children: [
          DegerSirasi(
            azalt: d.uyku > kUykuSaat.$1 ? () => d.uykuSec(d.uyku - .5) : null,
            artir: d.uyku < kUykuSaat.$2 ? () => d.uykuSec(d.uyku + .5) : null,
            child: BuyukDeger(
              yaz(d.uyku),
              birim: l.hours,
              punto: _punto(context),
            ),
          ),
          SizedBox(height: kisaEkran(context) ? 10 : 16),
          _Gece(
            saat: d.uyku,
            sec: d.uykuSec,
            yuk: _seritYuk(context, .35),
            yaz: (s) => '${yaz(s)} ${l.hours}',
          ),
        ],
      ),
    );
  }
}

/// Gece kayar, mor işaret yatış saatinde durur; aydınlık kalan yer bir önceki
/// soruda söylenen uyku, sağ ucu uyanılacak saat.
class YatisSayfasi extends StatelessWidget {
  final BaslangicDurum d;
  const YatisSayfasi(this.d, {super.key});

  @override
  Widget build(BuildContext context) {
    final l = d.l;
    return SoruSayfasi(
      baslik_: l.obBedtimeTitle,
      alt: l.obBedtimeSubtitle,
      child: _SaatSorusu(
        dk: d.yatisDk,
        sec: d.yatisSec,
        bilinmiyor: d.yatisBilinmiyor,
        bilinmiyorSec: d.yatisBilinmiyorSec,
        bilinmiyorAd: l.obBedtimeUnknown,
        karsilik: l.obUnknownPlanned,
        uyku: (d.uyku * 60).round(),
        yuk: _seritYuk(context, kisaEkran(context) ? .28 : .315),
      ),
    );
  }
}

/// Bugün ekranının sahnesi: saati kaydırdıkça gök ve bardaki kişinin ışığı
/// o saate döner.
class AntrenmanSaatiSayfasi extends StatelessWidget {
  final BaslangicDurum d;
  const AntrenmanSaatiSayfasi(this.d, {super.key});

  @override
  Widget build(BuildContext context) {
    final l = d.l;
    return SoruSayfasi(
      baslik_: l.obWorkoutTimeTitle,
      alt: l.obWorkoutTimeSubtitle,
      child: _SaatSorusu(
        dk: d.antrenmanDk,
        sec: d.antrenmanSaatiSec,
        bilinmiyor: d.antrenmanSaatiBilinmiyor,
        bilinmiyorSec: d.antrenmanSaatiBilinmiyorSec,
        bilinmiyorAd: l.obWorkoutTimeUnknown,
        karsilik: l.obUnknownPlanned,
        kisi: true,
        kiz: d.cins == 'female',
        yuk: _seritYuk(context, kisaEkran(context) ? .28 : .32),
      ),
    );
  }
}

class _SaatSorusu extends StatefulWidget {
  final int dk;
  final ValueChanged<int> sec;
  final bool bilinmiyor;
  final ValueChanged<bool> bilinmiyorSec;
  final String bilinmiyorAd, karsilik;
  final int? uyku;
  final bool kisi, kiz;
  final double yuk;
  const _SaatSorusu({
    required this.dk,
    required this.sec,
    required this.bilinmiyor,
    required this.bilinmiyorSec,
    required this.bilinmiyorAd,
    required this.karsilik,
    required this.yuk,
    this.uyku,
    this.kisi = false,
    this.kiz = false,
  });
  @override
  State<_SaatSorusu> createState() => _SaatSorusuState();
}

class _SaatSorusuState extends State<_SaatSorusu> {
  /// "Bilmiyorum" akan şeridi durdurur; yoksa sıradaki adım cevabı geri yazar.
  final _dur = ValueNotifier(0);

  @override
  void dispose() {
    _dur.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Column(
    children: [
      SaatSirasi(dk: widget.dk, sec: widget.sec, sonuk: widget.bilinmiyor),
      SizedBox(height: kisaEkran(context) ? 10 : 16),
      GunSeridi(
        dk: widget.dk,
        sec: widget.sec,
        sonuk: widget.bilinmiyor,
        uyandir: () => widget.bilinmiyorSec(false),
        dur: _dur,
        uyku: widget.uyku,
        kisi: widget.kisi,
        kiz: widget.kiz,
        yuk: widget.yuk,
      ),
      const SizedBox(height: 8),
      BilmiyorumSatiri(
        ad: widget.bilinmiyorAd,
        secili: widget.bilinmiyor,
        sec: (v) {
          _dur.value++;
          widget.bilinmiyorSec(v);
        },
      ),
      Karsilik(widget.bilinmiyor ? widget.karsilik : null, ust: 8),
    ],
  );
}

/// − 23:00 +
class SaatSirasi extends StatelessWidget {
  final int dk;
  final ValueChanged<int> sec;
  final bool sonuk;
  final double? punto;
  const SaatSirasi({
    super.key,
    required this.dk,
    required this.sec,
    this.sonuk = false,
    this.punto,
  });

  @override
  // Altındaki gün şeridi her dilde soldan sağa akar, eksi ile artı da öyle.
  Widget build(BuildContext context) => Directionality(
    textDirection: TextDirection.ltr,
    child: DegerSirasi(
      azalt: () => sec((dk + 1435) % 1440),
      artir: () => sec((dk + 5) % 1440),
      child: BuyukDeger(
        saatGoster(dk),
        punto: punto ?? _punto(context),
        sonuk: sonuk,
      ),
    ),
  );
}

/// Ortada dev değer, iki ucunda eksi ve artı. Basılı tutunca hızlanır.
class DegerSirasi extends StatelessWidget {
  final VoidCallback? azalt, artir;
  final Widget child;
  const DegerSirasi({
    super.key,
    required this.azalt,
    required this.artir,
    required this.child,
  });

  @override
  Widget build(BuildContext context) => Row(
    children: [
      _Tus(Cizim.eksi, context.m('Azalt', 'Decrease'), azalt),
      const SizedBox(width: 10),
      Expanded(child: Center(child: child)),
      const SizedBox(width: 10),
      _Tus(Cizim.arti, context.m('Artır', 'Increase'), artir),
    ],
  );
}

class _Tus extends StatefulWidget {
  final Cizim cizim;
  final String etiket;
  final VoidCallback? is_;
  const _Tus(this.cizim, this.etiket, this.is_);
  @override
  State<_Tus> createState() => _TusState();
}

class _TusState extends State<_Tus> {
  Timer? _t;
  int _ara = 170;

  void _tekrar() {
    if (!mounted || widget.is_ == null) return _birak();
    Haptics.select();
    widget.is_!();
    _ara = math.max(50, (_ara * .92).round());
    _t = Timer(Duration(milliseconds: _ara), _tekrar);
  }

  void _birak() {
    _t?.cancel();
    _ara = 170;
  }

  @override
  void dispose() {
    _t?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => GestureDetector(
    onLongPressStart: widget.is_ == null ? null : (_) => _tekrar(),
    onLongPressEnd: (_) => _birak(),
    onLongPressCancel: _birak,
    child: Opacity(
      opacity: widget.is_ == null ? .4 : 1,
      child: IkinciDugme(
        null,
        simge: Simge(widget.cizim, boy: 20, kalin: 2.4),
        en: 48,
        yuk: 48,
        etiket: widget.etiket,
        dokun: widget.is_,
      ),
    ),
  );
}

// ─────────────────────────────────────────────────────────────────────────
// Kayan gün
// ─────────────────────────────────────────────────────────────────────────

/// Gece yarısından geceye göğün kendisi parmağın altından kayar, mor işaret
/// yerinde durur. Hızlı atınca akar, 5 dakikaya oturur. Zaman, yazı yönünden
/// bağımsız soldan sağa akar.
class GunSeridi extends StatefulWidget {
  /// Gece yarısından dakika.
  final int dk;
  final ValueChanged<int> sec;
  final bool sonuk;

  /// "Bilmiyorum" açıkken şeride dokununca cevap kişiye döner.
  final VoidCallback? uyandir;

  /// Haber verince akan şerit olduğu yerde durur.
  final Listenable? dur;

  /// Verilirse işaretten başlayan bu kadar dakika aydınlık kalır ve bitiş
  /// saati yazılır; işaret sola çekilir.
  final int? uyku;

  /// Göğün önünde bara asılan kişi.
  final bool kisi, kiz;
  final double yuk;
  const GunSeridi({
    super.key,
    required this.dk,
    required this.sec,
    required this.yuk,
    this.sonuk = false,
    this.uyandir,
    this.dur,
    this.uyku,
    this.kisi = false,
    this.kiz = false,
  });
  @override
  State<GunSeridi> createState() => _GunSeridiState();
}

class _GunSeridiState extends State<GunSeridi>
    with SingleTickerProviderStateMixin {
  late final _c = AnimationController.unbounded(
    vsync: this,
    value: widget.dk.toDouble(),
  );
  late int _son;
  bool _elde = false;
  final _kisi = List<ui.Image?>.filled(4, null);
  final _geldi = ValueNotifier(0);

  /// Bir dakikanın eni.
  double _px = _genis;
  static const _genis = .9;

  @override
  void initState() {
    super.initState();
    _son = widget.dk;
    unawaited(GunGogu.yukle());
    if (widget.kisi) unawaited(_kisiYukle());
    _c.addListener(_oku);
    widget.dur?.addListener(_durdur);
  }

  void _durdur() {
    if (!_elde) return;
    _elde = false;
    _otur((_c.value / 5).round() * 5.0);
  }

  Future<void> _kisiYukle() async {
    const ad = ['sabah', 'ogle', 'ikindi', 'gece'];
    final (a, b, f) = GunGogu.gun().gok(widget.dk.toDouble());
    final ilk = f > .5 ? b : a;
    try {
      for (final i in [
        ilk,
        ...[0, 1, 2, 3].where((i) => i != ilk),
      ]) {
        final r = await SahneResimleri.coz(
          SahneResimleri.kisiYolu(ad[i], kiz: widget.kiz),
          900,
        );
        if (!mounted) return r.dispose();
        _kisi[i] = r;
        _geldi.value++;
      }
    } catch (e) {
      debugPrint('Kişi resmi açılmadı: $e');
    }
  }

  @override
  void didUpdateWidget(GunSeridi e) {
    super.didUpdateWidget(e);
    if (widget.dk == _son) return;
    // Dışarıdan geldi (− ve +): en kısa yoldan oraya kayar.
    _son = widget.dk;
    _elde = false;
    var f = (widget.dk - _c.value) % 1440;
    if (f > 720) f -= 1440;
    _otur(_c.value + f);
  }

  @override
  void dispose() {
    widget.dur?.removeListener(_durdur);
    _c.dispose();
    _geldi.dispose();
    for (final r in _kisi) {
      r?.dispose();
    }
    super.dispose();
  }

  /// Yalnız elle kaydırırken ve atınca değeri şerit söyler.
  void _oku() {
    if (!_elde) return;
    final v = (_c.value / 5).round() * 5 % 1440;
    if (v == _son) return;
    _son = v;
    v % 60 == 0 ? Haptics.tap() : Haptics.select();
    widget.sec(v);
  }

  Future<void> _birak(double hiz) async {
    if (hiz.abs() > 60) {
      await _c.animateWith(
        FrictionSimulation(
          .012,
          _c.value,
          -hiz / _px,
          tolerance: const Tolerance(velocity: 8),
        ),
      );
      if (!mounted || !_elde) return;
    }
    _otur((_c.value / 5).round() * 5.0);
  }

  void _otur(double h) => _c.animateTo(
    h,
    duration: MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : const Duration(milliseconds: 260),
    curve: Hareket.agir,
  );

  void _tut() {
    _c.stop();
    _elde = true;
    if (widget.sonuk) widget.uyandir?.call();
  }

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, k) {
      final u = widget.uyku;
      final yer = u == null ? .5 : .16;
      _px = u == null
          ? _genis
          : math.min(.62, (k.maxWidth * (1 - yer) - 18) / u);
      return Semantics(
        slider: true,
        value: saatGoster(widget.dk),
        increasedValue: saatGoster((widget.dk + 5) % 1440),
        decreasedValue: saatGoster((widget.dk + 1435) % 1440),
        onIncrease: () => widget.sec((widget.dk + 5) % 1440),
        onDecrease: () => widget.sec((widget.dk + 1435) % 1440),
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: widget.sonuk ? widget.uyandir : null,
          onHorizontalDragDown: (_) => _c.stop(),
          onHorizontalDragStart: (_) => _tut(),
          onHorizontalDragUpdate: (e) => _c.value -= e.delta.dx / _px,
          onHorizontalDragEnd: (e) => _birak(e.primaryVelocity ?? 0),
          onHorizontalDragCancel: () => _otur((_c.value / 5).round() * 5.0),
          child: RepaintBoundary(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: CustomPaint(
                size: Size(double.infinity, widget.yuk),
                painter: _GunBoya(
                  c: _c,
                  kisi: widget.kisi ? _kisi : null,
                  geldi: _geldi,
                  px: _px,
                  yer: yer,
                  uyku: u,
                  sonuk: widget.sonuk,
                ),
              ),
            ),
          ),
        ),
      );
    },
  );
}

/// Göğü [bas]. dakikadan başlayarak [r] kutusuna çizer; gün biterse yeniden
/// başlar.
void gokCiz(Canvas c, Rect r, double bas, double px, Gun g) {
  final gunEn = 1440 * px;
  final im = GunGogu.resim;
  final p = Paint()..filterQuality = FilterQuality.medium;
  for (var x = r.left - (bas % 1440) * px; x < r.right; x += gunEn) {
    if (im == null) {
      for (var d = 0; d < 1440; d += 30) {
        c.drawRect(
          Rect.fromLTWH(x + d * px, r.top, 30 * px + .6, r.height),
          Paint()..color = GunGogu.renk(d + 15, g),
        );
      }
    } else {
      c.drawImageRect(
        im,
        Offset.zero & Size(im.width.toDouble(), im.height.toDouble()),
        Rect.fromLTWH(x, r.top, gunEn, r.height),
        p,
      );
    }
  }
}

/// Şeridin dibindeki koyuluk: çentik ve sayılar her saatte okunur.
void dipKoyulugu(Canvas c, Rect r, {double g = .78}) => c.drawRect(
  r,
  Paint()
    ..shader = LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [
        const Color(0x000F131A),
        Renk.zemin.withValues(alpha: g * .55),
        Renk.zemin.withValues(alpha: g),
      ],
      stops: const [.38, .74, 1],
    ).createShader(r),
);

void _sayi(Canvas c, String s, double x, double alt, {double alfa = 1}) {
  final t = TextPainter(
    text: TextSpan(
      text: s,
      style: yazi(16, k: 700, sat: 1, renk: Renk.kemik.withValues(alpha: alfa)),
    ),
    textDirection: yaziYonu(s),
  )..layout();
  t.paint(c, Offset(x - t.width / 2, alt - t.height));
  t.dispose();
}

class _GunBoya extends CustomPainter {
  final AnimationController c;
  final List<ui.Image?>? kisi;
  final ValueNotifier<int> geldi;
  final double px, yer;
  final int? uyku;
  final bool sonuk;
  _GunBoya({
    required this.c,
    required this.kisi,
    required this.geldi,
    required this.px,
    required this.yer,
    required this.uyku,
    required this.sonuk,
  }) : super(repaint: Listenable.merge([c, geldi, GunGogu.degisti]));
  final _g = GunGogu.gun();

  @override
  void paint(Canvas canvas, Size s) {
    final v = c.value;
    final o = s.width * yer;
    final alan = Offset.zero & s;
    double x(num dk) => o + (dk - v) * px;
    gokCiz(canvas, alan, v - o / px, px, _g);
    if (kisi != null) _kisiCiz(canvas, s, v);
    dipKoyulugu(canvas, alan);
    final u = uyku;
    if (u == null) {
      canvas.drawRect(
        alan,
        Paint()
          ..shader = const LinearGradient(
            colors: [
              Color(0x800F131A), Color(0x000F131A), //
              Color(0x000F131A), Color(0x800F131A),
            ],
            stops: [0, .22, .78, 1],
          ).createShader(alan),
      );
    } else {
      // Uyanık geçen yerler sönük; uyku iki kenarından kemik çizgiyle ayrılır.
      final b = x(v + u);
      final p = Paint()..color = const Color(0x9E0F131A);
      canvas.drawRect(Rect.fromLTRB(0, 0, o, s.height), p);
      canvas.drawRect(Rect.fromLTRB(b, 0, s.width, s.height), p);
      p.color = Renk.kemik;
      canvas.drawRect(Rect.fromLTRB(o, 0, b, 2.5), p);
      canvas.drawRect(Rect.fromLTRB(b - 2.5, 0, b, s.height), p);
    }

    // Çentik: gün sık çizilince yarım saat, genişken 10 dakika.
    final sik = uyku != null;
    final adim = sik ? 30 : 10;
    // "12 AM" iki basamaklı saatten geniş; sığmayan saat başları atlanır.
    final yaziAra = saat12
        ? const [
            1,
            2,
            3,
            4,
            6,
          ].firstWhere((a) => px * 60 * a >= 52, orElse: () => 6)
        : px * 60 < 30
        ? 2
        : 1;
    final pay = saat12 ? 15.0 : 0.0;
    final p = Paint();
    final ilk = ((v - o / px) / adim).floor() * adim;
    for (var d = ilk; d <= v + (s.width - o) / px + adim; d += adim) {
      final saat = d % 60 == 0;
      final h = saat
          ? 24.0
          : d % 30 == 0
          ? (sik ? 12.0 : 16.0)
          : 9.0;
      final cx = x(d);
      p.color = Renk.kemik.withValues(alpha: saat ? .95 : .55);
      canvas.drawRect(Rect.fromLTWH(cx - .9, s.height - h, 1.8, h), p);
      final n = d ~/ 60 % 24;
      // İşaretin ve bitişin üstüne düşen sayı yazılmaz; ikisi de zaten iri.
      final bos =
          u == null ||
          ((cx - o).abs() > 14 + pay && (cx - x(v + u)).abs() > 12 + pay);
      if (saat &&
          bos &&
          n % yaziAra == 0 &&
          cx > 10 + pay &&
          cx < s.width - 10 - pay) {
        _sayi(canvas, saat12 ? saatBasi(n) : '$n', cx, s.height - h - 7);
      }
    }
    if (sonuk) {
      canvas.drawRect(alan, Paint()..color = const Color(0x8C0F131A));
    }
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        uyku == null
            ? Rect.fromLTWH(o - 2.5, s.height - 29, 5, 29)
            : Rect.fromLTWH(o - 2.5, 0, 5, s.height),
        const Radius.circular(2.5),
      ),
      Paint()..color = Renk.mor2.withValues(alpha: sonuk ? .45 : 1),
    );
    if (u != null) {
      final t = TextPainter(
        text: TextSpan(
          text: saatGoster(((v / 5).round() * 5 + u) % 1440),
          style: dar(30, g: 70).copyWith(
            color: Renk.kemik.withValues(alpha: sonuk ? .4 : 1),
            shadows: const [Shadow(color: Color(0x990F131A), blurRadius: 10)],
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      t.paint(canvas, Offset(x(v + u) - t.width - 13, 13));
      t.dispose();
    }
  }

  void _kisiCiz(Canvas canvas, Size s, double v) {
    // Baş sahnenin ölçüsü: 434 dp enindeki görselde baş 190'da, gövde
    // 385'te biter. Kısa şeritte de baş ve bar içeride kalsın.
    final k = math.max(s.width / 393, (s.height - 14) / 250);
    final (a, b, f) = _g.gok(v % 1440);
    final ust = s.height - 392 * k;
    final sol = s.width / 2 - 214 * k;
    void biri(int i, double alfa) {
      final im = kisi![i];
      if (im == null || alfa <= 0) return;
      canvas.drawImageRect(
        im,
        Offset.zero & Size(im.width.toDouble(), im.height.toDouble()),
        Rect.fromLTWH(sol, ust, 434 * k, 434 * k * im.height / im.width),
        Paint()
          ..filterQuality = FilterQuality.medium
          ..color = Color.fromRGBO(0, 0, 0, alfa),
      );
    }

    biri(kisi![a] == null ? b : a, 1);
    if (a != b) biri(b, f);
  }

  @override
  bool shouldRepaint(_GunBoya e) =>
      e.sonuk != sonuk || e.uyku != uyku || e.px != px || e.yer != yer;
}

// ─────────────────────────────────────────────────────────────────────────
// Gecenin boyu
// ─────────────────────────────────────────────────────────────────────────

/// Sol kenar dalınan an, tutulan uç uyanılan an. Her çentik yarım saat.
class _Gece extends StatefulWidget {
  final double saat, yuk;
  final ValueChanged<double> sec;
  final String Function(double) yaz;
  const _Gece({
    required this.saat,
    required this.sec,
    required this.yuk,
    required this.yaz,
  });
  @override
  State<_Gece> createState() => _GeceState();
}

class _GeceState extends State<_Gece> with SingleTickerProviderStateMixin {
  /// Şeride sığan saat: en uzun uykudan yarım saat fazla.
  static final _tam = kUykuSaat.$2 + .5;
  late final _c = AnimationController.unbounded(
    vsync: this,
    // İlk girişte gece soldan açılır.
    value: kUykuSaat.$1,
  );
  final _elde = ValueNotifier(false);
  bool _basladi = false;
  double _fark = 0;
  late double _son;

  @override
  void initState() {
    super.initState();
    _son = widget.saat;
    unawaited(GunGogu.yukle());
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_basladi) return;
    _basladi = true;
    MediaQuery.disableAnimationsOf(context)
        ? _c.value = widget.saat
        : _c.animateTo(
            widget.saat,
            duration: const Duration(milliseconds: 1000),
            curve: Hareket.agir,
          );
  }

  @override
  void didUpdateWidget(_Gece e) {
    super.didUpdateWidget(e);
    if (widget.saat == _son) return;
    _son = widget.saat;
    if (!_elde.value) _otur();
  }

  @override
  void dispose() {
    _c.dispose();
    _elde.dispose();
    super.dispose();
  }

  void _otur() => _c.animateTo(
    _son,
    duration: MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : Hareket.orta,
    curve: Hareket.agir,
  );

  double _oku(double x) => x / context.size!.width * _tam;

  void _yaz(double s) {
    final v = ((s * 2).round() / 2).clamp(kUykuSaat.$1, kUykuSaat.$2);
    if (v == _son) return;
    _son = v;
    Haptics.select();
    widget.sec(v);
  }

  void _birak() {
    _elde.value = false;
    _otur();
  }

  @override
  Widget build(BuildContext context) => Semantics(
    slider: true,
    value: widget.yaz(widget.saat),
    increasedValue: widget.yaz(math.min(kUykuSaat.$2, widget.saat + .5)),
    decreasedValue: widget.yaz(math.max(kUykuSaat.$1, widget.saat - .5)),
    onIncrease: () => widget.sec(widget.saat + .5),
    onDecrease: () => widget.sec(widget.saat - .5),
    child: GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapUp: (e) {
        _yaz(_oku(e.localPosition.dx));
        _otur();
      },
      onHorizontalDragStart: (e) {
        _c.stop();
        _elde.value = true;
        // Uç parmağın altına sıçramaz, tutulduğu yerden kayar.
        _fark = _c.value - _oku(e.localPosition.dx);
      },
      onHorizontalDragUpdate: (e) {
        _c.value = (_oku(e.localPosition.dx) + _fark).clamp(
          kUykuSaat.$1,
          kUykuSaat.$2,
        );
        _yaz(_c.value);
      },
      onHorizontalDragEnd: (_) => _birak(),
      onHorizontalDragCancel: () {
        if (_elde.value) _birak();
      },
      child: RepaintBoundary(
        child: CustomPaint(
          size: Size(double.infinity, widget.yuk),
          painter: _GeceBoya(_c, _elde, _tam),
        ),
      ),
    ),
  );
}

class _GeceBoya extends CustomPainter {
  final AnimationController c;
  final ValueNotifier<bool> elde;
  final double tam;
  _GeceBoya(this.c, this.elde, this.tam)
    : super(repaint: Listenable.merge([c, elde, GunGogu.degisti]));
  final _g = GunGogu.gun();

  @override
  void paint(Canvas canvas, Size s) {
    final sa = s.width / tam; // bir saatin eni
    final px = sa / 60;
    final u = c.value * sa;
    final r = Rect.fromLTWH(0, 6, s.width, s.height - 12);
    canvas.save();
    canvas.clipRRect(RRect.fromRectAndRadius(r, const Radius.circular(18)));
    // Güneş uyanılan yerde doğar.
    gokCiz(canvas, r, _g.dogus - 6 - u / px, px, _g);
    dipKoyulugu(canvas, r);
    canvas.drawRect(
      Rect.fromLTRB(u, r.top, s.width, r.bottom),
      Paint()..color = const Color(0x660F131A),
    );
    final p = Paint();
    for (var i = 1; i < tam * 2; i++) {
      final tamSaat = i.isEven;
      final cx = i * sa / 2;
      final ic = cx < u;
      final h = tamSaat ? 24.0 : 12.0;
      p.color = Renk.kemik.withValues(
        alpha: (tamSaat ? .95 : .6) * (ic ? 1 : .5),
      );
      canvas.drawRect(Rect.fromLTWH(cx - .9, r.bottom - h, 1.8, h), p);
      if (tamSaat && (cx - u).abs() > 15) {
        _sayi(canvas, '${i ~/ 2}', cx, r.bottom - h - 7, alfa: ic ? 1 : .55);
      }
    }
    p.color = Renk.kemik;
    canvas.drawRect(Rect.fromLTRB(0, r.top, u, r.top + 2.5), p);
    canvas.restore();

    // Tutulan uç.
    final t = RRect.fromRectAndRadius(
      Rect.fromLTRB(u - 9, 0, u + 9, s.height),
      const Radius.circular(7),
    );
    canvas.drawRRect(
      t.shift(const Offset(-3, 6)),
      Paint()
        ..color = const Color(0x80000000)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 5),
    );
    canvas.drawRRect(
      t,
      Paint()
        ..shader = LinearGradient(
          colors: elde.value
              ? const [Color(0xFFE6DCCA), Colors.white]
              : const [Color(0xFFD5CBB8), Color(0xFFFBF6EC)],
        ).createShader(t.outerRect),
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: Offset(u, s.height / 2), width: 5, height: 34),
        const Radius.circular(2.5),
      ),
      Paint()..color = Renk.mor2,
    );
  }

  @override
  bool shouldRepaint(_GeceBoya e) => e.tam != tam;
}
