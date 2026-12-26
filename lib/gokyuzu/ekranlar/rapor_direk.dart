import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../utils/haptics.dart';
import '../../utils/num_format.dart';
import '../gun.dart';
import '../parcalar.dart';
import '../tema.dart';
import 'fotograf_parca.dart';
import 'rapor_veri.dart';

String gunHarf(BuildContext c, DateTime t) => haftaGunuKisa(c, t.weekday);

/// Haftanın direği: ekranı boydan boya geçen çelik boru, yedi bant. Her
/// günün boyası, o gün planın ne kadarı bittiyse o kadar yükselir.
class HaftaDiregi extends StatelessWidget {
  final Hafta hafta;
  final int? secili;
  final ValueChanged<int>? sec;
  final double yuk;
  final bool canli;
  const HaftaDiregi({
    super.key,
    required this.hafta,
    this.secili,
    this.sec,
    this.yuk = 142,
    this.canli = true,
  });

  @override
  Widget build(BuildContext context) {
    Dokular.yukle();
    final o = MediaQuery.textScalerOf(context).scale(14) / 14;
    final etiket = yuk * .36 * math.min(o, 1.3);
    final ters = Ayna.ters(context);
    return LayoutBuilder(
      builder: (context, k) => Semantics(
        label: [
          for (final g in hafta.gunler)
            if (g.oran != null)
              '${haftaGunu(context, g.gun.weekday)} ${(g.oran! * 100).round().pctL()}',
        ].join(virgul(context)),
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTapUp: sec == null
              ? null
              : (d) {
                  final y = (d.localPosition.dx / k.maxWidth * 7).floor().clamp(
                    0,
                    6,
                  );
                  final i = ters ? 6 - y : y;
                  if (hafta.gunler[i].oran == null || i == secili) return;
                  Haptics.select();
                  sec!(i);
                },
          child: TweenAnimationBuilder<double>(
            key: ValueKey(hafta.geri),
            tween: Tween(begin: canli ? 0 : 1, end: 1),
            duration: const Duration(milliseconds: 1100),
            builder: (_, v, _) => CustomPaint(
              size: Size(double.infinity, yuk + etiket),
              painter: _HaftaBoya(
                v: v,
                boru: yuk,
                hafta: hafta,
                secili: secili,
                adlar: [for (final g in hafta.gunler) gunHarf(context, g.gun)],
                yuzde: [
                  for (final g in hafta.gunler)
                    g.oran == null ? '' : (g.oran! * 100).round().pctL(),
                ],
                olcek: math.min(o, 1.3) * yuk / 142,
                ters: ters,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _HaftaBoya extends CustomPainter {
  final double v, boru, olcek;
  final Hafta hafta;
  final int? secili;
  final List<String> adlar, yuzde;

  /// Sağdan sola dilde hafta sağdan başlar.
  final bool ters;
  _HaftaBoya({
    required this.v,
    required this.boru,
    required this.hafta,
    required this.secili,
    required this.adlar,
    required this.yuzde,
    required this.olcek,
    required this.ters,
  }) : super(repaint: Dokular.degisti);

  /// Dokudaki bantlar: mavi 0, 2, 4; kemik 1, 3, 5.
  static const _bant = [0, 1, 2, 3, 4, 5, 0];

  @override
  void paint(Canvas canvas, Size s) {
    final w = s.width / 7;
    final r = Rect.fromLTWH(0, 0, s.width, boru);
    // Borunun altındaki gölge.
    final gr = Rect.fromLTWH(0, boru, s.width, 26);
    canvas.drawRect(
      gr,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0x99000000), Color(0x00000000)],
        ).createShader(gr),
    );
    // Boyasız çelik.
    canvas.drawRect(
      r,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFF2A313B),
            Color(0xFF6B737E),
            Color(0xFF454D58),
            Color(0xFF2B313A),
            Color(0xFF12161C),
          ],
          stops: [0, .27, .4, .7, 1],
        ).createShader(r),
    );
    final im = Dokular.yatay;
    for (var i = 0; i < 7; i++) {
      final g = hafta.gunler[i];
      final kutu = Rect.fromLTWH(w * (ters ? 6 - i : i), 0, w, boru);
      final ilerle = Hareket.agir.transform(
        ((v - i * .06) / .64).clamp(0.0, 1.0),
      );
      final o = (g.oran ?? 0) * ilerle;
      if (o > 0) {
        final y = boru * (1 - o);
        canvas.save();
        if (o < .995) {
          // Boyanın kenarı fırça gibi hafif oynar.
          final yol = Path()..moveTo(kutu.left, boru);
          for (var k = 0; k <= 8; k++) {
            final d =
                math.sin(k * 2.1 + i * 1.7) * 1.3 +
                math.sin(k * .9 + i * 3.1) * 1.1;
            yol.lineTo(kutu.left + w * k / 8, y + d);
          }
          yol
            ..lineTo(kutu.right, boru)
            ..close();
          canvas.clipPath(yol);
        } else {
          canvas.clipRect(kutu);
        }
        if (im == null) {
          canvas.drawRect(
            kutu,
            Paint()..color = i.isEven ? const Color(0xFF1B55A6) : Renk.kemik,
          );
        } else {
          final b = _bant[i];
          canvas.drawImageRect(
            im,
            Rect.fromLTWH(180.0 * b + 4, 0, b == 5 ? 154 : 172, im.height + 0),
            kutu,
            Paint()..filterQuality = FilterQuality.medium,
          );
        }
        canvas.restore();
      }
      if (i > 0) {
        canvas.drawRect(
          Rect.fromLTWH(w * i - .75, 0, 1.5, boru),
          Paint()..color = const Color(0x590F131A),
        );
      }
      if (g.oran == null) {
        canvas.drawRect(kutu, Paint()..color = const Color(0x8C0F131A));
      }

      final se = i == secili, bu = i == hafta.bugun;
      final a = TextPainter(
        text: TextSpan(
          text: adlar[i],
          style: yazi(
            14 * olcek,
            k: se || bu ? 700 : 560,
            renk: g.oran == null
                ? Renk.sonuk
                : se
                ? Renk.kemik
                : Renk.ikinci,
            sat: 1.1,
          ),
        ),
        textDirection: yaziYonu(adlar[i]),
      )..layout();
      final b = TextPainter(
        text: TextSpan(
          text: yuzde[i],
          style: dar(
            (se ? 19 : 16.5) * olcek,
            renk: se ? Renk.kemik : Renk.ikinci,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      final m = kutu.center.dx;
      if (bu) {
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromCenter(
              center: Offset(m, boru + 3 * olcek),
              width: 24 * olcek,
              height: 4 * olcek,
            ),
            const Radius.circular(2),
          ),
          Paint()..color = Renk.mor2,
        );
      }
      a.paint(canvas, Offset(m - a.width / 2, boru + 10 * olcek));
      b.paint(canvas, Offset(m - b.width / 2, boru + 29 * olcek));
    }
  }

  @override
  bool shouldRepaint(_HaftaBoya e) =>
      e.v != v || e.secili != secili || e.hafta != hafta || e.olcek != olcek;
}

/// Direğin bantlarıyla aynı yedi sütunda gün gün değer.
class GunSutunlari extends StatelessWidget {
  final List<double> degerler;

  /// Hedef çizgisi; null ise çizilmez.
  final double? hedef;
  final String? hedefYazi;
  final Color renk;
  final String Function(double) bicim;
  final int? secili;
  final ValueChanged<int> sec;

  /// Verilirse sütun yerine sayılan parçalar: o gün planda kaç vardı.
  final List<int>? planli;
  final List<bool> gelmedi;
  const GunSutunlari({
    super.key,
    required this.degerler,
    required this.renk,
    required this.bicim,
    required this.secili,
    required this.sec,
    required this.gelmedi,
    this.hedef,
    this.hedefYazi,
    this.planli,
  });

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, k) => GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapUp: (d) {
        final y = (d.localPosition.dx / k.maxWidth * 7).floor().clamp(0, 6);
        final i = Ayna.ters(context) ? 6 - y : y;
        if (gelmedi[i] || i == secili) return;
        Haptics.select();
        sec(i);
      },
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: 1),
        duration: const Duration(milliseconds: 800),
        curve: Hareket.agir,
        builder: (_, v, _) => CustomPaint(
          size: const Size(double.infinity, 126),
          painter: _SutunBoya(this, v, Ayna.ters(context)),
        ),
      ),
    ),
  );
}

class _SutunBoya extends CustomPainter {
  final GunSutunlari g;
  final double v;
  final bool ters;
  const _SutunBoya(this.g, this.v, this.ters);

  int _yer(int i) => ters ? 6 - i : i;

  @override
  void paint(Canvas canvas, Size s) {
    final w = s.width / 7;
    const ust = 32.0;
    final alt = s.height - 2;
    if (g.secili != null) {
      final r = Rect.fromLTWH(w * _yer(g.secili!), 0, w, s.height);
      canvas.drawRRect(
        RRect.fromRectAndRadius(r.deflate(3), const Radius.circular(12)),
        Paint()..color = const Color(0x0FFFE8CC),
      );
    }
    final parca = g.planli;
    final enCok = math.max(
      parca != null
          ? [
              ...g.degerler,
              for (final n in parca) n.toDouble(),
            ].fold(1.0, math.max)
          : g.degerler.fold(0.0, math.max),
      (g.hedef ?? 0) * 1.08,
    );
    double y(double d) => enCok <= 0 ? alt : alt - (alt - ust) * d / enCok;
    canvas.drawRect(
      Rect.fromLTWH(0, alt, s.width, 1),
      Paint()..color = Renk.kemik.withValues(alpha: .16),
    );
    for (var i = 0; i < 7; i++) {
      final d = g.degerler[i];
      final se = i == g.secili;
      final m = w * (_yer(i) + .5);
      final en = math.min(24.0, w * .46);
      final tepe = y(d * v);
      if (parca != null) {
        final n = math.max(parca[i], d.round());
        final h = (alt - ust) / math.max(enCok, 5);
        for (var k = 0; k < n; k++) {
          final r = RRect.fromRectAndRadius(
            Rect.fromLTWH(m - en / 2, alt - 2 - h * (k + 1) + 2, en, h - 3),
            const Radius.circular(3),
          );
          final dolu = k < d * v;
          canvas.drawRRect(
            r,
            Paint()
              ..color = dolu
                  ? g.renk.withValues(alpha: se ? 1 : .78)
                  : Renk.kemik.withValues(alpha: .11),
          );
        }
      } else if (d > 0) {
        final r = Rect.fromLTRB(m - en / 2, tepe, m + en / 2, alt);
        canvas.drawRRect(
          RRect.fromRectAndCorners(
            r,
            topLeft: const Radius.circular(5),
            topRight: const Radius.circular(5),
          ),
          Paint()
            ..shader = LinearGradient(
              colors: [
                Color.lerp(g.renk, Colors.black, se ? .32 : .5)!,
                Color.lerp(g.renk, Colors.black, se ? 0 : .22)!,
                Color.lerp(g.renk, Colors.black, se ? .14 : .36)!,
              ],
              stops: const [0, .68, 1],
            ).createShader(r),
        );
      }
      if (d > 0) {
        final t = TextPainter(
          text: TextSpan(
            text: g.bicim(d),
            style: dar(se ? 18 : 15.5, renk: se ? Renk.kemik : Renk.ikinci),
          ),
          textDirection: TextDirection.ltr,
        )..layout();
        t.paint(canvas, Offset(m - t.width / 2, 22 - t.height));
      } else if (!g.gelmedi[i] && parca == null) {
        canvas.drawRect(
          Rect.fromCenter(center: Offset(m, alt - 6), width: 10, height: 2),
          Paint()..color = Renk.kemik.withValues(alpha: .3),
        );
      }
    }
    final h = g.hedef;
    if (h != null && h > 0) {
      final hy = y(h);
      final c = Paint()
        ..color = Renk.kemik.withValues(alpha: .62)
        ..strokeWidth = 1.3;
      for (var x = 20.0; x < s.width - 20; x += 8) {
        canvas.drawLine(Offset(x, hy), Offset(x + 4, hy), c);
      }
    }
  }

  @override
  bool shouldRepaint(_SutunBoya e) =>
      e.v != v || e.g.secili != g.secili || e.g.degerler != g.degerler;
}
