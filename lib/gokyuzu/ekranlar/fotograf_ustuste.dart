import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/app_provider.dart';
import '../../utils/haptics.dart';
import '../gun.dart';
import '../tema.dart';
import 'fotograf_parca.dart';

/// İki yanın rengi direğin boyasından gelir: eski kemik, yeni mavi.
const yanRenk = [Renk.kemik, Renk.mavi];

/// Fotoğrafın altındaki etiket: tarih ve o günkü boy.
class YanYazi extends StatelessWidget {
  final Map<String, dynamic> foto;
  final int yan;
  final double boy;
  const YanYazi(this.foto, this.yan, {super.key, this.boy = 46});

  @override
  Widget build(BuildContext context) {
    final u = context.watch<AppProvider>().units;
    final t = kayitGun(foto);
    final isaret = Container(
      width: 11,
      height: 11,
      decoration: BoxDecoration(
        color: yanRenk[yan],
        borderRadius: BorderRadius.circular(3),
      ),
    );
    return Column(
      textDirection: TextDirection.ltr,
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: yan == 0
          ? CrossAxisAlignment.start
          : CrossAxisAlignment.end,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            isaret,
            const SizedBox(width: 7),
            Flexible(
              child: Text(
                context.sayi(t == null ? '' : gunAy(context, t)),
                textDirection: context.yon,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: yazi(16, k: 620, sat: 1.1),
              ),
            ),
          ],
        ),
        const SizedBox(height: 5),
        FittedBox(
          fit: BoxFit.scaleDown,
          child: BoyYazi(u, kayitBoy(foto), boy: boy),
        ),
      ],
    );
  }
}

/// İki fotoğraf üst üste; ortadaki boyalı direk sürüklenince sağdaki
/// soldakinin üstüne açılır.
class UstUste extends StatefulWidget {
  final Map<String, dynamic> sol, sag;

  /// Verilirse direk kenarda durur ve sürüklemek yerine bu çağrılır.
  final VoidCallback? kilitli;
  const UstUste({
    super.key,
    required this.sol,
    required this.sag,
    this.kilitli,
  });
  @override
  State<UstUste> createState() => _UstUsteState();
}

class _UstUsteState extends State<UstUste> with SingleTickerProviderStateMixin {
  late final double _yer = widget.kilitli == null ? .5 : .8;
  late final _x = ValueNotifier<double>(_yer);
  late final AnimationController _c;
  Animation<double>? _a;
  int _dilim = 2;

  @override
  void initState() {
    super.initState();
    Dokular.yukle();
    _c = AnimationController(vsync: this)
      ..addListener(() => _x.value = _a!.value);
    // Açılışta direk sağdan gelip yerine oturur: ne işe yaradığı görünür.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || MediaQuery.disableAnimationsOf(context)) return;
      _x.value = 1;
      _git(_yer, const Duration(milliseconds: 1050));
    });
  }

  @override
  void didUpdateWidget(UstUste e) {
    super.didUpdateWidget(e);
    if (e.sol['id'] != widget.sol['id'] || e.sag['id'] != widget.sag['id']) {
      _git(_yer, Hareket.uzun);
    }
  }

  @override
  void dispose() {
    _c.dispose();
    _x.dispose();
    super.dispose();
  }

  void _git(double h, Duration sure) {
    _a = Tween(
      begin: _x.value,
      end: h,
    ).animate(CurvedAnimation(parent: _c, curve: Hareket.agir));
    _c
      ..duration = sure
      ..forward(from: 0);
  }

  void _surukle(double v) {
    _c.stop();
    _x.value = v.clamp(0.0, 1.0);
    final d = (_x.value * 4).floor();
    if (d != _dilim) {
      _dilim = d;
      Haptics.select();
    }
  }

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, k) {
      final w = k.maxWidth;
      final kilit = widget.kilitli;
      return Semantics(
        slider: kilit == null,
        label: context.m(
          'İki fotoğraf arasında kaydır',
          'Slide between the two photos',
        ),
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTapUp: (d) => kilit != null
              ? kilit()
              : _git(d.localPosition.dx / w, Hareket.uzun),
          onHorizontalDragStart: kilit != null ? (_) => kilit() : null,
          onHorizontalDragUpdate: kilit != null
              ? null
              : (d) => _surukle(_x.value + d.delta.dx / w),
          child: Stack(
            fit: StackFit.expand,
            children: [
              RepaintBoundary(
                child: FotoResim(
                  kayitYol(widget.sag),
                  yokHiza: const Alignment(.82, -.1),
                ),
              ),
              ClipRect(
                clipper: _SolKirp(_x),
                child: RepaintBoundary(
                  child: FotoResim(
                    kayitYol(widget.sol),
                    yokHiza: const Alignment(-.82, -.1),
                  ),
                ),
              ),
              const FotoPerde(altBas: .56, ust: 0),
              CustomPaint(
                painter: _DirekBoya(
                  Listenable.merge([_x, Dokular.degisti]),
                  _x,
                  tutamak: kilit == null,
                ),
              ),
              Positioned(
                left: 20,
                right: 20,
                bottom: 18,
                child: Row(
                  textDirection: TextDirection.ltr,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    for (var y = 0; y < 2; y++)
                      Expanded(
                        child: ValueListenableBuilder<double>(
                          valueListenable: _x,
                          builder: (_, v, c) => Opacity(
                            // Direk etiketin üstüne gelince etiket söner.
                            opacity: kilit != null
                                ? (y == 0 ? 1 : 0)
                                : y == 0
                                ? yumusak(v, .2, .42)
                                : 1 - yumusak(v, .58, .8),
                            child: c,
                          ),
                          child: Align(
                            alignment: y == 0
                                ? Alignment.bottomLeft
                                : Alignment.bottomRight,
                            child: Padding(
                              padding: EdgeInsets.only(
                                left: y == 1 ? 24 : 0,
                                right: y == 0 ? 24 : 0,
                              ),
                              child: YanYazi(
                                y == 0 ? widget.sol : widget.sag,
                                y,
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}

class _SolKirp extends CustomClipper<Rect> {
  final ValueNotifier<double> x;
  _SolKirp(this.x) : super(reclip: x);
  @override
  Rect getClip(Size s) => Rect.fromLTWH(0, 0, s.width * x.value, s.height);
  @override
  bool shouldReclip(_SolKirp e) => e.x != x;
}

class _DirekBoya extends CustomPainter {
  final ValueNotifier<double> x;
  final bool tutamak;
  _DirekBoya(Listenable r, this.x, {this.tutamak = true}) : super(repaint: r);

  @override
  void paint(Canvas canvas, Size s) {
    final cx = s.width * x.value;
    direkCiz(canvas, cx, 0, s.height, en: 20);
    // Direk sayfaya karışarak biter.
    final r = Rect.fromLTRB(cx - 30, s.height - 130, cx + 12, s.height);
    canvas.drawRect(
      r,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0x000F131A), Renk.zemin],
          stops: [0, .92],
        ).createShader(r),
    );
    if (!tutamak) return;
    final m = Offset(cx, s.height * .47);
    final rr = RRect.fromRectAndRadius(
      Rect.fromCenter(center: m, width: 50, height: 46),
      const Radius.circular(14),
    );
    canvas.drawRRect(
      rr.shift(const Offset(-3, 7)),
      Paint()
        ..color = const Color(0x8C000000)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 7),
    );
    canvas.drawRRect(
      rr,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment(.7, -1),
          end: Alignment(-.5, 1),
          colors: [Color(0xFFFFFBF2), Color(0xFFDDD3C0)],
        ).createShader(rr.outerRect),
    );
    final p = Paint()
      ..color = Renk.murekkep
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.6
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    for (final y in const [-1.0, 1.0]) {
      canvas.drawPath(
        Path()
          ..moveTo(m.dx + y * 7, m.dy - 6.5)
          ..lineTo(m.dx + y * 13.5, m.dy)
          ..lineTo(m.dx + y * 7, m.dy + 6.5),
        p,
      );
    }
  }

  @override
  bool shouldRepaint(_DirekBoya e) => e.x != x || e.tutamak != tutamak;
}

/// İki fotoğraf yan yana, direk aralarında sabit.
class YanYana extends StatelessWidget {
  final Map<String, dynamic> sol, sag;
  final ValueChanged<int> bak;
  const YanYana({
    super.key,
    required this.sol,
    required this.sag,
    required this.bak,
  });

  @override
  Widget build(BuildContext context) => Stack(
    fit: StackFit.expand,
    children: [
      Row(
        textDirection: TextDirection.ltr,
        children: [
          for (final (i, f) in [sol, sag].indexed)
            Expanded(
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => bak(i),
                child: SizedBox.expand(
                  child: ClipRect(child: FotoResim(kayitYol(f), en: 420)),
                ),
              ),
            ),
        ],
      ),
      const FotoPerde(altBas: .56, ust: 0),
      IgnorePointer(
        child: CustomPaint(
          painter: _DirekBoya(
            Dokular.degisti,
            ValueNotifier(.5),
            tutamak: false,
          ),
        ),
      ),
      Positioned(
        left: 20,
        right: 20,
        bottom: 18,
        child: IgnorePointer(
          child: Row(
            textDirection: TextDirection.ltr,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Align(
                  alignment: Alignment.bottomLeft,
                  child: YanYazi(sol, 0),
                ),
              ),
              const SizedBox(width: 48),
              Expanded(
                child: Align(
                  alignment: Alignment.bottomRight,
                  child: YanYazi(sag, 1),
                ),
              ),
            ],
          ),
        ),
      ),
    ],
  );
}

/// Tek fotoğraf: sol yanı o, sağ yanı ikincinin geleceği boş gök.
class TekFoto extends StatelessWidget {
  final Map<String, dynamic> foto;
  final DateTime sonraki;
  final VoidCallback bak;
  final VoidCallback ekle;
  const TekFoto({
    super.key,
    required this.foto,
    required this.sonraki,
    required this.bak,
    required this.ekle,
  });

  @override
  Widget build(BuildContext context) => Stack(
    fit: StackFit.expand,
    children: [
      Image.asset(
        'assets/gokyuzu/levha-ikindi.webp',
        fit: BoxFit.cover,
        excludeFromSemantics: true,
      ),
      Row(
        textDirection: TextDirection.ltr,
        children: [
          Expanded(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: bak,
              child: SizedBox.expand(
                child: ClipRect(child: FotoResim(kayitYol(foto))),
              ),
            ),
          ),
          Expanded(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: ekle,
              child: const SizedBox.expand(),
            ),
          ),
        ],
      ),
      const FotoPerde(altBas: .56, ust: 0),
      IgnorePointer(
        child: CustomPaint(
          painter: _DirekBoya(
            Dokular.degisti,
            ValueNotifier(.5),
            tutamak: false,
          ),
        ),
      ),
      Positioned(
        left: 20,
        right: 20,
        bottom: 18,
        child: IgnorePointer(
          child: Row(
            textDirection: TextDirection.ltr,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Align(
                  alignment: Alignment.bottomLeft,
                  child: YanYazi(foto, 0),
                ),
              ),
              const SizedBox(width: 48),
              Expanded(
                child: Column(
                  textDirection: TextDirection.ltr,
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      context.m('İkincisinin yeri', 'Your next one'),
                      textAlign: TextAlign.right,
                      style: yazi(16, k: 620, sat: 1.1),
                    ),
                    const SizedBox(height: 5),
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        sonraki.isAfter(DateTime.now())
                            ? gunAy(context, sonraki)
                            : context.m('Bugün', 'Today'),
                        style: dar(46),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    ],
  );
}
