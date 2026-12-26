import 'package:flutter/widgets.dart';

import '../parcalar.dart' show Ayna, aynadaYaz;
import '../tema.dart';
import 'antrenman_motor.dart';

/// Sağ kenardaki dikey cetvel. Süreli işte saniyeler, tekrarlı işte
/// tekrarlar; mor işaret kalanı (tekrarda yapılanı) gösterir.
class AntrenmanCetveli extends StatelessWidget {
  final AntrenmanMotoru motor;
  const AntrenmanCetveli(this.motor, {super.key});

  @override
  Widget build(BuildContext context) => IgnorePointer(
    child: RepaintBoundary(
      child: Ayna(
        child: CustomPaint(
          size: Size.infinite,
          painter: _CetvelBoya(motor, Ayna.ters(context)),
        ),
      ),
    ),
  );
}

class _CetvelBoya extends CustomPainter {
  final AntrenmanMotoru m;
  final bool ters;
  _CetvelBoya(this.m, this.ters)
    : super(repaint: Listenable.merge([m, m.kalan]));

  static final _p = Paint();
  static final _yazi = <String, TextPainter>{};
  static TextPainter _tp(String s, bool soluk) => _yazi.putIfAbsent(
    '$s$soluk',
    () => TextPainter(
      text: TextSpan(
        text: s,
        style: yazi(
          14,
          k: 650,
          renk: Renk.kemik.withValues(alpha: soluk ? .55 : 1),
        ),
      ),
      textDirection: yaziYonu(s),
    )..layout(),
  );

  /// Listeden, çentik arası en az [en] piksel olan ilk adım.
  static double _adim(double px, double en, List<double> l) =>
      l.firstWhere((a) => a * px >= en, orElse: () => l.last);

  @override
  void paint(Canvas canvas, Size s) {
    const ic = 12.0;
    final boy = s.height - 2 * ic;
    // Hazırlık ve taraf arasında cetvel sıradaki işi bekler.
    final bekler = m.evre == Evre.hazir || m.evre == Evre.taraf;
    final tekrar = m.evre == Evre.tekrar || (bekler && _tekrarli);
    final t = tekrar
        ? m.hareket.amount.toDouble()
        : bekler
        ? m.isSuresi
        : m.toplam;
    if (t <= 0) return;
    final v = tekrar
        ? m.ritim
        : bekler
        ? t
        : m.kalan.value;
    final px = boy / t;
    final kucuk = tekrar
        ? 1.0
        : _adim(px, 3.6, const [.2, .5, 1, 2, 5, 10, 30, 60]);
    final buyuk = tekrar
        ? _adim(px, 40, const [1, 2, 5, 10])
        : _adim(px, 60, const [1, 2, 5, 10, 15, 30, 60, 120, 300]);
    double y(double x) => ic + (t - x) * px;

    final n = (t / kucuk).round();
    for (var i = 0; i <= n; i++) {
      final x = i * kucuk;
      final b = (x / buyuk - (x / buyuk).round()).abs() < 1e-6;
      final saniye = (x - x.roundToDouble()).abs() < 1e-6;
      final dolu = x <= v + .001;
      _p.color = Renk.kemik.withValues(alpha: dolu ? 1 : .32);
      final l = b
          ? 34.0
          : (tekrar || saniye)
          ? 20.0
          : 10.0;
      canvas.drawRect(Rect.fromLTWH(s.width - l, y(x) - .8, l, 1.6), _p);
      if (b) {
        final tp = _tp(_etiket(x, tekrar || t < 120), !dolu);
        aynadaYaz(
          canvas,
          tp,
          Offset(s.width - 42 - tp.width, y(x) - tp.height / 2),
          ters,
        );
      }
    }
    // Üst uç tam bölünmüyorsa da yazılır.
    final kalanUst = t / buyuk - (t / buyuk).floorToDouble();
    if (kalanUst > 1e-6 && kalanUst * buyuk * px > 18) {
      final tp = _tp(_etiket(t, tekrar || t < 120), v < t - .001);
      aynadaYaz(
        canvas,
        tp,
        Offset(s.width - 42 - tp.width, ic - tp.height / 2),
        ters,
      );
    }
    _p.color = Renk.mor2;
    canvas.drawRRect(
      RRect.fromRectAndCorners(
        Rect.fromLTWH(s.width - 38, y(v) - 2, 38, 4),
        topLeft: const Radius.circular(2),
        bottomLeft: const Radius.circular(2),
      ),
      _p,
    );
  }

  bool get _tekrarli => m.hareketTekrarli;

  String _etiket(double x, bool duz) {
    final n = x.round();
    if (duz) return '$n';
    return '${n ~/ 60}:${(n % 60).toString().padLeft(2, '0')}';
  }

  @override
  bool shouldRepaint(_CetvelBoya e) => e.m != m || e.ters != ters;
}
