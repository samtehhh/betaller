import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/app_provider.dart';
import '../../utils/constants.dart' show achievementDefinitions;
import '../../utils/haptics.dart';
import '../../utils/num_format.dart';
import '../../utils/units.dart';
import '../parcalar.dart';
import '../tema.dart';
import '../yollar.dart';
import 'bugun_alt_cizim.dart';

/// Rozet kazanılınca açılan sahne: boyalı sac levha askısından ağırca iner.
Future<void> rozetKutla(
  BuildContext context, {
  required String id,
  required String ad,
  required String aciklama,
}) async {
  final rozetlere = await sahneAc<bool>(
    context,
    _Kutlama(id: id, ad: ad, aciklama: aciklama),
  );
  if (rozetlere == true && context.mounted) await basarimAc(context);
}

class _Kutlama extends StatefulWidget {
  final String id, ad, aciklama;
  const _Kutlama({required this.id, required this.ad, required this.aciklama});
  @override
  State<_Kutlama> createState() => _KutlamaState();
}

class _KutlamaState extends State<_Kutlama> with TickerProviderStateMixin {
  late final _in = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1050),
  );
  late final _gel = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 520),
  );
  late final _yavas = CurvedAnimation(parent: _in, curve: Hareket.agir);
  late final _belir = CurvedAnimation(parent: _gel, curve: Curves.easeOut);
  bool _vurdu = false;

  @override
  void initState() {
    super.initState();
    BoyaResim.yukle();
    _in.addListener(() {
      if (!_vurdu && _in.value > .5) {
        _vurdu = true;
        Haptics.impact();
        unawaited(_gel.forward());
      }
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_in.value > 0 || _in.isAnimating) return;
    if (MediaQuery.disableAnimationsOf(context)) {
      _vurdu = true;
      _in.value = 1;
      _gel.value = 1;
    } else {
      Future<void>.delayed(const Duration(milliseconds: 240), () {
        if (mounted) unawaited(_in.forward());
      });
    }
  }

  @override
  void dispose() {
    _yavas.dispose();
    _belir.dispose();
    _in.dispose();
    _gel.dispose();
    super.dispose();
  }

  UnitPrefs get _birim => context.read<AppProvider>().units;
  bool get _inc => _birim.imperialHeight;
  String _incYaz(int cm) => _birim.heightNumber(cm.toDouble()).fixedL(1);

  /// Levhanın üstüne ne kazınacak: büyük değer ve altındaki söz.
  (String, String) _deger(BuildContext context) {
    final t = achievementDefinitions.where((a) => a['id'] == widget.id);
    if (t.isEmpty) return ('', '');
    final n = (t.first['value'] as num).toInt();
    switch (t.first['type']) {
      case 'streak':
        return (
          '$n',
          context.m('gün üst üste', n == 1 ? 'day' : 'days in a row'),
        );
      case 'measures':
        return ('$n', context.m('ölçüm', n == 1 ? 'reading' : 'readings'));
      case 'growth':
        return _inc
            ? (_incYaz(n), context.m('inç uzadın', 'in taller'))
            : ('$n', context.m('cm uzadın', 'cm taller'));
    }
    return ('', '');
  }

  /// Rozetin nasıl kazanıldığı, olmuş bir iş olarak.
  String _nasil(BuildContext context) {
    final t = achievementDefinitions.where((a) => a['id'] == widget.id);
    if (t.isEmpty) return widget.aciklama;
    final n = (t.first['value'] as num).toInt();
    return switch (t.first['type']) {
      'streak' when n == 1 => context.m(
        'Bir günün bütün işlerini bitirdin.',
        'You finished everything on your list for a day.',
      ),
      'streak' => context.m(
        '$n gün üst üste bütün işlerini bitirdin.',
        'You finished everything on your list {0} days in a row.',
        [n],
      ),
      'measures' when n == 1 => context.m(
        'Boyunu ölçüp yazdın.',
        'You logged your height.',
      ),
      'measures' => context.m(
        'Boyunu $n kez ölçüp yazdın.',
        'You logged your height {0} times.',
        [n],
      ),
      'growth' when _inc => context.m(
        'İlk ölçümünden beri ${_incYaz(n)} inç uzadın.',
        'You grew {0} in since your first reading.',
        [_incYaz(n)],
      ),
      'growth' => context.m(
        'İlk ölçümünden beri $n cm uzadın.',
        'You grew {0} cm since your first reading.',
        [n],
      ),
      'tour' => context.m(
        'Bilgilerini girdin ve uygulamayı gezdin.',
        'You filled in your details and took the tour.',
      ),
      _ => widget.aciklama,
    };
  }

  @override
  Widget build(BuildContext context) {
    final (buyuk, kucuk) = _deger(context);
    final pay = MediaQuery.viewPaddingOf(context);
    return Scaffold(
      backgroundColor: Renk.zemin,
      body: Stack(
        fit: StackFit.expand,
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Image.asset(
              'assets/gokyuzu/levha-ikindi.webp',
              fit: BoxFit.fitWidth,
              alignment: Alignment.topCenter,
              cacheWidth: 1179,
              excludeFromSemantics: true,
            ),
          ),
          // Gök, sayfanın zeminine ufukta karışır.
          Positioned(
            left: 0,
            right: 0,
            top: MediaQuery.sizeOf(context).width * 1560 / 1179 - 190,
            height: 192,
            child: const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0x000F131A), Color(0xB80F131A), Renk.zemin],
                  stops: [0, .62, 1],
                ),
              ),
            ),
          ),
          Column(
            children: [
              Expanded(
                child: ExcludeSemantics(
                  child: RepaintBoundary(
                    child: CustomPaint(
                      size: Size.infinite,
                      painter: _Levha(
                        a: _yavas,
                        ust: pay.top,
                        buyuk: buyuk,
                        kucuk: kucuk,
                        mavi:
                            widget.id.contains('measure') ||
                            widget.id == 'commitment',
                      ),
                    ),
                  ),
                ),
              ),
              FadeTransition(
                opacity: _belir,
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: Olcu.enGenis),
                    child: Padding(
                      padding: EdgeInsets.fromLTRB(
                        Olcu.kenar + 4,
                        8,
                        Olcu.kenar + 4,
                        pay.bottom + 16,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            context.sayi(widget.ad),
                            style: dar(44, k: 820, g: 74),
                          ),
                          const SizedBox(height: 8),
                          Text(context.sayi(_nasil(context)), style: ince(17)),
                          const SizedBox(height: 26),
                          AnaDugme(
                            context.m('Devam et', 'Continue'),
                            dokun: () => Navigator.of(context).pop(false),
                          ),
                          const SizedBox(height: 10),
                          IkinciDugme(
                            context.m('Rozetlerin', 'Your badges'),
                            genis: true,
                            yuk: 52,
                            punto: 16.5,
                            dokun: () => Navigator.of(context).pop(true),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// İki çelik telle asılı, boyası direkten alınan sac levha.
class _Levha extends CustomPainter {
  final Animation<double> a;
  final double ust;
  final String buyuk, kucuk;
  final bool mavi;
  _Levha({
    required this.a,
    required this.ust,
    required this.buyuk,
    required this.kucuk,
    required this.mavi,
  }) : super(repaint: Listenable.merge([a, BoyaResim.degisti]));

  @override
  void paint(Canvas c, Size s) {
    final en = math.min(s.width * .7, 300.0);
    final boy = math.min(en * 1.12, s.height - ust - 70);
    final son = ust + 40 + (s.height - ust - 40 - boy) * .52;
    final t = a.value;
    final y = -boy - 40 + (son + boy + 40) * t;
    final r = Rect.fromLTWH((s.width - en) / 2, y, en, boy);
    final rr = RRect.fromRectAndRadius(r, const Radius.circular(20));

    // Duvara düşen gölge; levha inerken uzaktan gelir.
    c.drawRRect(
      rr.shift(Offset(-16 - 20 * (1 - t), 26 + 24 * (1 - t))).deflate(4),
      Paint()
        ..color = const Color(0x8C000000)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 20),
    );
    // Teller.
    for (final x in [r.left + 34, r.right - 34]) {
      c.drawLine(
        Offset(x, 0),
        Offset(x, y + 24),
        Paint()
          ..strokeWidth = 2.4
          ..color = const Color(0xFF10141B),
      );
      c.drawLine(
        Offset(x + .8, 0),
        Offset(x + .8, y + 24),
        Paint()
          ..strokeWidth = .9
          ..color = const Color(0xFFC9C2B4),
      );
    }

    c.save();
    c.clipRRect(rr);
    final im = BoyaResim.boya;
    final serit = r.top + r.height * .74;
    void boya(Rect d, bool m) {
      if (im == null) {
        c.drawRect(
          d,
          Paint()..color = m ? const Color(0xFF1E57B0) : Renk.kemik,
        );
        return;
      }
      final h = 372 * d.height / d.width;
      final kes = math.min(h, 336.0);
      c.drawImageRect(
        im,
        Rect.fromLTWH(8, (m ? 720.0 : 1080.0) + 12, 356, kes),
        d,
        Paint()..filterQuality = FilterQuality.medium,
      );
    }

    boya(Rect.fromLTRB(r.left, r.top, r.right, serit), mavi);
    boya(Rect.fromLTRB(r.left, serit, r.right, r.bottom), !mavi);
    c.drawRect(
      Rect.fromLTRB(r.left, serit - 1, r.right, serit + 1),
      Paint()..color = const Color(0x40000000),
    );
    // Sacın üstünden kayan ışık.
    c.drawRect(
      r,
      Paint()
        ..shader = LinearGradient(
          begin: const Alignment(1, -1),
          end: const Alignment(-1, 1),
          colors: const [
            Color(0x66FFF0D8),
            Color(0x00FFF0D8),
            Color(0x00000000),
            Color(0x59000000),
          ],
          stops: [0, .2 + .22 * t, .6, 1],
        ).createShader(r),
    );
    c.restore();
    // Kalınlık: sağ üstte ışık, sol altta koyu kenar.
    c.drawRRect(
      rr.deflate(1.2),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.4
        ..shader = const LinearGradient(
          begin: Alignment(1, -1),
          end: Alignment(-1, 1),
          colors: [Color(0xE6FFFFFF), Color(0x33FFFFFF), Color(0x80000000)],
          stops: [0, .45, 1],
        ).createShader(r),
    );
    // Vidalar.
    for (final o in [
      Offset(r.left + 34, r.top + 26),
      Offset(r.right - 34, r.top + 26),
    ]) {
      c.drawCircle(
        o + const Offset(-1.5, 2.5),
        10,
        Paint()..color = const Color(0x59000000),
      );
      c.drawCircle(
        o,
        9,
        Paint()
          ..shader = const RadialGradient(
            center: Alignment(.4, -.5),
            colors: [Color(0xFFF3EEE3), Color(0xFF8C8A86), Color(0xFF4B4D52)],
            stops: [0, .6, 1],
          ).createShader(Rect.fromCircle(center: o, radius: 9)),
      );
      c.save();
      c.translate(o.dx, o.dy);
      c.rotate(o.dx < s.width / 2 ? .7 : -.35);
      c.drawRect(
        const Rect.fromLTWH(-6, -1.1, 12, 2.2),
        Paint()..color = const Color(0xCC1A1D22),
      );
      c.restore();
    }

    final ust_ = mavi ? Renk.kemik : const Color(0xFF17408A);
    final alt_ = mavi ? const Color(0xFF17408A) : Renk.kemik;
    if (buyuk.isEmpty) {
      // Turu bitirene verilen levha: ölçü çizgisi ve üstünde tik.
      final m = Offset(r.center.dx, r.top + r.height * .43);
      final u = r.width * .2;
      c.drawPath(
        Path()
          ..moveTo(m.dx - u, m.dy + u * .05)
          ..lineTo(m.dx - u * .25, m.dy + u * .75)
          ..lineTo(m.dx + u * 1.05, m.dy - u * .75),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = u * .34
          ..strokeCap = StrokeCap.butt
          ..strokeJoin = StrokeJoin.miter
          ..color = ust_,
      );
    } else {
      var p = r.height * .62;
      final st = dar(p, k: 880, g: 62, renk: ust_);
      final tp = TextPainter(
        text: TextSpan(text: buyuk, style: st),
        textDirection: yaziYonu(buyuk),
      )..layout();
      if (tp.width > r.width - 56) p *= (r.width - 56) / tp.width;
      tp.dispose();
      final orta = r.top + r.height * .43;
      tuvalYaz(
        c,
        buyuk,
        r.center.dx,
        orta + p * .35,
        dar(p, k: 880, g: 62, renk: ust_),
        hiza: 1,
      );
    }
    final sy = serit + (r.bottom - serit) / 2;
    if (kucuk.isEmpty) {
      // Alt şeritte gerçek aralıklı cetvel çizgileri.
      for (var i = 0; i <= 20; i++) {
        final x = r.left + 30 + (r.width - 60) * i / 20;
        final h = i % 10 == 0 ? 30.0 : (i % 5 == 0 ? 22.0 : 13.0);
        c.drawRect(
          Rect.fromLTWH(x - .9, serit + 12, 1.8, h),
          Paint()..color = alt_,
        );
      }
    } else {
      tuvalYaz(
        c,
        kucuk,
        r.center.dx,
        sy + 9,
        dar(28, k: 800, g: 78, renk: alt_),
        hiza: 1,
      );
    }
  }

  @override
  bool shouldRepaint(_Levha e) => e.a != a || e.buyuk != buyuk;
}
