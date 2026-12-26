import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:intl/intl.dart' show DateFormat;

import '../../utils/date_locale.dart';
import '../../utils/haptics.dart';
import '../ekranlar/olc_direk.dart';
import '../parcalar.dart';
import '../tema.dart';
import 'durum.dart';
import 'ortak.dart';
import 'sayfa_ritim_ogun.dart';
import 'sayfa_ritim_saat.dart';

/// Hedef süre, antrenman sıklığı, uyku, yatış, antrenman saati, öğünler,
/// protein, kalori.
Widget ritimSayfasi(Soru s, BaslangicDurum d) => switch (s) {
  Soru.goalDays => _Hedef(d),
  Soru.workout => _Siklik(d),
  Soru.sleep => UykuSayfasi(d),
  Soru.bedtime => YatisSayfasi(d),
  Soru.workoutTime => AntrenmanSaatiSayfasi(d),
  Soru.meals => OgunSayfasi(d),
  Soru.protein => ProteinSayfasi(d),
  _ => KaloriSayfasi(d),
};

// ─────────────────────────────────────────────────────────────────────────
// Hedef süre
// ─────────────────────────────────────────────────────────────────────────

/// Üstte bugünden başlayan bir yıl, altında beş cevap. Seçilen süre yılın
/// üstünde gerçek bir tarihe düşer.
class _Hedef extends StatelessWidget {
  final BaslangicDurum d;
  const _Hedef(this.d);

  @override
  Widget build(BuildContext context) {
    final l = d.l;
    final kisa = kisaEkran(context);
    return SoruSayfasi(
      baslik_: l.obGoalDaysTitle,
      alt: l.obGoalDaysSub,
      ara: kisa ? 6 : 16,
      child: Column(
        children: [
          _Yil(secim: d.hedefGun, bugun: l.disciplineToday),
          SizedBox(height: kisa ? 6 : 14),
          SecenekListesi(
            secenekler: [
              for (final n in ['90', '120', '180'])
                (
                  id: n,
                  ad: l.obGoalDaysN(int.parse(n)),
                  alt: null,
                  simge: null,
                ),
              (id: '365', ad: l.obGoalYear, alt: null, simge: null),
              (id: 'open', ad: l.obGoalOpen, alt: null, simge: null),
            ],
            secili: (id) => d.hedefGun == id,
            sec: d.hedefGunSec,
          ),
          Karsilik(switch (d.hedefGun) {
            '90' => l.obReplyGoal90,
            '120' => l.obReplyGoal120,
            '180' => l.obReplyGoal180,
            '365' => l.obReplyGoal365,
            'open' => l.obReplyGoalOpen,
            _ => null,
          }),
        ],
      ),
    );
  }
}

class _Yil extends StatelessWidget {
  /// '', '90', '120', '180', '365', 'open'
  final String secim, bugun;
  const _Yil({required this.secim, required this.bugun});

  @override
  Widget build(BuildContext context) {
    final dil = dateLocaleOf(context);
    final n = DateTime.now();
    final bas = DateTime(n.year, n.month, n.day);
    final gun = secim == 'open' ? 384 : int.tryParse(secim) ?? 0;
    final tarih = switch (secim) {
      '' => bugun,
      'open' => null,
      '365' => DateFormat.yMMMMd(
        dil,
      ).format(DateTime(bas.year + 1, bas.month, bas.day)),
      _ => DateFormat.yMMMMd(
        dil,
      ).format(DateTime(bas.year, bas.month, bas.day + gun)),
    };
    final ay = DateFormat.MMM(dil);
    return Semantics(
      label: tarih,
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: gun.toDouble()),
        duration: MediaQuery.disableAnimationsOf(context)
            ? Duration.zero
            : const Duration(milliseconds: 760),
        curve: Hareket.agir,
        builder: (_, v, _) => CustomPaint(
          size: Size(double.infinity, kisaEkran(context) ? 71 : 80),
          painter: _YilBoya(
            bas: bas,
            gun: v,
            tarih: tarih,
            ay: ay.format,
            dil: dil,
            rtl: Directionality.of(context) == TextDirection.rtl,
          ),
        ),
      ),
    );
  }
}

/// Uzun çentik ayın biri, kısalar ayın 8'i, 15'i, 22'si.
class _YilBoya extends CustomPainter {
  final DateTime bas;
  final double gun;
  final String? tarih;
  final String Function(DateTime) ay;
  final String dil;
  final bool rtl;
  const _YilBoya({
    required this.bas,
    required this.gun,
    required this.tarih,
    required this.ay,
    required this.dil,
    required this.rtl,
  });

  @override
  void paint(Canvas c, Size z) {
    const pay = 3.0;
    final sik = z.height < 80;
    final px = (z.width - 2 * pay) / 366;
    double x(num g) => rtl ? z.width - pay - g * px : pay + g * px;
    final taban = z.height - 23;
    final p = Paint();
    // Ay adları ya hepsi ya iki ayda bir yazılır, gelişigüzel seyrelmez.
    final olagan = yazi(13, k: 600, sat: 1);
    var enUzun = 0.0;
    for (var a = 0; a < 12; a++) {
      enUzun = math.max(
        enUzun,
        metin(ay(DateTime(bas.year, bas.month + a)), olagan).width,
      );
    }
    final kacta = (enUzun + 7) / (z.width / 12) <= 1 ? 1 : 2;
    var son = double.negativeInfinity;
    var sira = 0;
    for (var a = 0; a <= 12; a++) {
      for (final g in [1, 8, 15, 22]) {
        final t = DateTime(bas.year, bas.month + a, g);
        final f = t.difference(bas).inHours / 24;
        if (f < 0 || f > 366) continue;
        final uzun = g == 1;
        final gecti = ((gun - f) / 4 + .5).clamp(0.0, 1.0);
        final h = uzun ? 22.0 : 12.0;
        p.color = Renk.kemik.withValues(
          alpha: uzun ? .6 + .4 * gecti : .38 + .62 * gecti,
        );
        c.drawRect(Rect.fromLTWH(x(f) - .9, taban - h, 1.8, h), p);
        if (!uzun || sira++ % kacta != 0) continue;
        final st = yazi(
          13,
          k: 600,
          renk: Color.lerp(const Color(0xFFC9C7C3), Renk.kemik, gecti)!,
          sat: 1,
        );
        final tp = metin(ay(t), st);
        final sol = (x(f) - tp.width / 2).clamp(0.0, z.width - tp.width);
        final uzak = rtl ? z.width - sol - tp.width : sol;
        if (uzak < son + 5) continue;
        son = uzak + tp.width;
        metinCiz(c, ay(t), sol, z.height - 3, st);
      }
    }
    // "Uzayabildiğim kadar": işaret yılın dışına çıkar.
    final g = 1 - ((gun - 366) / 14).clamp(0.0, 1.0);
    if (g == 0) return;
    final mx = x(gun);
    p.color = Renk.mor2.withValues(alpha: g);
    c.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(mx - 2.5, taban - (sik ? 25 : 28), 5, sik ? 28 : 32),
        const Radius.circular(2.5),
      ),
      p,
    );
    if (tarih == null) return;
    final st = dar(sik ? 21 : 24, g: 75, k: 780);
    final en = metin(tarih!, st).width;
    metinCiz(
      c,
      tarih!,
      (mx - en / 2).clamp(0.0, z.width - en),
      taban - (sik ? 31 : 35),
      st,
    );
  }

  @override
  bool shouldRepaint(_YilBoya e) =>
      e.gun != gun || e.tarih != tarih || e.dil != dil || e.rtl != rtl;
}

// ─────────────────────────────────────────────────────────────────────────
// Antrenman sıklığı
// ─────────────────────────────────────────────────────────────────────────

/// Her cevapta haftanın yedi günü: antrenmanlı günler direğin boyası,
/// "belki" olanlar soluk, gerisi çıplak çelik.
class _Siklik extends StatelessWidget {
  final BaslangicDurum d;
  const _Siklik(this.d);

  @override
  Widget build(BuildContext context) {
    final l = d.l;
    final kisa = kisaEkran(context);
    return SoruSayfasi(
      baslik_: l.weeklyWorkout,
      alt: l.obWorkoutSub,
      child: Column(
        children: [
          for (final (i, (id, enAz, enCok)) in const [
            ('0-2', 0, 2),
            ('3-5', 3, 5),
            ('6+', 6, 7),
          ].indexed)
            Padding(
              padding: EdgeInsets.only(top: i == 0 ? 0 : (kisa ? 8 : 12)),
              child: _HaftaSatiri(
                key: ValueKey('secenek-$id'),
                ad: id,
                alt: l.workoutsPerWeek,
                enAz: enAz,
                enCok: enCok,
                secili: d.antrenman == id,
                dokun: () => d.antrenmanSec(id),
              ),
            ),
          Karsilik(switch (d.antrenman) {
            '0-2' => l.obReplyWorkoutLow,
            '3-5' => l.obReplyWorkoutMid,
            '6+' => l.obReplyWorkoutHigh,
            _ => null,
          }),
        ],
      ),
    );
  }
}

class _HaftaSatiri extends StatelessWidget {
  final String ad, alt;
  final int enAz, enCok;
  final bool secili;
  final VoidCallback dokun;
  const _HaftaSatiri({
    super.key,
    required this.ad,
    required this.alt,
    required this.enAz,
    required this.enCok,
    required this.secili,
    required this.dokun,
  });

  @override
  Widget build(BuildContext context) {
    final kisa = kisaEkran(context);
    return Basilir(
      etiket: '$ad, $alt',
      secili: secili,
      titre: false,
      dokun: () {
        Haptics.select();
        dokun();
      },
      child: TweenAnimationBuilder<double>(
        tween: Tween(end: secili ? 1 : 0),
        duration: MediaQuery.disableAnimationsOf(context)
            ? Duration.zero
            : const Duration(milliseconds: 280),
        curve: Hareket.agir,
        builder: (_, v, _) => CustomPaint(
          painter: YuzeyBoya(
            renkler: [
              Color.lerp(const Color(0xFF2A3240), const Color(0xFFFBF6EC), v)!,
              Color.lerp(const Color(0xFF1F2630), const Color(0xFFE6DCCA), v)!,
            ],
            duraklar: null,
            kose: 18,
            isik: .16 + .74 * v,
            golge: .34,
            altKoyu: .2,
          ),
          child: Padding(
            padding: EdgeInsetsDirectional.fromSTEB(
              18,
              kisa ? 8 : 15,
              14,
              kisa ? 12 : 20,
            ),
            child: ExcludeSemantics(
              child: Column(
                children: [
                  Row(
                    children: [
                      Text(
                        context.sayi(ad),
                        // "6+" sağdan sola dillerde ters dönmesin.
                        textDirection: TextDirection.ltr,
                        textScaler: TextScaler.noScaling,
                        style: dar(
                          kisa ? 40 : 58,
                          k: 850,
                          renk: Color.lerp(Renk.kemik, Renk.murekkep, v)!,
                          sat: 1.05,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Text(
                          context.sayi(alt),
                          style: yazi(
                            15.5,
                            k: 540,
                            renk: Color.lerp(
                              const Color(0xFFC9C5BC),
                              const Color(0xFF434A57),
                              v,
                            )!,
                            sat: 1.25,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Tik(acik: secili),
                    ],
                  ),
                  SizedBox(height: kisa ? 6 : 12),
                  Padding(
                    padding: const EdgeInsetsDirectional.only(end: 4),
                    child: CustomPaint(
                      size: Size(double.infinity, kisa ? 18 : 26),
                      painter: _HaftaBoya(
                        enAz: enAz,
                        enCok: enCok,
                        v: v,
                        rtl: Directionality.of(context) == TextDirection.rtl,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _HaftaBoya extends CustomPainter {
  final int enAz, enCok;

  /// 0 koyu yüzey, 1 kemik yüzey.
  final double v;
  final bool rtl;
  _HaftaBoya({
    required this.enAz,
    required this.enCok,
    required this.v,
    required this.rtl,
  }) : super(repaint: DirekResim.degisti);

  /// Boyayı [k] kadar bırakıp gerisini çeliğe çevirir.
  static ColorFilter _suz(double k, double v) {
    final t = 1 - k;
    final r = .11 * t, g = .16 * t, b = .05 * t;
    double e(double koyu, double acik) => (koyu + (acik - koyu) * v) * t;
    return ColorFilter.matrix([
      r + k, g, b, 0, e(30, 148), //
      r, g + k, b, 0, e(36, 146),
      r, g, b + k, 0, e(46, 144),
      0, 0, 0, 1, 0,
    ]);
  }

  @override
  void paint(Canvas c, Size z) {
    if (rtl) {
      c.translate(z.width, 0);
      c.scale(-1, 1);
    }
    // Bir bant bir gün.
    const ara = 3.0;
    final gun = (z.width - 6 * ara) / 7;
    for (var i = 0; i < 7; i++) {
      final r = Rect.fromLTWH(i * (gun + ara), 0, gun, z.height);
      final k = i < enAz
          ? 1.0
          : i < enCok
          ? .42
          : 0.0;
      // Tek günler mavi, çiftler kemik; kemik yüzeyde de seçilsin diye ince
      // koyu kenar.
      yatayDirekCiz(
        c,
        r,
        cm: gun,
        // Boyasız günlerin hepsi aynı çelik.
        kay: k == 0 || i.isEven ? 0 : gun,
        suz: k == 1 ? null : _suz(k, v),
      );
      c.drawRect(
        r.deflate(.5),
        Paint()
          ..style = PaintingStyle.stroke
          ..color = Color.fromRGBO(20, 26, 35, .28 * v),
      );
    }
  }

  @override
  bool shouldRepaint(_HaftaBoya e) => e.v != v || e.rtl != rtl;
}
