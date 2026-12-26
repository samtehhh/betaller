import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/app_provider.dart';
import '../../utils/calculations.dart';
import '../../utils/haptics.dart';
import '../../utils/saat.dart';
import '../eylem.dart';
import '../gun.dart';
import '../parcalar.dart';
import '../tema.dart';
import '../yollar.dart';
import 'bugun_alt_cizim.dart';

/// Yatış saati: gece göğünün altında sürüklenen saat cetveli, altında
/// hatırlatması.
class YatisYapragi extends StatefulWidget {
  const YatisYapragi({super.key});
  @override
  State<YatisYapragi> createState() => _YatisYapragiState();
}

class _YatisYapragiState extends State<YatisYapragi> {
  static const _once = [15, 30, 60];
  late final ValueNotifier<int> _saat; // gece yarısından dakika
  late bool _ac;
  int _secili = 1;
  bool _izinYok = false, _bekle = false;

  @override
  void initState() {
    super.initState();
    final p = context.read<AppProvider>();
    final yatis = Gun.icin(p.profile, 170, DateTime.now()).yatis;
    _saat = ValueNotifier(yatis);
    _ac = p.isPremium && hatirlaticiKurulu(p, 'sleep');
    final r = hatirlatici(p, 'sleep');
    if (r != null) {
      final d = (yatis - r.hour * 60 - r.minute + 1440) % 1440;
      _secili = _once.contains(d) ? _once.indexOf(d) : 2;
    }
  }

  @override
  void dispose() {
    _saat.dispose();
    super.dispose();
  }

  void _degistir(bool v) {
    final p = context.read<AppProvider>();
    // Yatış hatırlatması yalnız Pro'da gönderilir.
    if (v && !p.isPremium) {
      proAc(
        context,
        neden: context.m(
          'Yatış hatırlatması Pro\'da.',
          'The bedtime reminder is part of Pro.',
        ),
        kaynak: 'yatis_hatirlatma',
      );
      return;
    }
    setState(() {
      _ac = v;
      _izinYok = false;
    });
  }

  Future<void> _kaydet() async {
    if (_bekle) return;
    final p = context.read<AppProvider>();
    final yatis = _saat.value;
    final haber = (yatis - _once[_secili] + 1440) % 1440;
    setState(() => _bekle = true);
    final pr = p.profile;
    if (pr != null) p.updateProfile(pr.copyWith(bedtime: saatYaz(yatis)));
    final oldu = await hatirlaticiDegistir(
      context,
      'sleep',
      ac: _ac,
      saat: haber ~/ 60,
      dakika: haber % 60,
    );
    if (!mounted) return;
    if (_ac && !oldu) {
      setState(() {
        _bekle = false;
        _ac = false;
        _izinYok = true;
      });
      return;
    }
    Haptics.success();
    haberVer(
      context,
      _ac
          ? context.m(
              'Yatışın ${saatGoster(yatis)}, ${saatteYaz(context, haber)} haber veririz',
              'Bedtime {0}, we remind you {1}',
              [saatGoster(yatis), saatteYaz(context, haber)],
            )
          : context.m(
              'Yatışın ${saatGoster(yatis)} oldu',
              'Bedtime set to {0}',
              [saatGoster(yatis)],
            ),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final p = context.watch<AppProvider>();
    final ihtiyac = Calculations.dailySleepNeed(p.profile?.age ?? 16);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          context.m('Kaçta yatıyorsun?', 'When do you go to bed?'),
          style: baslik(25),
        ),
        const SizedBox(height: 14),
        ClipRRect(
          borderRadius: BorderRadius.circular(Olcu.kartKose),
          child: SizedBox(
            height: 246,
            child: Stack(
              children: [
                Positioned.fill(
                  child: Image.asset(
                    'assets/gokyuzu/gok-gece.webp',
                    fit: BoxFit.cover,
                    alignment: const Alignment(0, -.5),
                    cacheWidth: 900,
                    excludeFromSemantics: true,
                  ),
                ),
                Positioned(
                  left: 18,
                  right: 18,
                  top: 16,
                  child: ValueListenableBuilder<int>(
                    valueListenable: _saat,
                    builder: (context, v, _) => Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        FittedBox(
                          child: Text(
                            saatGoster(v),
                            textScaler: TextScaler.noScaling,
                            style: dar(118, k: 850, g: 64, sat: 1),
                          ),
                        ),
                        Text(
                          context.m(
                            '${bagla(sureYaz(context, ihtiyac))} uyursan ${saatteYaz(context, (v + (ihtiyac * 60).round()) % 1440)} kalkarsın',
                            '{0} of sleep has you up {1}',
                            [
                              bagla(sureYaz(context, ihtiyac)),
                              saatteYaz(
                                context,
                                (v + (ihtiyac * 60).round()) % 1440,
                              ),
                            ],
                          ),
                          style: yazi(16, k: 560, sat: 1.3),
                        ),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  height: 76,
                  child: SaatCetveli(
                    deger: _saat,
                    enAz: 18 * 60,
                    enCok: 29 * 60,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 10),
        ValueListenableBuilder<int>(
          valueListenable: _saat,
          builder: (context, v, _) {
            final h = (v - _once[_secili] + 1440) % 1440;
            return Satir(
              ad: context.m('Hatırlat', 'Remind me'),
              alt: _izinYok
                  ? null
                  : !p.isPremium
                  ? context.m('Pro\'da açılır', 'Comes with Pro')
                  : _ac
                  ? context.m(
                      'Her akşam ${saatteYaz(context, h)} haber veririz',
                      'Every evening {0}',
                      [saatteYaz(context, h)],
                    )
                  : context.m('Kapalı', 'Off'),
              son: Anahtar(
                acik: _ac,
                degis: _degistir,
                etiket: context.m('Yatış hatırlatması', 'Bedtime reminder'),
              ),
              dokun: () => _degistir(!_ac),
            );
          },
        ),
        if (_izinYok)
          Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: Text(
              context.m(
                'Bildirim izni kapalı. Telefonunun Ayarlar bölümünde BeTaller\'ı bul, Bildirimler\'i aç, sonra yeniden dene.',
                'Notifications are blocked. Open Settings on your phone, find BeTaller, allow Notifications, then try again.',
              ),
              style: ince(15, const Color(0xFFE8B9A8)),
            ),
          ),
        AnimatedSize(
          duration: Hareket.kisa,
          curve: Hareket.agir,
          alignment: Alignment.topCenter,
          child: !_ac
              ? const SizedBox(width: double.infinity)
              : Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: Parcali(
                    genis: true,
                    secili: _secili,
                    sec: (i) => setState(() => _secili = i),
                    secenekler: [
                      context.m('15 dk önce', '15 min'),
                      context.m('30 dk önce', '30 min'),
                      context.m('1 saat önce', '1 hour§before bed'),
                    ],
                  ),
                ),
        ),
        AnaDugme(context.m('Kaydet', 'Save'), bekle: _bekle, dokun: _kaydet),
      ],
    );
  }
}

/// Ortası seçilen saat olan cetvel: 5 dakikalık çentikler, 30'da bir sayı.
class SaatCetveli extends StatefulWidget {
  final ValueNotifier<int> deger;

  /// Gece yarısını geçen saatler 24'ün üstüne eklenir (01:00 = 25*60).
  final int enAz, enCok;
  const SaatCetveli({
    super.key,
    required this.deger,
    required this.enAz,
    required this.enCok,
  });
  @override
  State<SaatCetveli> createState() => _SaatCetveliState();
}

class _SaatCetveliState extends State<SaatCetveli>
    with SingleTickerProviderStateMixin {
  static const _px = 2.3; // bir dakika
  late final _y = ValueNotifier<double>(_ac(widget.deger.value));
  late final AnimationController _c;
  double _bas = 0, _son = 0;

  @override
  void initState() {
    super.initState();
    _c = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 520),
    )..addListener(_yuru);
  }

  double _ac(int v) => (v < widget.enAz ? v + 1440 : v)
      .clamp(widget.enAz, widget.enCok)
      .toDouble();

  @override
  void dispose() {
    _c.dispose();
    _y.dispose();
    super.dispose();
  }

  void _yaz(double v) {
    _y.value = v.clamp(widget.enAz.toDouble(), widget.enCok.toDouble());
    final s = (_y.value / 5).round() * 5 % 1440;
    if (s != widget.deger.value) {
      widget.deger.value = s;
      Haptics.select();
    }
  }

  void _yuru() => _yaz(_bas + (_son - _bas) * Hareket.agir.transform(_c.value));

  void _git(double hedef) {
    _bas = _y.value;
    _son = ((hedef / 5).round() * 5.0).clamp(
      widget.enAz.toDouble(),
      widget.enCok.toDouble(),
    );
    _c.forward(from: 0);
  }

  @override
  Widget build(BuildContext context) => Semantics(
    slider: true,
    label: context.m('Yatış saati', 'Bedtime'),
    value: saatGoster(widget.deger.value),
    increasedValue: saatGoster(widget.deger.value + 15),
    decreasedValue: saatGoster(widget.deger.value - 15),
    onIncrease: () => _git(_y.value + 15),
    onDecrease: () => _git(_y.value - 15),
    child: GestureDetector(
      behavior: HitTestBehavior.opaque,
      onHorizontalDragStart: (_) => _c.stop(),
      onHorizontalDragUpdate: (e) => _yaz(_y.value - e.delta.dx / _px),
      onHorizontalDragEnd: (e) =>
          _git(_y.value - e.velocity.pixelsPerSecond.dx / _px * .16),
      onTapUp: (e) =>
          _git(_y.value + (e.localPosition.dx - context.size!.width / 2) / _px),
      child: RepaintBoundary(
        child: CustomPaint(
          size: Size.infinite,
          painter: _CetvelBoya(_y, widget.enAz, widget.enCok),
        ),
      ),
    ),
  );
}

class _CetvelBoya extends CustomPainter {
  final ValueNotifier<double> y;
  final int enAz, enCok;
  _CetvelBoya(this.y, this.enAz, this.enCok) : super(repaint: y);

  @override
  void paint(Canvas c, Size s) {
    c.drawRect(
      Offset.zero & s,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0x000F131A), Color(0xB30B0E14)],
        ).createShader(Offset.zero & s),
    );
    const px = _SaatCetveliState._px;
    final o = s.width / 2;
    final bas = ((y.value - o / px) / 5).floor() * 5;
    for (var m = bas; m <= y.value + o / px + 5; m += 5) {
      if (m < enAz || m > enCok) continue;
      final x = o + (m - y.value) * px;
      final u = 1 - math.pow((x - o).abs() / (o * 1.08), 2).toDouble();
      if (u <= 0) continue;
      final yarim = m % 30 == 0, on = m % 15 == 0;
      c.drawRect(
        Rect.fromLTWH(x - .7, 36, 1.4, yarim ? 20 : (on ? 14 : 8)),
        Paint()
          ..color = Renk.kemik.withValues(
            alpha: u * (yarim ? .95 : (on ? .6 : .36)),
          ),
      );
      if (yarim && (x - o).abs() > 26) {
        tuvalYaz(
          c,
          saatGoster(m % 1440),
          x,
          28,
          yazi(13, k: 600, renk: Renk.kemik.withValues(alpha: u * .85)),
          hiza: 1,
        );
      }
    }
    c.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(o - 2, 18, 4, 44),
        const Radius.circular(2),
      ),
      Paint()..color = const Color(0xFF8B52F6),
    );
  }

  @override
  bool shouldRepaint(_CetvelBoya e) => e.enAz != enAz || e.enCok != enCok;
}
