import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:intl/intl.dart' show DateFormat;

import '../../utils/date_locale.dart';
import '../eylem.dart';
import '../tema.dart';
import 'bugun_alt_cizim.dart';

/// Son yedi günün sütunları ve hedef çizgisi (su ve uyku yaprakları).
class YediGun extends StatelessWidget {
  final Map<String, double> kayit;
  final double hedef;
  final String hedefYazi;
  final Color renk;
  final String Function(double) yaz;
  const YediGun({
    super.key,
    required this.kayit,
    required this.hedef,
    required this.hedefYazi,
    required this.renk,
    required this.yaz,
  });

  @override
  Widget build(BuildContext context) {
    final n = DateTime.now();
    final gunler = [
      for (var i = 6; i >= 0; i--) DateTime(n.year, n.month, n.day - i),
    ];
    final v = [for (final g in gunler) kayit[gunAnahtari(g)] ?? 0.0];
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: v.last),
      duration: Hareket.uzun,
      curve: Hareket.agir,
      builder: (_, bugun, _) => RepaintBoundary(
        child: CustomPaint(
          size: const Size(double.infinity, 128),
          painter: _YediBoya(
            v: [...v.take(6), bugun],
            ad: [
              for (final g in gunler)
                DateFormat.E(dateLocaleOf(context)).format(g),
            ],
            hedef: hedef,
            hedefYazi: hedefYazi,
            renk: renk,
            yaz: yaz,
            ters: Directionality.of(context) == TextDirection.rtl,
          ),
        ),
      ),
    );
  }
}

class _YediBoya extends CustomPainter {
  final List<double> v;
  final List<String> ad;
  final double hedef;
  final String hedefYazi;
  final Color renk;
  final String Function(double) yaz;
  final bool ters;
  const _YediBoya({
    required this.v,
    required this.ad,
    required this.hedef,
    required this.hedefYazi,
    required this.renk,
    required this.yaz,
    required this.ters,
  });

  @override
  void paint(Canvas c, Size s) {
    const ust = 22.0;
    final alt = s.height - 22;
    final enCok = math.max(hedef * 1.12, v.reduce(math.max));
    double y(double x) => alt - (alt - ust) * x / enCok;
    final aralik = s.width / 7;
    final hy = y(hedef);
    for (var x = 0.0; x < s.width; x += 7) {
      c.drawRect(
        Rect.fromLTWH(x, hy - .6, 3.5, 1.2),
        Paint()..color = Renk.kemik.withValues(alpha: .34),
      );
    }
    c.drawRect(
      Rect.fromLTWH(0, alt, s.width, 1),
      Paint()..color = Renk.kemik.withValues(alpha: .18),
    );
    for (var i = 0; i < 7; i++) {
      final x = aralik * ((ters ? 6 - i : i) + .5);
      final bugun = i == 6;
      final dolu = v[i] >= hedef - .004;
      if (v[i] > 0) {
        final r = Rect.fromLTRB(x - 13, y(v[i]), x + 13, alt);
        c.drawRRect(
          RRect.fromRectAndCorners(
            r,
            topLeft: const Radius.circular(4),
            topRight: const Radius.circular(4),
          ),
          Paint()
            ..color = dolu
                ? Renk.kemik
                : Color.lerp(renk, Renk.yuz, bugun ? 0 : .25)!,
        );
        // Sayı sütunun içinde durur; hedef çizgisi üstünden geçmez.
        final ic = r.height > 30;
        tuvalYaz(
          c,
          yaz(v[i]),
          x,
          ic ? y(v[i]) + 18 : y(v[i]) - 6,
          dar(
            16,
            k: 750,
            renk: ic && dolu
                ? Renk.murekkep
                : (bugun || ic ? Renk.kemik : Renk.ikinci),
          ),
          hiza: 1,
        );
      } else {
        c.drawRect(
          Rect.fromLTWH(x - 5, alt - 2, 10, 2),
          Paint()..color = Renk.kemik.withValues(alpha: .4),
        );
      }
      tuvalYaz(
        c,
        ad[i],
        x,
        s.height - 5,
        yazi(12.5, k: bugun ? 720 : 540, renk: bugun ? Renk.kemik : Renk.sonuk),
        hiza: 1,
      );
    }
    // Hedef yazısı ilk boş yere: baştaki sütun alçaksa onun üstüne.
    if (v[0] < hedef * .62) {
      tuvalYaz(
        c,
        hedefYazi,
        ters ? s.width : 0,
        hy - 5,
        yazi(12.5, k: 560, renk: Renk.ikinci),
        hiza: ters ? 2 : 0,
      );
    }
  }

  @override
  bool shouldRepaint(_YediBoya e) => '${e.v}' != '$v' || e.hedef != hedef;
}
