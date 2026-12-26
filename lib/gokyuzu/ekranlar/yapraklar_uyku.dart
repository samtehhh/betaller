import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/app_provider.dart';
import '../../utils/haptics.dart';
import '../../utils/num_format.dart';
import '../../utils/saat.dart';
import '../eylem.dart';
import '../gun.dart';
import '../parcalar.dart';
import '../tema.dart';
import 'bugun_alt_cizim.dart';
import 'yapraklar_hafta.dart';

/// Dün gecenin uykusu: gece şeridinde yatış ve kalkış ucu sürüklenir.
class UykuYapragi extends StatefulWidget {
  const UykuYapragi({super.key});
  @override
  State<UykuYapragi> createState() => _UykuYapragiState();
}

class _UykuYapragiState extends State<UykuYapragi> {
  late final Gun _g;
  late final double _hedef;

  /// Şeridin sol ucu (gece yarısından dakika) ve ondan sonra yatış, kalkış.
  late final int _taban;
  late final ValueNotifier<(int, int)> _u;

  static const _boy = 1200; // 20 saat

  @override
  void initState() {
    super.initState();
    final p = context.read<AppProvider>();
    _g = gunOku(p);
    _hedef = p.dailyTargets?.sleepH ?? 8;
    final y = _g.yatis;
    final aksam = y >= 18 * 60 || y <= 4 * 60;
    _taban = aksam ? 18 * 60 : ((y - 180) ~/ 60 * 60 + 1440) % 1440;
    final bas = (y - _taban + 1440) % 1440;
    final saat = p.todaySleep > 0 ? p.todaySleep : _hedef;
    final dk = ((saat * 60) / 5).round() * 5;
    _u = ValueNotifier((bas, math.min(_boy, bas + dk)));
  }

  @override
  void dispose() {
    _u.dispose();
    super.dispose();
  }

  void _kaydet() {
    final (a, b) = _u.value;
    final saat = (b - a) / 60;
    if (!uykuYaz(context, saat)) return;
    Haptics.success();
    final p = context.read<AppProvider>();
    final cm = geceKazanci(_g, saat);
    haberVer(
      context,
      cm < .05
          ? context.m('${sureYaz(context, saat)} yazıldı', '{0} logged', [
              sureYaz(context, saat),
            ])
          : context.m(
              '${sureYaz(context, saat)} yazıldı, ${p.formatHeightAmount(cm)} geri aldın',
              '{0} logged, you got {1} back',
              [sureYaz(context, saat), p.formatHeightAmount(cm)],
            ),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final p = context.watch<AppProvider>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          context.m('Dün gece kaç saat uyudun?', 'How long did you sleep?'),
          style: baslik(25),
        ),
        const SizedBox(height: 10),
        ValueListenableBuilder<(int, int)>(
          valueListenable: _u,
          builder: (context, u, _) {
            final saat = (u.$2 - u.$1) / 60;
            final cm = geceKazanci(_g, saat);
            return Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                BuyukSure(u.$2 - u.$1),
                const SizedBox(width: 14),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 9),
                    child: Text(
                      cm < .05
                          ? context.m(
                              'Bu kadarı boyunu geri getirmez',
                              'Too short to bring your height back',
                            )
                          : saat >= _hedef - .25
                          ? context.m(
                              'Boyunun ${bagla(p.formatHeightAmount(cm))} kadarı geri geldi',
                              'Gave you {0} back',
                              [bagla(p.formatHeightAmount(cm))],
                            )
                          : context.m(
                              '${bagla(p.formatHeightAmount(cm))} geri geldi, ihtiyacın ${bagla(sureYaz(context, _hedef))}',
                              '{0} back, you need {1}',
                              [
                                bagla(p.formatHeightAmount(cm)),
                                bagla(sureYaz(context, _hedef)),
                              ],
                            ),
                      style: ince(15),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
        const SizedBox(height: 14),
        UykuSeridi(u: _u, taban: _taban, boy: _boy, gun: _g),
        const SizedBox(height: 18),
        AnaDugme(context.m('Kaydet', 'Save'), dokun: _kaydet),
        const SizedBox(height: 24),
        Text(context.m('Son 7 gece', 'Last 7 nights'), style: baslik(19)),
        const SizedBox(height: 10),
        YediGun(
          kayit: p.sleepLog,
          hedef: _hedef,
          hedefYazi: context.m(
            'hedef ${bagla(sureYaz(context, _hedef))}',
            'goal {0}',
            [bagla(sureYaz(context, _hedef))],
          ),
          renk: const Color(0xFF6F7FC8),
          yaz: (v) => v.fixedL(1),
        ),
      ],
    );
  }
}

/// "7 sa 50 dk": rakamlar büyük, birimler küçük.
class BuyukSure extends StatelessWidget {
  final int dk;
  final double boy;
  const BuyukSure(this.dk, {super.key, this.boy = 72});
  @override
  Widget build(BuildContext context) {
    final b = yazi(17, k: 620, renk: Renk.ikinci);
    final r = dar(boy, k: 850, g: 66, sat: 1);
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(text: '${dk ~/ 60}', style: r),
          TextSpan(text: context.m(' sa ', ' h '), style: b),
          TextSpan(text: (dk % 60).toString().padLeft(2, '0'), style: r),
          TextSpan(text: context.m(' dk', ' min'), style: b),
        ],
      ),
      maxLines: 1,
      textScaler: TextScaler.noScaling,
    );
  }
}

class UykuSeridi extends StatefulWidget {
  final ValueNotifier<(int, int)> u;
  final int taban, boy;
  final Gun gun;
  const UykuSeridi({
    super.key,
    required this.u,
    required this.taban,
    required this.boy,
    required this.gun,
  });
  @override
  State<UykuSeridi> createState() => _UykuSeridiState();
}

class _UykuSeridiState extends State<UykuSeridi> {
  int _tutulan = 0; // 1 yatış, 2 kalkış, 3 ikisi
  double _x = 0;
  double _basA = 0, _basB = 0, _ilk = 0;
  final _elde = ValueNotifier<int>(0);

  @override
  void dispose() {
    _elde.dispose();
    super.dispose();
  }

  double _en(BuildContext c) => (c.size?.width ?? 353) - 2 * _SeritBoya.pay;

  void _in(DragDownDetails e) {
    final px = _en(context) / widget.boy;
    final (a, b) = widget.u.value;
    final xa = _SeritBoya.pay + a * px, xb = _SeritBoya.pay + b * px;
    final x = e.localPosition.dx;
    final da = (x - xa).abs(), db = (x - xb).abs();
    _tutulan = x > xa + 34 && x < xb - 34 ? 3 : (da <= db ? 1 : 2);
    _ilk = _x = x;
    _basA = a.toDouble();
    _basB = b.toDouble();
    _elde.value = _tutulan;
  }

  void _kay(DragUpdateDetails e) {
    _x += e.delta.dx;
    final dk = (_x - _ilk) / _en(context) * widget.boy;
    int y(double v) => (v / 5).round() * 5;
    final (a0, b0) = widget.u.value;
    var a = a0, b = b0;
    switch (_tutulan) {
      case 1:
        a = y(_basA + dk).clamp(math.max(0, b0 - 14 * 60), b0 - 30);
      case 2:
        b = y(_basB + dk).clamp(a0 + 30, math.min(widget.boy, a0 + 14 * 60));
      case 3:
        final k = y(dk).clamp(-_basA.round(), widget.boy - _basB.round());
        a = _basA.round() + k;
        b = _basB.round() + k;
    }
    if (a == a0 && b == b0) return;
    if (a ~/ 15 != a0 ~/ 15 || b ~/ 15 != b0 ~/ 15) Haptics.select();
    widget.u.value = (a, b);
  }

  void _birak() {
    _tutulan = 0;
    _elde.value = 0;
  }

  void _adim(int uc, int dk) {
    final (a, b) = widget.u.value;
    widget.u.value = uc == 1
        ? ((a + dk).clamp(0, b - 30), b)
        : (a, (b + dk).clamp(a + 30, widget.boy));
  }

  @override
  Widget build(BuildContext context) => Semantics(
    slider: true,
    label: context.m('Kalkış saati', 'Wake time'),
    value: saatGoster(widget.taban + widget.u.value.$2),
    increasedValue: saatGoster(widget.taban + widget.u.value.$2 + 15),
    decreasedValue: saatGoster(widget.taban + widget.u.value.$2 - 15),
    onIncrease: () => _adim(2, 15),
    onDecrease: () => _adim(2, -15),
    child: GestureDetector(
      behavior: HitTestBehavior.opaque,
      onHorizontalDragDown: _in,
      onHorizontalDragUpdate: _kay,
      onHorizontalDragEnd: (_) => _birak(),
      onHorizontalDragCancel: _birak,
      child: RepaintBoundary(
        child: CustomPaint(
          size: const Size(double.infinity, 176),
          painter: _SeritBoya(
            u: widget.u,
            elde: _elde,
            taban: widget.taban,
            boy: widget.boy,
            gun: widget.gun,
            yattin: context.m('Yattın', 'Asleep'),
            kalktin: context.m('Kalktın', 'Awake'),
          ),
        ),
      ),
    ),
  );
}

class _SeritBoya extends CustomPainter {
  final ValueNotifier<(int, int)> u;
  final ValueNotifier<int> elde;
  final int taban, boy;
  final Gun gun;
  final String yattin, kalktin;
  _SeritBoya({
    required this.u,
    required this.elde,
    required this.taban,
    required this.boy,
    required this.gun,
    required this.yattin,
    required this.kalktin,
  }) : super(repaint: Listenable.merge([u, elde]));

  static const pay = 8.0;

  static const _gunduz = Color(0xFF5D93CC);
  static const _kizil = Color(0xFFDD9562);
  static const _mor = Color(0xFF4A3F78);
  static const _gece = Color(0xFF111738);

  /// Göğün [t] (gece yarısından dakika) anındaki rengi; gerçek gün doğumu
  /// ve batımına göre.
  Color _renk(double t) {
    double d; // ufkun altına inişten beri / doğuşa kalan, dakika
    final gece = t >= gun.batis || t <= gun.dogus;
    if (gece) {
      final bat = (t - gun.batis + 1440) % 1440;
      final dog = (gun.dogus - t + 1440) % 1440;
      d = math.min(bat, dog);
      return d < 45
          ? Color.lerp(_kizil, _mor, d / 45)!
          : Color.lerp(_mor, _gece, ((d - 45) / 60).clamp(0, 1))!;
    }
    d = math.min(t - gun.dogus, gun.batis - t);
    return Color.lerp(_kizil, _gunduz, (d / 80).clamp(0, 1))!;
  }

  @override
  void paint(Canvas c, Size s) {
    const ust = 52.0, alt = 144.0;
    final r = Rect.fromLTRB(pay, ust, s.width - pay, alt);
    final rr = RRect.fromRectAndRadius(r, const Radius.circular(12));
    final px = r.width / boy;
    double x(num m) => pay + m * px;
    final (a, b) = u.value;

    c.save();
    c.clipRRect(rr);
    const n = 40;
    c.drawRect(
      r,
      Paint()
        ..shader = LinearGradient(
          colors: [
            for (var i = 0; i <= n; i++) _renk((taban + boy * i / n) % 1440),
          ],
          stops: [for (var i = 0; i <= n; i++) i / n],
        ).createShader(r),
    );
    // Yıldızlar yalnız karanlıkta.
    final yz = math.Random(7);
    for (var i = 0; i < 70; i++) {
      final m = yz.nextDouble() * boy;
      final yy = ust + yz.nextDouble() * (alt - ust) * .8;
      final t = (taban + m) % 1440;
      final bat = (t - gun.batis + 1440) % 1440;
      final dog = (gun.dogus - t + 1440) % 1440;
      final k = yumusak(math.min(bat, dog), 70, 150);
      final gece = t >= gun.batis || t <= gun.dogus;
      final o = yz.nextDouble();
      if (!gece || k <= 0) continue;
      c.drawCircle(
        Offset(x(m), yy),
        .5 + o * .8,
        Paint()..color = Renk.kemik.withValues(alpha: k * (.3 + .6 * o)),
      );
    }
    c.drawRect(
      Rect.fromLTRB(pay, alt - 26, s.width - pay, alt),
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0x00060810), Color(0x8C060810)],
        ).createShader(Rect.fromLTRB(0, alt - 26, 1, alt)),
    );
    // Uyanık geçen yerler sönük.
    final p = Paint()..color = const Color(0xB8161B24);
    c.drawRect(Rect.fromLTRB(pay, ust, x(a), alt), p);
    c.drawRect(Rect.fromLTRB(x(b), ust, s.width - pay, alt), p);
    c.restore();

    // Her çentik bir saat; sayı üç saatte bir.
    for (var m = 0; m <= boy; m += 60) {
      final h = (taban + m) ~/ 60 % 24;
      final uc = h % 3 == 0;
      c.drawRect(
        Rect.fromLTWH(x(m) - .7, alt + 6, 1.4, uc ? 10 : 6),
        Paint()..color = Renk.kemik.withValues(alpha: uc ? .8 : .36),
      );
      if (uc) {
        tuvalYaz(
          c,
          saatBasi(h),
          x(m),
          alt + 30,
          yazi(12.5, k: 580, renk: Renk.ikinci),
          hiza: m == 0 ? 0 : (m == boy ? 2 : 1),
        );
      }
    }

    // Seçilen gecenin üst ve alt kenarı.
    final k = Paint()..color = Renk.kemik;
    c.drawRect(Rect.fromLTRB(x(a), ust - 2, x(b), ust), k);
    c.drawRect(Rect.fromLTRB(x(a), alt, x(b), alt + 2), k);
    for (final (i, m) in [(1, a), (2, b)]) {
      final tut = elde.value == i || elde.value == 3;
      final tr = RRect.fromRectAndRadius(
        Rect.fromLTRB(x(m) - 8, ust - 6, x(m) + 8, alt + 6),
        const Radius.circular(6),
      );
      c.drawRRect(
        tr.shift(const Offset(-2, 5)),
        Paint()
          ..color = const Color(0x80000000)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4),
      );
      c.drawRRect(
        tr,
        Paint()
          ..shader = LinearGradient(
            colors: tut
                ? const [Color(0xFFE6DCCA), Colors.white]
                : const [Color(0xFFD5CBB8), Color(0xFFFBF6EC)],
          ).createShader(tr.outerRect),
      );
      for (final dx in [-2.5, 2.5]) {
        c.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromCenter(
              center: Offset(x(m) + dx, (ust + alt) / 2),
              width: 1.6,
              height: 22,
            ),
            const Radius.circular(1),
          ),
          Paint()..color = const Color(0x801A212C),
        );
      }
    }

    // Saatler uçların üstünde; dar gecede birbirini itmez.
    const gen = 62.0;
    var xa = x(a).clamp(gen / 2, s.width - gen * 1.5 - 8);
    var xb = x(b).clamp(gen * 1.5 + 8, s.width - gen / 2);
    if (xb - xa < gen + 10) {
      final o = (xa + xb) / 2;
      xa = o - gen / 2 - 5;
      xb = o + gen / 2 + 5;
    }
    for (final (ad, m, xx) in [(yattin, a, xa), (kalktin, b, xb)]) {
      tuvalYaz(c, ad, xx, 12, yazi(13, k: 560, renk: Renk.ikinci), hiza: 1);
      tuvalYaz(c, saatGoster((taban + m) % 1440), xx, 37, dar(27), hiza: 1);
    }
  }

  @override
  bool shouldRepaint(_SeritBoya e) =>
      e.taban != taban || e.boy != boy || e.gun != gun || e.yattin != yattin;
}
