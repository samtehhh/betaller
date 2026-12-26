import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/app_provider.dart';
import '../gun.dart';
import '../parcalar.dart';
import '../tema.dart';
import 'plan_gun.dart';
import 'plan_parca.dart';

/// Haftanın yedi günü boydan boya bir direk: yapılan boyalı, bugün mor
/// çizgide, gelecek boyasız çelik, dinlenme günü ince boru.
class HaftaDiregi extends StatefulWidget {
  const HaftaDiregi({super.key});
  @override
  State<HaftaDiregi> createState() => _HaftaDiregiState();
}

class _HaftaDiregiState extends State<HaftaDiregi>
    with SingleTickerProviderStateMixin {
  static bool _oynadi = false;
  late final _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1000),
    value: _oynadi ? 1 : 0,
  );

  @override
  void initState() {
    super.initState();
    if (!_oynadi) _c.forward();
    _oynadi = true;
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = context.watch<AppProvider>();
    final h = haftaOku(p);
    final tam = p.perfectDaysInWeek();
    final b = h.firstWhere((g) => g.zaman == 0);
    return Padding(
      padding: const EdgeInsets.only(top: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: Olcu.kenar),
            child: Text(
              b.tamam
                  ? context.m(
                      'Bugün tamam. Bu hafta $tam günü tam boyadın.',
                      tam == 1
                          ? 'Today is done. 1 full day this week.'
                          : 'Today is done. {0} full days this week.',
                      [tam],
                    )
                  : context.m(
                      'Bugün ${b.toplam} işten ${b.yapilan.length} tanesi tamam',
                      '{0} of {1} done today',
                      [b.yapilan.length, b.toplam],
                    ),
              style: yazi(16, k: 620, sat: 1.3),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 128,
            child: Stack(
              children: [
                Positioned.fill(
                  child: RepaintBoundary(
                    child: TweenAnimationBuilder<double>(
                      tween: Tween(end: b.oran),
                      duration: Hareket.uzun,
                      curve: Hareket.agir,
                      builder: (_, v, _) => Ayna(
                        child: CustomPaint(painter: _DirekBoya(h, v, _c)),
                      ),
                    ),
                  ),
                ),
                Positioned.fill(
                  child: Row(
                    children: [
                      for (final g in h)
                        Expanded(
                          child: Basilir(
                            gomul: 1,
                            dokun: () => haftaGunuYapragi(context, g),
                            etiket: gunAyHafta(context, g.tarih),
                            child: _Gun(g),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Gun extends StatelessWidget {
  final HaftaGunu g;
  const _Gun(this.g);

  @override
  Widget build(BuildContext context) {
    final bugun = g.zaman == 0;
    final alt = switch (g.zaman) {
      0 => '${g.yapilan.length}/${g.toplam}',
      < 0 => g.yapilan.isEmpty ? '' : '${g.yapilan.length}/${g.toplam}',
      _ =>
        g.dinlenme ? context.m('Dinlen', 'Rest') : dakikaYaz(context, g.dakika),
    };
    return ColoredBox(
      color: const Color(0x00000000),
      child: Column(
        children: [
          SizedBox(
            height: 26,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                gunKisa(context, g.tarih.weekday),
                style: yazi(
                  15,
                  k: bugun ? 800 : 600,
                  sat: 1,
                  renk: bugun
                      ? Renk.kemik
                      : g.zaman < 0
                      ? const Color(0xFFD2CDC4)
                      : Renk.ikinci,
                ),
              ),
            ),
          ),
          const Spacer(),
          SizedBox(
            height: 24,
            child: g.tamam
                ? const Simge(Cizim.tik, boy: 18, kalin: 2.8)
                : Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 2),
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        context.sayi(alt),
                        style: yazi(
                          14,
                          k: bugun ? 750 : 560,
                          sat: 1,
                          renk: bugun ? Renk.kemik : Renk.ikinci,
                        ),
                      ),
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}

class _DirekBoya extends CustomPainter {
  final List<HaftaGunu> h;
  final double bugun;
  final Animation<double> giris;
  _DirekBoya(this.h, this.bugun, this.giris)
    : super(repaint: Listenable.merge([Doku.degisti, giris]));

  @override
  void paint(Canvas canvas, Size s) {
    const orta = 65.0;
    final w = s.width / 7;
    // Direğin altına düşen gölge.
    canvas.drawRect(
      Rect.fromLTWH(-10, orta - 12, s.width + 20, 46),
      Paint()
        ..color = const Color(0x73000000)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8),
    );
    // Boya soldan sağa, haftanın günleri sırasıyla gelir.
    final yol = Hareket.agir.transform(giris.value) * 7;
    for (var i = 0; i < 7; i++) {
      final g = h[i];
      final y = g.dinlenme ? 34.0 : 56.0;
      final r = Rect.fromLTWH(i * w, orta - y / 2, w + .6, y);
      final oran = g.zaman == 0 ? bugun : g.oran;
      yatayBant(
        canvas,
        r,
        i,
        boya: g.zaman > 0 ? 0 : oran * (yol - i).clamp(0.0, 1.0),
      );
      if (i > 0) {
        canvas.drawRect(
          Rect.fromLTWH(i * w - .75, orta - y / 2, 1.5, y),
          Paint()..color = const Color(0x730F131A),
        );
      }
    }
    final i = h.indexWhere((g) => g.zaman == 0);
    if (i < 0) return;
    final x = i * w + 1.5 + (w - 3) * bugun * (yol - i).clamp(0.0, 1.0);
    final a = (yol - i).clamp(0.0, 1.0);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: Offset(x, orta), width: 4, height: 74 * a),
        const Radius.circular(2),
      ),
      Paint()..color = Renk.mor2,
    );
  }

  @override
  bool shouldRepaint(_DirekBoya e) => true;
}
