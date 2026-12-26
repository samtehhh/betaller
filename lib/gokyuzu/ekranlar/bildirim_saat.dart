import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/physics.dart';

import '../../utils/haptics.dart';
import '../../utils/saat.dart';
import '../gun.dart';
import '../parcalar.dart';
import '../sahne.dart';
import '../tema.dart';

/// Gece yarısından gece yarısına bir günün göğü, tek resimde. Her sütunun
/// rengi güneşin o saatteki yüksekliğinden gelir: gün doğarken ve batarken
/// ufuk ısınır, gece iki ucundan kendine bağlanır. Bulutlar fotoğraftan.
class GunGogu {
  GunGogu._();
  static ui.Image? resim;
  static final degisti = ValueNotifier<int>(0);
  static bool _istendi = false;
  static const _en = 1080, _yuk = 420;

  /// Göğün saatini gece yarısına göre okumak için kalkışı 0 olan gün.
  static Gun gun([DateTime? t]) {
    final (d, b) = Gun.gunIsigi(t ?? DateTime.now());
    return Gun(sabah: 170, kalkis: 0, yatis: 1380, dogus: d, batis: b);
  }

  // (güneş yüksekliği, tepe, orta, ufuk)
  static const _renk = [
    (-.5, Color(0xFF070D1C), Color(0xFF0C1730), Color(0xFF14213C)),
    (-.24, Color(0xFF0B1836), Color(0xFF1A2C55), Color(0xFF45425F)),
    (-.04, Color(0xFF17325F), Color(0xFF4B5C86), Color(0xFFC07C58)),
    (.16, Color(0xFF235190), Color(0xFF5F86B4), Color(0xFFDDA070)),
    (.45, Color(0xFF235A9F), Color(0xFF4681C0), Color(0xFFB9BFC2)),
    (1.0, Color(0xFF1F5BA6), Color(0xFF3F82C9), Color(0xFF8DB7DB)),
  ];

  /// Gündüz 0'dan 1'e çıkıp iner, gece eksiye.
  static double _yukseklik(double dk, Gun g) {
    final d = g.dogus.toDouble(), b = g.batis.toDouble();
    if (dk >= d && dk <= b) return math.sin(math.pi * (dk - d) / (b - d));
    final gece = 1440 - (b - d);
    final t = dk > b ? dk - b : dk + 1440 - b;
    return -math.sin(math.pi * t / gece);
  }

  /// [y] 0 tepe, 1 ufuk. Işık önce ufka gelir, en son tepeye çıkar; gündüz
  /// bu yüzden gökte bir kubbe gibi durur.
  static Color _nokta(double h, double y) {
    final e = h + .15 - .7 * (1 - y);
    Color uc((double, Color, Color, Color) r) => y < .55
        ? Color.lerp(r.$2, r.$3, y / .55)!
        : Color.lerp(r.$3, r.$4, (y - .55) / .45)!;
    if (e <= _renk.first.$1) return uc(_renk.first);
    for (var i = 1; i < _renk.length; i++) {
      final a = _renk[i - 1], b = _renk[i];
      if (e <= b.$1) {
        return Color.lerp(uc(a), uc(b), (e - a.$1) / (b.$1 - a.$1))!;
      }
    }
    return uc(_renk.last);
  }

  static Future<void> yukle() async {
    if (_istendi) return;
    _istendi = true;
    final g = gun();
    ui.Image? bulut;
    try {
      bulut = await SahneResimleri.coz('assets/gokyuzu/gok-ogle.webp', 640);
    } catch (e) {
      debugPrint('Bulut okunamadı: $e');
    }
    final k = ui.PictureRecorder();
    final c = Canvas(k);
    const adim = 3.0;
    final yuk = _yuk.toDouble(), en = _en.toDouble();
    for (var x = 0.0; x < en; x += adim) {
      final h = _yukseklik((x + adim / 2) / en * 1440, g);
      c.drawRect(
        Rect.fromLTWH(x, 0, adim + 1, yuk),
        Paint()
          ..isAntiAlias = false
          ..shader = ui.Gradient.linear(
            Offset.zero,
            Offset(0, yuk * .92),
            [for (var i = 0; i <= 10; i++) _nokta(h, i / 10)],
            [for (var i = 0; i <= 10; i++) i / 10],
          ),
      );
    }
    double o(num dk) => (dk / 1440).clamp(0.0, 1.0);
    final alan = Rect.fromLTWH(0, 0, en, yuk);
    final yildiz = math.Random(11);
    for (var i = 0; i < 130; i++) {
      final x = yildiz.nextDouble(), y = yildiz.nextDouble();
      final r = .5 + yildiz.nextDouble() * .9, p = yildiz.nextDouble();
      final h = _yukseklik(x * 1440, g);
      final gorunur =
          ((-h + .75 - y * .95) / .4).clamp(0.0, 1.0) * (1 - y * .7);
      if (gorunur <= .02) continue;
      c.drawCircle(
        Offset(x * en, y * yuk * .8),
        r,
        Paint()
          ..color = Color.fromRGBO(244, 236, 222, gorunur * (.35 + .55 * p)),
      );
    }
    if (bulut != null) {
      final d = g.dogus, b = g.batis;
      c.saveLayer(alan, Paint()..blendMode = BlendMode.softLight);
      c.drawImageRect(
        bulut,
        Rect.fromLTWH(
          0,
          bulut.height * .04,
          bulut.width.toDouble(),
          bulut.height * .4,
        ),
        Rect.fromLTRB(o(d - 60) * en, 0, o(b + 60) * en, yuk),
        Paint()
          ..filterQuality = FilterQuality.medium
          ..colorFilter = const ColorFilter.matrix([
            .55, .55, .3, 0, -52, //
            .55, .55, .3, 0, -52,
            .55, .55, .3, 0, -52,
            0, 0, 0, 1, 0,
          ]),
      );
      c.drawRect(
        alan,
        Paint()
          ..blendMode = BlendMode.dstIn
          ..shader = ui.Gradient.linear(
            Offset.zero,
            Offset(en, 0),
            const [
              Color(0x00000000), Color(0x80000000), //
              Color(0x80000000), Color(0x00000000),
            ],
            [o(d - 40), o(d + 90), o(b - 90), o(b + 40)],
          ),
      );
      c.restore();
    }
    resim = await k.endRecording().toImage(_en, _yuk);
    bulut?.dispose();
    degisti.value++;
  }

  /// Resim gelene kadar aynı günün düz rengi.
  static Color renk(double dk, Gun g) => _nokta(_yukseklik(dk % 1440, g), .6);
}

/// Sürüklenen saat: gün parmağın altından kayar, mor işaret yerinde durur.
/// Hızlı atınca akar, 5 dakikaya oturur.
class SaatSecici extends StatefulWidget {
  /// Gece yarısından dakika.
  final ValueNotifier<int> dk;
  const SaatSecici(this.dk, {super.key});
  @override
  State<SaatSecici> createState() => _SaatSeciciState();
}

class _SaatSeciciState extends State<SaatSecici>
    with SingleTickerProviderStateMixin {
  /// Bir dakika kaç px.
  static const _px = 1.25;
  late final _c = AnimationController.unbounded(
    vsync: this,
    value: widget.dk.value.toDouble(),
  );

  @override
  void initState() {
    super.initState();
    GunGogu.yukle();
    _c.addListener(_oku);
  }

  void _oku() {
    final v = (((_c.value / 5).round() * 5) % 1440 + 1440) % 1440;
    if (v == widget.dk.value) return;
    v % 60 == 0 ? Haptics.tap() : Haptics.select();
    widget.dk.value = v;
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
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
      if (!mounted) return;
    }
    _otur((_c.value / 5).round() * 5.0);
  }

  void _otur(double h) => _c.animateTo(
    h,
    duration: const Duration(milliseconds: 260),
    curve: Hareket.agir,
  );

  void _adim(int d) => _otur(((_c.value / 5).round() * 5 + d).toDouble());

  @override
  Widget build(BuildContext context) => Column(
    children: [
      Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          IkinciDugme(
            null,
            simge: const Simge(Cizim.eksi, boy: 20, kalin: 2.4),
            en: 48,
            yuk: 48,
            etiket: context.m('5 dakika geri', '5 minutes earlier'),
            dokun: () => _adim(-5),
          ),
          SizedBox(
            width: 196,
            child: ValueListenableBuilder<int>(
              valueListenable: widget.dk,
              builder: (_, v, _) => FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(saatGoster(v), style: dar(76, k: 850, g: 64)),
              ),
            ),
          ),
          IkinciDugme(
            null,
            simge: const Simge(Cizim.arti, boy: 20, kalin: 2.4),
            en: 48,
            yuk: 48,
            etiket: context.m('5 dakika ileri', '5 minutes later'),
            dokun: () => _adim(5),
          ),
        ],
      ),
      const SizedBox(height: 14),
      ValueListenableBuilder<int>(
        valueListenable: widget.dk,
        builder: (_, v, c) => Semantics(
          slider: true,
          value: saatGoster(v),
          increasedValue: saatGoster((v + 5) % 1440),
          decreasedValue: saatGoster((v + 1435) % 1440),
          onIncrease: () => _adim(5),
          onDecrease: () => _adim(-5),
          child: c,
        ),
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onHorizontalDragDown: (_) => _c.stop(),
          onHorizontalDragUpdate: (d) => _c.value -= d.delta.dx / _px,
          onHorizontalDragEnd: (d) => _birak(d.primaryVelocity ?? 0),
          onHorizontalDragCancel: () => _otur((_c.value / 5).round() * 5.0),
          child: RepaintBoundary(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: CustomPaint(
                size: const Size(double.infinity, 118),
                painter: _SaatBoya(_c),
              ),
            ),
          ),
        ),
      ),
    ],
  );
}

class _SaatBoya extends CustomPainter {
  final AnimationController c;
  _SaatBoya(this.c) : super(repaint: Listenable.merge([c, GunGogu.degisti]));
  final _g = GunGogu.gun();

  @override
  void paint(Canvas canvas, Size s) {
    const px = _SaatSeciciState._px;
    final orta = s.width / 2;
    final gunEn = 1440 * px;
    final v = c.value;
    double x(double dk) => orta + (dk - v) * px;
    final ilk = ((v - orta / px) / 1440).floor(),
        son = ((v + orta / px) / 1440).floor();
    for (var g = ilk; g <= son; g++) {
      final r = Rect.fromLTWH(x(g * 1440.0), 0, gunEn, s.height);
      final im = GunGogu.resim;
      if (im == null) {
        for (var d = 0; d < 1440; d += 30) {
          canvas.drawRect(
            Rect.fromLTWH(r.left + d * px, 0, 30 * px + .6, s.height),
            Paint()..color = GunGogu.renk(d + 15, _g),
          );
        }
      } else {
        canvas.drawImageRect(
          im,
          Offset.zero & Size(im.width.toDouble(), im.height.toDouble()),
          r,
          Paint()..filterQuality = FilterQuality.medium,
        );
      }
    }
    final alan = Offset.zero & s;
    canvas.drawRect(
      alan,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0x000F131A), Color(0x400F131A), Color(0xB30F131A)],
          stops: [0, .45, 1],
        ).createShader(alan),
    );
    canvas.drawRect(
      alan,
      Paint()
        ..shader = const LinearGradient(
          colors: [
            Color(0x990F131A), Color(0x000F131A), //
            Color(0x000F131A), Color(0x990F131A),
          ],
          stops: [0, .28, .72, 1],
        ).createShader(alan),
    );
    // Her çentik 10 dakika, uzun olan saat başı.
    final p = Paint();
    final bas = ((v - orta / px) / 10).floor() * 10;
    for (var d = bas; d <= v + orta / px + 10; d += 10) {
      final saat = d % 60 == 0;
      final yarim = d % 30 == 0;
      final h = saat
          ? 26.0
          : yarim
          ? 17.0
          : 10.0;
      p.color = Renk.kemik.withValues(alpha: saat ? 1 : .55);
      canvas.drawRect(
        Rect.fromLTWH(x(d.toDouble()) - .9, s.height - h, 1.8, h),
        p,
      );
      if (saat) {
        final n = ((d ~/ 60) % 24 + 24) % 24;
        final t = TextPainter(
          text: TextSpan(text: '$n', style: yazi(16, k: 700)),
          textDirection: TextDirection.ltr,
        )..layout();
        t.paint(
          canvas,
          Offset(x(d.toDouble()) - t.width / 2, s.height - h - 29),
        );
        t.dispose();
      }
    }
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(orta - 2, s.height - 34, 4, 34),
        const Radius.circular(2),
      ),
      Paint()..color = Renk.mor2,
    );
  }

  @override
  bool shouldRepaint(_SaatBoya e) => e.c != c;
}

/// Tek saat soran yaprak. Kaydedilirse gece yarısından dakika döner.
Future<int?> saatSor(
  BuildContext context, {
  required String baslik,
  String? alt,
  required int dk,
}) => yaprakAc<int>(
  context,
  baslikYazi: baslik,
  altYazi: alt,
  yap: (c) => _SaatSor(dk),
);

class _SaatSor extends StatefulWidget {
  final int dk;
  const _SaatSor(this.dk);
  @override
  State<_SaatSor> createState() => _SaatSorState();
}

class _SaatSorState extends State<_SaatSor> {
  late final _dk = ValueNotifier(widget.dk);
  @override
  void dispose() {
    _dk.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      SaatSecici(_dk),
      const SizedBox(height: 20),
      AnaDugme(
        context.m('Kaydet', 'Save'),
        dokun: () => Navigator.pop(context, _dk.value),
      ),
    ],
  );
}

/// Haftanın yedi günü; en az biri seçili kalır.
class GunSecici extends StatelessWidget {
  final Set<int> secili;
  final ValueChanged<Set<int>> degis;
  const GunSecici({super.key, required this.secili, required this.degis});

  static String kisa(BuildContext c, int gun) => haftaGunuIki(c, gun);

  @override
  Widget build(BuildContext context) => Row(
    children: [
      for (var g = 1; g <= 7; g++)
        Expanded(
          child: Padding(
            padding: EdgeInsetsDirectional.only(start: g == 1 ? 0 : 5),
            child: Basilir(
              etiket: haftaGunu(context, g),
              secili: secili.contains(g),
              dokun: () {
                final y = {...secili};
                y.contains(g) ? y.remove(g) : y.add(g);
                if (y.isNotEmpty) degis(y);
              },
              child: AnimatedContainer(
                duration: Hareket.kisa,
                height: 46,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(Olcu.kucukKose),
                  color: secili.contains(g)
                      ? Renk.kemik
                      : const Color(0xFF12161D),
                ),
                child: Text(
                  kisa(context, g),
                  textScaler: TextScaler.linear(
                    math.min(1.15, MediaQuery.textScalerOf(context).scale(1)),
                  ),
                  style: yazi(
                    15,
                    k: 700,
                    renk: secili.contains(g) ? Renk.murekkep : Renk.sonuk,
                  ),
                ),
              ),
            ),
          ),
        ),
    ],
  );
}
