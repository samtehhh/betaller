import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart' show ImageSource;
import 'package:provider/provider.dart';

import '../../providers/app_provider.dart';
import '../../utils/haptics.dart';
import '../../utils/num_format.dart';
import '../../widgets/measure_fields.dart';
import '../parcalar.dart';
import '../tema.dart';
import 'fotograf_parca.dart';

/// Boy fotoğrafı: önce nasıl durulacağı, sonra kamera ya da galeri, sonra
/// fotoğraftaki boy. Kaydedince true döner.
class FotografCek extends StatefulWidget {
  const FotografCek({super.key});
  @override
  State<FotografCek> createState() => _FotografCekState();
}

class _FotografCekState extends State<FotografCek> {
  String? _yol;
  bool _mesgul = false;
  late double _cm;

  @override
  void initState() {
    super.initState();
    final b = context.read<AppProvider>().latestHeight;
    _cm = b > 0 ? b : 170;
  }

  Future<void> _al(ImageSource k) async {
    if (_mesgul) return;
    setState(() => _mesgul = true);
    final y = await fotografAl(
      context,
      k,
      klasor: 'progress_photos',
      ek: 'photo',
    );
    if (!mounted) {
      fotografAt(y);
      return;
    }
    setState(() {
      _mesgul = false;
      if (y != null) _yol = y;
    });
  }

  void _geri() {
    if (_yol != null) {
      fotografAt(_yol);
      setState(() => _yol = null);
    } else {
      Navigator.pop(context, false);
    }
  }

  void _oynat(int yon) {
    final u = context.read<AppProvider>().units;
    final double yeni;
    if (u.imperialHeight) {
      final yarim = (u.heightNumber(_cm) * 2).round() + yon;
      yeni = u.heightFromNumber(yarim / 2);
    } else {
      yeni = ((_cm * 10).round() + yon) / 10;
    }
    setState(() => _cm = yeni.clamp(80.0, 250.0));
  }

  Future<void> _yaz() async {
    final v = await boyYaz(context, _cm);
    if (v != null && mounted) setState(() => _cm = v);
  }

  void _kaydet() {
    final p = context.read<AppProvider>();
    final ikinci = p.progressPhotos.length == 1;
    p.addProgressPhoto(_yol!, _cm);
    ikinci ? Haptics.impact() : Haptics.success();
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) => PopScope(
    canPop: _yol == null,
    onPopInvokedWithResult: (cikti, _) {
      if (!cikti) _geri();
    },
    child: Scaffold(
      backgroundColor: Renk.zemin,
      body: AnimatedSwitcher(
        duration: Hareket.orta,
        switchInCurve: Hareket.agir,
        child: _yol == null
            ? _Rehber(
                key: const ValueKey('rehber'),
                mesgul: _mesgul,
                al: _al,
                geri: _geri,
              )
            : _boySor(context),
      ),
    ),
  );

  Widget _boySor(BuildContext context) {
    final u = context.watch<AppProvider>().units;
    final pay = MediaQuery.viewPaddingOf(context);
    return Stack(
      key: const ValueKey('boy'),
      fit: StackFit.expand,
      children: [
        Positioned(
          left: 0,
          right: 0,
          top: 0,
          bottom: 190 + pay.bottom,
          child: FotoResim(_yol!),
        ),
        Positioned(
          left: 0,
          right: 0,
          top: 0,
          bottom: 180 + pay.bottom,
          child: const FotoPerde(altBas: .5),
        ),
        PositionedDirectional(
          start: 12,
          top: pay.top + 4,
          child: YuvarlakDugme(
            Cizim.geri,
            etiket: context.m('Başka fotoğraf', 'Another photo'),
            dokun: _geri,
          ),
        ),
        Positioned(
          left: Olcu.kenar,
          right: Olcu.kenar,
          bottom: math.max(20, pay.bottom + 10),
          child: Center(
            heightFactor: 1,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: Olcu.enGenis),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    context.m(
                      'Bu fotoğrafta boyun kaç?',
                      'How tall are you in this photo?',
                    ),
                    style: baslik(24),
                  ),
                  const SizedBox(height: 18),
                  Row(
                    children: [
                      _tus(Cizim.eksi, () => _oynat(-1)),
                      Expanded(
                        child: Basilir(
                          dokun: _yaz,
                          etiket: context.m('Boyu yaz', 'Type your height'),
                          child: SizedBox(
                            height: 84,
                            child: Center(
                              child: FittedBox(child: BoyYazi(u, _cm, boy: 78)),
                            ),
                          ),
                        ),
                      ),
                      _tus(Cizim.arti, () => _oynat(1)),
                    ],
                  ),
                  const SizedBox(height: 20),
                  AnaDugme(
                    context.m('Fotoğrafı kaydet', 'Save photo'),
                    dokun: _kaydet,
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _tus(Cizim c, VoidCallback f) => BasiliTekrar(
    is_: f,
    child: IkinciDugme(
      null,
      simge: Simge(c, boy: 24, kalin: 2.4),
      en: 60,
      yuk: 60,
      kose: Olcu.dugmeKose,
      etiket: c == Cizim.arti
          ? context.m('Artır', 'Increase')
          : context.m('Azalt', 'Decrease'),
      dokun: f,
    ),
  );
}

/// Basılı tutunca hızlanarak yineler.
class BasiliTekrar extends StatefulWidget {
  final VoidCallback is_;
  final Widget child;
  const BasiliTekrar({super.key, required this.is_, required this.child});
  @override
  State<BasiliTekrar> createState() => _BasiliTekrarState();
}

class _BasiliTekrarState extends State<BasiliTekrar> {
  bool _tut = false;
  Future<void> _basla() async {
    _tut = true;
    var ara = 130;
    while (_tut && mounted) {
      Haptics.select();
      widget.is_();
      await Future<void>.delayed(Duration(milliseconds: ara));
      ara = math.max(40, (ara * .9).round());
    }
  }

  @override
  Widget build(BuildContext context) => GestureDetector(
    onLongPressStart: (_) => _basla(),
    onLongPressEnd: (_) => _tut = false,
    onLongPressCancel: () => _tut = false,
    child: widget.child,
  );
}

/// Boyu klavyeyle yazma yaprağı. 80 ile 250 cm arası kabul edilir.
Future<double?> boyYaz(BuildContext context, double cm) => yaprakAc<double>(
  context,
  baslikYazi: context.m('Boyunu yaz', 'Type your height'),
  yap: (_) => _BoyYaz(cm),
);

class _BoyYaz extends StatefulWidget {
  final double cm;
  const _BoyYaz(this.cm);
  @override
  State<_BoyYaz> createState() => _BoyYazState();
}

class _BoyYazState extends State<_BoyYaz> {
  late final _g = MeasureFields.height(
    context.read<AppProvider>().units,
    widget.cm,
  );
  bool _hata = false;

  @override
  void initState() {
    super.initState();
    // Alandaki sayı da uygulamanın ondalık işaretiyle yazsın.
    if (1.5.fixedL(1).contains(',')) {
      for (final d in _g.controllers) {
        d.text = d.text.replaceAll('.', ',');
      }
    }
  }

  @override
  void dispose() {
    _g.dispose();
    super.dispose();
  }

  Future<void> _tamam() async {
    final v = _g.value;
    if (v == null || v < 80 || v > 250) {
      Haptics.warning();
      setState(() => _hata = true);
      return;
    }
    FocusScope.of(context).unfocus();
    await WidgetsBinding.instance.endOfFrame;
    if (mounted) Navigator.pop(context, v);
  }

  @override
  Widget build(BuildContext context) {
    final u = context.read<AppProvider>().units;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _g.build(
          (d, ek, i) => Row(
            children: [
              Expanded(
                child: YaziAlani(
                  denetci: d,
                  odak: i == 0,
                  tur: const TextInputType.numberWithOptions(decimal: true),
                  hata: _hata && i == 0 ? '' : null,
                  degis: (_) {
                    if (_hata) setState(() => _hata = false);
                  },
                  bitti: _tamam,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                context.sayi(ek),
                style: yazi(16, k: 600, renk: Renk.ikinci),
              ),
            ],
          ),
        ),
        if (_hata)
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Text(
              context.m(
                '${u.formatHeightCompact(80)} ile ${u.formatHeightCompact(250)} arasında olmalı',
                'Enter a height from {0} to {1}',
                [u.formatHeightCompact(80), u.formatHeightCompact(250)],
              ),
              style: yazi(14, k: 560, renk: Renk.kizil),
            ),
          ),
        const SizedBox(height: 16),
        AnaDugme(context.m('Tamam', 'Done'), dokun: _tamam),
      ],
    );
  }
}

// ── Çekim rehberi ──────────────────────────────────────────────────────

class _Rehber extends StatelessWidget {
  final bool mesgul;
  final void Function(ImageSource) al;
  final VoidCallback geri;
  const _Rehber({
    super.key,
    required this.mesgul,
    required this.al,
    required this.geri,
  });

  @override
  Widget build(BuildContext context) {
    final f = context.watch<AppProvider>().progressPhotos;
    final pay = MediaQuery.viewPaddingOf(context);
    return Column(
      children: [
        Expanded(
          child: Stack(
            fit: StackFit.expand,
            children: [
              CekimSahnesi(onceki: f.isEmpty ? null : kayitYol(f.last)),
              PositionedDirectional(
                start: 12,
                top: pay.top + 4,
                child: YuvarlakDugme(
                  Cizim.kapat,
                  etiket: context.m('Kapat', 'Close'),
                  dokun: geri,
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: EdgeInsets.fromLTRB(
            Olcu.kenar,
            4,
            Olcu.kenar,
            math.max(18, pay.bottom + 8),
          ),
          child: Center(
            heightFactor: 1,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: Olcu.enGenis),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    f.isEmpty
                        ? context.m(
                            'Hep aynı yerde, aynı şekilde dur',
                            'Same spot, same stance, every time',
                          )
                        : context.m(
                            'Son fotoğrafındaki gibi dur',
                            'Stand like in your last photo',
                          ),
                    style: baslik(25),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    context.m(
                      'Telefonu göğüs hizasına koy, 2 metre uzaklaş. Ayakların bitişik, kolların serbest olsun. Kamera 3 saniye sonra açılır.',
                      'Set the phone at chest height and step back 2 meters. Feet together, arms loose. The camera opens after 3 seconds.',
                    ),
                    style: ince(16),
                  ),
                  const SizedBox(height: 18),
                  AnaDugme(
                    context.m('Fotoğraf çek', 'Take a photo'),
                    bekle: mesgul,
                    simge: const Simge(
                      Cizim.kamera,
                      boy: 22,
                      renk: Colors.white,
                    ),
                    dokun: () => al(ImageSource.camera),
                  ),
                  const SizedBox(height: 10),
                  IkinciDugme(
                    context.m('Galeriden seç', 'Choose from gallery'),
                    yuk: 52,
                    punto: 16,
                    genis: true,
                    kose: Olcu.dugmeKose,
                    dokun: mesgul ? null : () => al(ImageSource.gallery),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// Rehberin resmi: kadraj köşeleri, göğüs hizası ve direk. [onceki] varsa
/// kişinin kendi son fotoğrafı, yoksa göğün önünde duran biri.
class CekimSahnesi extends StatelessWidget {
  final String? onceki;
  const CekimSahnesi({super.key, this.onceki});

  @override
  Widget build(BuildContext context) {
    final foto = onceki;
    final pay = MediaQuery.viewPaddingOf(context).top;
    return Stack(
      fit: StackFit.expand,
      children: [
        if (foto != null) FotoResim(foto) else GokteKisi(ust: pay + 30),
        const FotoPerde(altBas: .62, ust: .7),
        CustomPaint(
          painter: _KadrajBoya(
            ust: pay + 62,
            yaz: context.m('Telefon bu hizada', 'Phone at this height'),
          ),
        ),
      ],
    );
  }
}

class _KadrajBoya extends CustomPainter {
  final double ust;
  final String yaz;
  const _KadrajBoya({required this.ust, required this.yaz});

  @override
  void paint(Canvas canvas, Size s) {
    final r = Rect.fromLTRB(28, ust, s.width - 28, s.height - 22);
    final p = Paint()
      ..color = Renk.kemik
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;
    const u = 26.0, k = 12.0;
    for (final (x, y, a, b) in [
      (r.left, r.top, 1.0, 1.0),
      (r.right, r.top, -1.0, 1.0),
      (r.left, r.bottom, 1.0, -1.0),
      (r.right, r.bottom, -1.0, -1.0),
    ]) {
      canvas.drawPath(
        Path()
          ..moveTo(x, y + b * u)
          ..lineTo(x, y + b * k)
          ..quadraticBezierTo(x, y, x + a * k, y)
          ..lineTo(x + a * u, y),
        p,
      );
    }
    // Göğüs hizası: kesik çizgi ve yazısı.
    final y = r.top + r.height * .42;
    final c = Paint()
      ..color = Renk.kemik.withValues(alpha: .9)
      ..strokeWidth = 1.6;
    final t = TextPainter(
      text: TextSpan(text: yaz, style: yazi(14, k: 650, sat: 1.1)),
      textDirection: yaziYonu(yaz),
      maxLines: 1,
      ellipsis: '…',
    )..layout(maxWidth: r.width * .6);
    final sagBas = r.right - t.width - 18;
    for (var x = r.left + 2; x < sagBas - 8; x += 11) {
      canvas.drawLine(Offset(x, y), Offset(x + 6, y), c);
    }
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTRB(sagBas - 2, y - 14, r.right + 6, y + 14),
        const Radius.circular(9),
      ),
      Paint()..color = const Color(0xC70F131A),
    );
    t.paint(canvas, Offset(sagBas + 8, y - t.height / 2));
  }

  @override
  bool shouldRepaint(_KadrajBoya e) => e.ust != ust || e.yaz != yaz;
}
