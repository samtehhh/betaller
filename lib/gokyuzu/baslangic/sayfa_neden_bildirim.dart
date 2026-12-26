import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';
import '../../models/reminder.dart';
import '../../utils/daily_targets.dart';
import '../../utils/num_format.dart';
import '../../utils/saat.dart';
import '../ekranlar/bildirim.dart' show hatirlatmaSimgesi;
import '../ekranlar/bildirim_saat.dart' show GunGogu;
import '../parcalar.dart';
import '../tema.dart';
import 'durum.dart';
import 'ortak.dart';

typedef _Hatirlatma = ({
  int dk,
  String tur,
  String ad,
  String neden,

  /// Kişi saatini bilmiyordu, uygulama önerdi: "≈ 22:00".
  bool oneri,
});

/// Bildirim izni. Uygulamanın gerçekten yollayacağı söz, günün göğünde asılı
/// dört hatırlatma ve her birinin nedeni. Saatler profil kaydedilince
/// kurulacakların aynısı.
class BildirimSayfasi extends StatelessWidget {
  final BaslangicDurum d;
  const BildirimSayfasi(this.d, {super.key});

  List<_Hatirlatma> _liste(AppLocalizations l) {
    final plan = remindersForProfile(
      bedtime: d.yatis,
      workoutTime: d.antrenmanSaati,
      mealTimes: d.ogunler,
    );
    Reminder r(String t) => plan.firstWhere((r) => r.category == t);
    int dk(String t) => r(t).hour * 60 + r(t).minute;
    return <_Hatirlatma>[
      (
        dk: dk('exercise'),
        tur: 'exercise',
        ad: l.obNotifWorkout,
        neden: d.antrenmanSaatiBilinmiyor
            ? l.obNotifWorkoutDetailSuggested(saatGosterMetin(d.antrenmanSaati))
            : l.obNotifWorkoutDetail(saatGosterMetin(d.antrenmanSaati)),
        oneri: d.antrenmanSaatiBilinmiyor,
      ),
      if (d.ogunler.isNotEmpty)
        (
          dk: dk('nutrition'),
          tur: 'nutrition',
          ad: l.obNotifMeal,
          neden: l.obNotifMealDetail(r('nutrition').timeLabel),
          oneri: false,
        ),
      (
        dk: dk('water'),
        tur: 'water',
        ad: l.obNotifWater,
        neden: l.obNotifWaterDetail,
        oneri: false,
      ),
      (
        dk: dk('sleep'),
        tur: 'sleep',
        ad: l.obNotifSleep,
        neden: d.yatisBilinmiyor
            ? l.obNotifSleepDetailSuggested(saatGosterMetin(d.yatis))
            : l.obNotifSleepDetail(saatGosterMetin(d.yatis)),
        oneri: d.yatisBilinmiyor,
      ),
    ]..sort((a, b) => a.dk.compareTo(b.dk));
  }

  /// Öğün atlayana protein, ötekilere yatma vakti bildirimi.
  (String, String) _bildirim(AppLocalizations l) {
    final pr = d.taslakProfil();
    final t = DailyTargets.forProfile(
      pr,
      weeklyWorkout: d.antrenman,
      meals: pr.mealTimes.length,
    );
    return d.engeller.contains('meals')
        ? (l.nProteinTitle(t.proteinG), l.nProteinBody(t.proteinPerMealG))
        : (
            l.nSleepTitle,
            l.nSleepBody(t.sleepH.fixedL(t.sleepH % 1 == 0 ? 0 : 1)),
          );
  }

  @override
  Widget build(BuildContext context) {
    final l = d.l, kisa = kisaEkran(context);
    final liste = _liste(l);
    final (ad, metin) = _bildirim(l);
    return SoruSayfasi(
      baslik_: l.obNotifTitle,
      dipYuk: 64,
      ara: 12,
      // Tek düğme: evet ya da hayır, telefonun kendi penceresinde söylenir.
      dip: AnaDugme(
        key: const ValueKey('bildirim-devam'),
        l.continueBtn,
        bekle: d.izinSoruluyor,
        dokun: d.bildirimIzniAl,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _Gelen(
            child: BildirimKagidi(
              baslik_: ad,
              metin: metin,
              zaman: l.obNotifNow,
            ),
          ),
          SizedBox(height: kisa ? 10 : 14),
          TamEn(
            yuk: kisa ? 72 : 108,
            child: _Gun(liste, kisa: kisa),
          ),
          const SizedBox(height: 2),
          for (final (i, h) in liste.indexed) ...[
            if (i > 0)
              const SizedBox(
                height: 1,
                width: double.infinity,
                child: ColoredBox(color: Color(0x1FF1EADD)),
              ),
            _Satir(h, sik: kisa),
          ],
          const SizedBox(height: 10),
          Text(
            context.sayi(
              d.yatisBilinmiyor || d.antrenmanSaatiBilinmiyor
                  ? l.obNotifSubtitleSuggested
                  : l.obNotifSubtitle,
            ),
            style: ince(14.5),
          ),
          const SizedBox(height: 14),
        ],
      ),
    );
  }
}

/// Bildirim yukarıdan ağırca iner, bir kez.
class _Gelen extends StatelessWidget {
  final Widget child;
  const _Gelen({required this.child});
  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<double>(
    tween: Tween(
      begin: MediaQuery.disableAnimationsOf(context) ? 1 : 0,
      end: 1,
    ),
    duration: const Duration(milliseconds: 700),
    curve: Hareket.agir,
    builder: (_, t, c) => Transform.translate(
      offset: Offset(0, -26 * (1 - t)),
      child: Opacity(opacity: t.clamp(0, 1), child: c),
    ),
    child: child,
  );
}

class _Satir extends StatelessWidget {
  final _Hatirlatma h;
  final bool sik;
  const _Satir(this.h, {required this.sik});
  @override
  Widget build(BuildContext context) => MergeSemantics(
    child: Padding(
      padding: EdgeInsets.symmetric(vertical: sik ? 3 : 6),
      child: Row(
        children: [
          SizedBox(
            width: 78,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: AlignmentDirectional.centerStart,
              child: Text(
                context.sayi(
                  h.oneri ? '≈\u00A0${saatGoster(h.dk)}' : saatGoster(h.dk),
                ),
                textDirection: TextDirection.ltr,
                style: dar(26, g: 74, renk: h.oneri ? Renk.ikinci : Renk.kemik),
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(context.sayi(h.ad), style: yazi(16, k: 680, sat: 1.22)),
                Text(context.sayi(h.neden), style: ince(14)),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

/// Bir günün göğü, saatleri ve hatırlatmaların asılı olduğu yerler. Yakın
/// saatlerin işaretleri yan yana açılır, sapları gerçek saate iner.
class _Gun extends StatefulWidget {
  final List<_Hatirlatma> l;

  /// Kısa ekranda ince gök; saat sayıları yalnız altındaki satırlarda.
  final bool kisa;
  const _Gun(this.l, {required this.kisa});
  @override
  State<_Gun> createState() => _GunState();
}

class _GunState extends State<_Gun> with SingleTickerProviderStateMixin {
  late final _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1100),
  );
  bool _basladi = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_basladi) return;
    _basladi = true;
    GunGogu.yukle();
    MediaQuery.disableAnimationsOf(context) ? _c.value = 1 : _c.forward();
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  static const _tag = 34.0;

  /// Etiketleri, sıraları bozulmadan aralarında [ara] kalacak kadar açar.
  static List<double> _ac(List<double> x, double ara, double en) {
    final y = [...x];
    for (var tur = 0; tur < 40; tur++) {
      var oynadi = false;
      for (var i = 1; i < y.length; i++) {
        final e = ara - (y[i] - y[i - 1]);
        if (e > .1) {
          y[i - 1] -= e / 2;
          y[i] += e / 2;
          oynadi = true;
        }
      }
      if (y.isNotEmpty) {
        y.first = math.max(y.first, Olcu.kenar + _tag / 2);
        y.last = math.min(y.last, en - Olcu.kenar - _tag / 2);
      }
      if (!oynadi) break;
    }
    return y;
  }

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: LayoutBuilder(
      builder: (_, k) {
        final en = k.maxWidth;
        double x(int dk) => Olcu.kenar + dk / 1440 * (en - 2 * Olcu.kenar);
        final gercek = [for (final h in widget.l) x(h.dk)];
        final yer = _ac(gercek, _tag + 6, en);
        return Stack(
          children: [
            Positioned.fill(
              child: RepaintBoundary(
                child: CustomPaint(
                  painter: _GunBoya(_c, [
                    for (var i = 0; i < yer.length; i++) (yer[i], gercek[i]),
                  ], widget.kisa),
                ),
              ),
            ),
            for (final (i, h) in widget.l.indexed)
              Positioned(
                left: yer[i] - _tag / 2,
                top: 0,
                width: _tag,
                height: _tag,
                child: FadeTransition(
                  opacity: CurvedAnimation(
                    parent: _c,
                    curve: Interval(.2 + .12 * i, .55 + .12 * i),
                  ),
                  child: CustomPaint(
                    painter: const YuzeyBoya(
                      renkler: [Color(0xFFFBF6EC), Color(0xFFE3D9C6)],
                      duraklar: null,
                      kose: 11,
                      isik: .9,
                      golge: .4,
                      altKoyu: .2,
                    ),
                    child: Center(
                      child: Simge(
                        hatirlatmaSimgesi(h.tur),
                        boy: 20,
                        kalin: 2.1,
                        renk: Renk.murekkep,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    ),
  );
}

class _GunBoya extends CustomPainter {
  final Animation<double> gir;

  /// (etiketin yeri, saatin yeri)
  final List<(double, double)> l;
  final bool kisa;
  _GunBoya(this.gir, this.l, this.kisa)
    : super(repaint: Listenable.merge([gir, GunGogu.degisti]));
  final _g = GunGogu.gun();

  @override
  void paint(Canvas c, Size z) {
    const pay = Olcu.kenar;
    final y0 = kisa ? 44.0 : 48.0, serit = kisa ? 24.0 : 38.0;
    final r = Rect.fromLTWH(pay, y0, z.width - 2 * pay, serit);
    c.drawRect(
      Rect.fromLTWH(0, y0, z.width, serit),
      Paint()..color = GunGogu.renk(0, _g),
    );
    if (GunGogu.resim case final im?) {
      final p = Paint()..filterQuality = FilterQuality.medium;
      final w = im.width.toDouble(), h = im.height.toDouble();
      final o = pay / r.width * w;
      c
        ..drawImageRect(
          im,
          Rect.fromLTWH(w - o, 0, o, h),
          Rect.fromLTWH(0, y0, pay + .5, serit),
          p,
        )
        ..drawImageRect(
          im,
          Rect.fromLTWH(0, 0, o, h),
          Rect.fromLTWH(r.right - .5, y0, pay + .5, serit),
          p,
        )
        ..drawImageRect(im, Rect.fromLTWH(0, 0, w, h), r, p);
    }
    final p = Paint()..color = Renk.kemik.withValues(alpha: .3);
    c.drawRect(Rect.fromLTWH(0, y0, z.width, 1), p);
    double x(num d) => pay + d / 1440 * r.width;
    final g = Hareket.agir.transform((gir.value / .6).clamp(0.0, 1.0));
    for (var d = 0; d <= 1440; d += 60) {
      final uzun = d % 360 == 0;
      p.color = Renk.kemik.withValues(alpha: uzun ? .95 : .5);
      c.drawRect(Rect.fromLTWH(x(d) - .75, y0, 1.5, (uzun ? 16 : 8) * g), p);
      if (!uzun || kisa) continue;
      final t = TextPainter(
        text: TextSpan(
          text: saatBasi(d % 1440 ~/ 60),
          style: yazi(13, k: 600, renk: const Color(0xFFD4D0C8), sat: 1.1),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      t.paint(c, Offset(x(d) - t.width / 2, y0 + serit + 6));
      t.dispose();
    }
    p
      ..color = Renk.kemik
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;
    for (final (i, (a, b)) in l.indexed) {
      final f = Hareket.agir.transform(
        ((gir.value - .2 - .12 * i) / .35).clamp(0.0, 1.0),
      );
      if (f <= 0) continue;
      final bas = Offset(a, 34), son = Offset(b, y0 + 1);
      c.drawLine(bas, Offset.lerp(bas, son, f)!, p);
      if (f >= 1) c.drawLine(son, Offset(b, y0 + (kisa ? 14 : 20)), p);
    }
  }

  @override
  bool shouldRepaint(_GunBoya e) {
    if (e.l.length != l.length || e.kisa != kisa) return true;
    for (var i = 0; i < l.length; i++) {
      if (e.l[i] != l[i]) return true;
    }
    return false;
  }
}
