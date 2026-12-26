import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';
import '../../utils/haptics.dart';
import '../parcalar.dart';
import '../tema.dart';
import 'durus_veri.dart';
import 'fotograf_parca.dart';

/// Yandan fotoğrafın önünden sarkan çekül. Açılışta ağırlık bir kez
/// salınıp durur; parmakla sağa sola alınır.
class CekulluFoto extends StatefulWidget {
  final String yol;

  /// İpin yerini saklayan kayıt; boşsa saklanmaz.
  final String? kayit;
  final double bas;

  /// Ağırlığın durduğu yer, yüksekliğin oranı.
  final double dip;
  final bool oynat;
  final bool perde;
  final VoidCallback? dokun;
  final Alignment hiza;
  const CekulluFoto({
    super.key,
    required this.yol,
    this.kayit,
    this.bas = .5,
    this.dip = .74,
    this.oynat = true,
    this.perde = true,
    this.dokun,
    this.hiza = const Alignment(0, -.2),
  });
  @override
  State<CekulluFoto> createState() => _CekulluFotoState();
}

class _CekulluFotoState extends State<CekulluFoto>
    with SingleTickerProviderStateMixin {
  late final _x = ValueNotifier<double>(widget.bas);
  late final AnimationController _s;
  double _guc = .09;

  @override
  void initState() {
    super.initState();
    Dokular.yukle();
    _s = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
      value: 1,
    );
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && !MediaQuery.disableAnimationsOf(context)) {
        _s.forward(from: 0);
      }
    });
    _oku();
  }

  Future<void> _oku() async {
    final k = widget.kayit;
    if (k == null) return;
    final v = await IpYeri.oku(k);
    if (mounted && v != null) _x.value = v;
  }

  @override
  void dispose() {
    _s.dispose();
    _x.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, k) => GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: widget.dokun,
      onHorizontalDragStart: !widget.oynat ? null : (_) => Haptics.select(),
      onHorizontalDragUpdate: !widget.oynat
          ? null
          : (d) =>
                _x.value = (_x.value + d.delta.dx / k.maxWidth).clamp(.06, .94),
      onHorizontalDragEnd: !widget.oynat
          ? null
          : (d) {
              _guc = (-d.velocity.pixelsPerSecond.dx / 9000).clamp(-.11, .11);
              _s.forward(from: 0);
              if (widget.kayit != null) IpYeri.yaz(widget.kayit!, _x.value);
            },
      child: Stack(
        fit: StackFit.expand,
        children: [
          RepaintBoundary(child: FotoResim(widget.yol, hiza: widget.hiza)),
          if (widget.perde) const FotoPerde(altBas: .52, ust: 0),
          RepaintBoundary(
            child: CustomPaint(
              painter: _CekulBoya(_x, _s, widget.dip, () => _guc),
            ),
          ),
        ],
      ),
    ),
  );
}

class _CekulBoya extends CustomPainter {
  final ValueNotifier<double> x;
  final Animation<double> s;
  final double dip;
  final double Function() guc;
  _CekulBoya(this.x, this.s, this.dip, this.guc)
    : super(repaint: Listenable.merge([x, s]));

  @override
  void paint(Canvas canvas, Size z) {
    final t = s.value;
    // Sönen salınım: bir gidip bir gelir, durur.
    final aci =
        guc() * math.exp(-3.6 * t) * math.cos(t * math.pi * 2.6) * (1 - t);
    cekulCiz(canvas, Offset(z.width * x.value, 0), z.height * dip, aci: aci);
  }

  @override
  bool shouldRepaint(_CekulBoya e) => e.x != x || e.dip != dip;
}

/// İpi [bas]'tan [boy] kadar sarkıtır, ucuna boyalı çelik ağırlığı koyar.
void cekulCiz(
  Canvas canvas,
  Offset bas,
  double boy, {
  double aci = 0,
  double olcek = 1,
}) {
  canvas.save();
  canvas.translate(bas.dx, bas.dy);
  canvas.rotate(aci);
  final u = olcek;
  final ip = boy - 52 * u;
  canvas.drawLine(
    Offset(-2.2 * u, 0),
    Offset(-2.2 * u, ip),
    Paint()
      ..color = const Color(0x66000000)
      ..strokeWidth = 2 * u,
  );
  canvas.drawLine(
    Offset.zero,
    Offset(0, ip),
    Paint()
      ..color = Renk.kemik
      ..strokeWidth = 1.8 * u,
  );
  final g = Path()
    ..moveTo(-3.4 * u, ip)
    ..lineTo(3.4 * u, ip)
    ..lineTo(3.4 * u, ip + 6 * u)
    ..lineTo(10.5 * u, ip + 11 * u)
    ..lineTo(10.5 * u, ip + 25 * u)
    ..lineTo(1.1 * u, ip + 52 * u)
    ..lineTo(-1.1 * u, ip + 52 * u)
    ..lineTo(-10.5 * u, ip + 25 * u)
    ..lineTo(-10.5 * u, ip + 11 * u)
    ..lineTo(-3.4 * u, ip + 6 * u)
    ..close();
  canvas.drawPath(
    g.shift(Offset(-4 * u, 5 * u)),
    Paint()
      ..color = const Color(0x80000000)
      ..maskFilter = MaskFilter.blur(BlurStyle.normal, 4 * u),
  );
  final r = Rect.fromLTRB(-10.5 * u, ip, 10.5 * u, ip + 52 * u);
  canvas.drawPath(
    g,
    Paint()
      ..shader = const LinearGradient(
        colors: [
          Color(0xFF0E2F63),
          Color(0xFF1B55A6),
          Color(0xFF6FA6E8),
          Color(0xFF1F5AAE),
        ],
        stops: [0, .42, .72, 1],
      ).createShader(r),
  );
  // Kemik boya bandı ve çelik uç.
  canvas.save();
  canvas.clipPath(g);
  canvas.drawRect(
    Rect.fromLTRB(-11 * u, ip + 14 * u, 11 * u, ip + 21 * u),
    Paint()
      ..shader = const LinearGradient(
        colors: [
          Color(0xFF8F8878),
          Color(0xFFE6DDCB),
          Color(0xFFFFFBF0),
          Color(0xFFD4CAB6),
        ],
        stops: [0, .42, .72, 1],
      ).createShader(r),
  );
  canvas.drawRect(
    Rect.fromLTRB(-11 * u, ip + 42 * u, 11 * u, ip + 53 * u),
    Paint()..color = const Color(0xFFC9C4BA),
  );
  canvas.restore();
  canvas.restore();
}

/// Üç bölgenin ipe göre yeri: ortadan çekül iner, her bölge kendi cetvelinde
/// durduğu yere işaretlenir. Çentikler testin cevaplarıdır.
class SapmaCizimi extends StatelessWidget {
  final Map<String, dynamic> kayit;
  final double satir;
  const SapmaCizimi(this.kayit, {super.key, this.satir = 84});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    return TweenAnimationBuilder<double>(
      key: ValueKey(kayit['id']),
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 1000),
      curve: Hareket.agir,
      builder: (_, v, _) => CustomPaint(
        size: Size(double.infinity, satir * 3 + 66),
        painter: _SapmaBoya(
          v: v,
          satir: satir,
          sapma: [for (final b in Bolge.values) b.sapma(kayit)],
          adlar: [for (final b in Bolge.values) b.ad(l)],
          durumlar: [for (final b in Bolge.values) b.durum(context, kayit)],
          arka: context.m('arka', 'back'),
          on: context.m('ön', 'front'),
          olcek: MediaQuery.textScalerOf(context).scale(16) / 16,
        ),
      ),
    );
  }
}

class _SapmaBoya extends CustomPainter {
  final double v, satir, olcek;
  final List<double> sapma;
  final List<String> adlar, durumlar;
  final String arka, on;
  const _SapmaBoya({
    required this.v,
    required this.satir,
    required this.sapma,
    required this.adlar,
    required this.durumlar,
    required this.arka,
    required this.on,
    required this.olcek,
  });

  @override
  void paint(Canvas canvas, Size s) {
    TextPainter m(String y, TextStyle st, double en) => TextPainter(
      text: TextSpan(text: y, style: st),
      textDirection: yaziYonu(y),
      textScaler: TextScaler.linear(math.min(olcek, 1.3)),
      maxLines: 1,
      ellipsis: '…',
    )..layout(maxWidth: en);

    // Ad sütunu en uzun ada göre açılır; ölçek en az beşte üçünü tutar.
    final durum = yazi(13.5, k: 540, sat: 1.15);
    var sol = 118.0;
    for (var i = 0; i < 3; i++) {
      sol = math.max(
        sol,
        8 +
            math.max(
              m(adlar[i], baslik(19), double.infinity).width,
              m(durumlar[i], durum, double.infinity).width,
            ),
      );
    }
    sol = math.min(sol, math.max(118.0, s.width * .42));
    TextPainter sigan(String y, TextStyle st) {
      final o = siganOran(
        y,
        st,
        sol - 8,
        satir: 1,
        olcek: TextScaler.linear(math.min(olcek, 1.3)),
      );
      return m(y, st.copyWith(fontSize: st.fontSize! * o), sol - 8);
    }

    final adim = (s.width - sol - 14) / 3;
    final ip = sol + adim;
    double x(double k) => ip + k * adim;
    const ust = 24.0;

    // Yönler, ipin iki yanında.
    final a = m(arka, yazi(13, k: 560, renk: Renk.ikinci), 60);
    a.paint(canvas, Offset(ip - 14 - a.width, 0));
    m(
      on,
      yazi(13, k: 560, renk: Renk.ikinci),
      60,
    ).paint(canvas, Offset(ip + 14, 0));

    final merkez = <Offset>[];
    for (var i = 0; i < 3; i++) {
      final y = ust + satir * (i + .5);
      final kaymis = sapma[i].abs() > .3;
      // Cetvel: yalnız o sorunun verebildiği yerler.
      final (ilk, son) = i == 2 ? (-1, 1) : (0, 2);
      canvas.drawLine(
        Offset(x(ilk.toDouble()), y),
        Offset(x(son.toDouble()), y),
        Paint()
          ..color = Renk.kemik.withValues(alpha: .2)
          ..strokeWidth = 1.5,
      );
      for (var k = ilk; k <= son; k++) {
        canvas.drawRect(
          Rect.fromCenter(
            center: Offset(x(k.toDouble()), y),
            width: 2,
            height: 16,
          ),
          Paint()..color = Renk.kemik.withValues(alpha: .34),
        );
      }
      final c = Offset(x(sapma[i] * v), y);
      merkez.add(c);
      if (kaymis) {
        canvas.drawLine(
          Offset(ip, y),
          c,
          Paint()
            ..color = Renk.toprak
            ..strokeWidth = 4
            ..strokeCap = StrokeCap.round,
        );
      }
      final t = sigan(adlar[i], baslik(19));
      final d = sigan(
        durumlar[i],
        durum.copyWith(color: kaymis ? Renk.toprak : Renk.ikinci),
      );
      final h = t.height + 3 + d.height;
      t.paint(canvas, Offset(0, y - h / 2));
      d.paint(canvas, Offset(0, y - h / 2 + t.height + 3));
    }

    cekulCiz(canvas, Offset(ip, 0), s.height, olcek: .86);

    // Omurga: üç işareti birleştiren çizgi ipten ne kadar kaçtığını gösterir.
    final yol = Path()..moveTo(merkez[0].dx, merkez[0].dy);
    for (var i = 1; i < 3; i++) {
      final p = merkez[i - 1], q = merkez[i];
      yol.cubicTo(p.dx, p.dy + satir * .5, q.dx, q.dy - satir * .5, q.dx, q.dy);
    }
    canvas.drawPath(
      yol,
      Paint()
        ..color = Renk.kemik.withValues(alpha: .5 * v)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.4,
    );
    for (var i = 0; i < 3; i++) {
      final kaymis = sapma[i].abs() > .3;
      canvas.drawCircle(merkez[i], 11, Paint()..color = Renk.zemin);
      canvas.drawCircle(
        merkez[i],
        8,
        Paint()..color = kaymis ? Renk.toprak : Renk.kemik,
      );
    }
  }

  @override
  bool shouldRepaint(_SapmaBoya e) => e.v != v || e.sapma != sapma;
}

/// Puanların çizgisi: 40'tan 100'e gerçek ölçek, tarihe göre aralıklı.
class PuanCizgisi extends StatelessWidget {
  final List<int> puanlar;
  final List<DateTime> gunler;
  final int secili;
  final ValueChanged<int> sec;
  const PuanCizgisi({
    super.key,
    required this.puanlar,
    required this.gunler,
    required this.secili,
    required this.sec,
  });

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, k) => GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapUp: (d) {
        final x = _PuanBoya.yerler(gunler, k.maxWidth);
        var en = 0;
        for (var i = 1; i < x.length; i++) {
          if ((x[i] - d.localPosition.dx).abs() <
              (x[en] - d.localPosition.dx).abs()) {
            en = i;
          }
        }
        if (en != secili) {
          Haptics.select();
          sec(en);
        }
      },
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: 1),
        duration: const Duration(milliseconds: 900),
        curve: Hareket.agir,
        builder: (_, v, _) => CustomPaint(
          size: const Size(double.infinity, 158),
          painter: _PuanBoya(puanlar, gunler, secili, v),
        ),
      ),
    ),
  );
}

class _PuanBoya extends CustomPainter {
  final List<int> p;
  final List<DateTime> g;
  final int secili;
  final double v;
  const _PuanBoya(this.p, this.g, this.secili, this.v);

  static const _sol = 34.0;

  static List<double> yerler(List<DateTime> g, double w) {
    final bas = _sol + 14, son = w - 16;
    final tum = g.last.difference(g.first).inHours;
    if (tum <= 0) {
      return [
        for (var i = 0; i < g.length; i++)
          g.length == 1 ? son : bas + (son - bas) * i / (g.length - 1),
      ];
    }
    return [
      for (final t in g)
        bas + (son - bas) * t.difference(g.first).inHours / tum,
    ];
  }

  @override
  void paint(Canvas canvas, Size s) {
    final enAz = p.reduce(math.min) < 40 ? 0 : 40;
    const ust = 26.0;
    final alt = s.height - 8;
    double y(num a) => alt - (alt - ust) * (a - enAz) / (100 - enAz);
    for (var a = enAz; a <= 100; a += 20) {
      canvas.drawLine(
        Offset(_sol, y(a)),
        Offset(s.width, y(a)),
        Paint()
          ..color = Renk.kemik.withValues(alpha: a == 100 ? .22 : .1)
          ..strokeWidth = 1,
      );
      final t = TextPainter(
        text: TextSpan(
          text: '$a',
          style: yazi(12.5, k: 560, renk: Renk.sonuk, sat: 1),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      t.paint(canvas, Offset(_sol - 9 - t.width, y(a) - t.height / 2));
    }
    final x = yerler(g, s.width);
    final n = [for (var i = 0; i < p.length; i++) Offset(x[i], y(p[i]))];
    if (n.length > 1) {
      final yol = Path()..moveTo(n[0].dx, n[0].dy);
      for (final o in n.skip(1)) {
        yol.lineTo(o.dx, o.dy);
      }
      for (final m in yol.computeMetrics()) {
        canvas.drawPath(
          m.extractPath(0, m.length * v),
          Paint()
            ..color = Renk.kemik
            ..style = PaintingStyle.stroke
            ..strokeWidth = 3
            ..strokeJoin = StrokeJoin.round
            ..strokeCap = StrokeCap.round,
        );
      }
    }
    for (var i = 0; i < n.length; i++) {
      final se = i == secili;
      if (x[i] > _sol + (s.width - _sol) * v + 1) continue;
      canvas.drawCircle(n[i], se ? 10 : 7, Paint()..color = Renk.zemin);
      canvas.drawCircle(
        n[i],
        se ? 7 : 4.5,
        Paint()..color = se ? Renk.mor2 : Renk.kemik,
      );
      if (se) {
        final t = TextPainter(
          text: TextSpan(text: '${p[i]}', style: dar(20)),
          textDirection: TextDirection.ltr,
        )..layout();
        t.paint(
          canvas,
          Offset(
            (n[i].dx - t.width / 2).clamp(_sol, s.width - t.width),
            math.max(0, n[i].dy - 14 - t.height),
          ),
        );
      }
    }
  }

  @override
  bool shouldRepaint(_PuanBoya e) =>
      e.v != v || e.secili != secili || e.p.length != p.length;
}

/// Hareketin kapağı ve adı; büyük kare.
class HareketKaresi extends StatelessWidget {
  final String id, ad;
  final String? alt;
  final double yuk;
  final VoidCallback dokun;
  const HareketKaresi({
    super.key,
    required this.id,
    required this.ad,
    required this.dokun,
    this.alt,
    this.yuk = 224,
  });

  @override
  Widget build(BuildContext context) => Basilir(
    dokun: dokun,
    etiket: ad,
    child: ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: SizedBox(
        height: yuk,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              hareketKapagi(id),
              fit: BoxFit.cover,
              alignment: const Alignment(0, .1),
              cacheWidth: 480,
              excludeFromSemantics: true,
            ),
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0x000F131A),
                    Color(0x000F131A),
                    Color(0xE60F131A),
                  ],
                  stops: [0, .42, 1],
                ),
              ),
            ),
            Positioned(
              left: 14,
              right: 12,
              bottom: 13,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SiganYazi(ad, baslik(18)),
                  if (alt != null) ...[
                    const SizedBox(height: 3),
                    SiganYazi(
                      alt!,
                      yazi(13.5, k: 540, renk: const Color(0xFFD2CDC4)),
                      satir: 1,
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
