import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../utils/height_reference.dart';
import '../../utils/num_format.dart';
import '../depo.dart';
import '../gun.dart';
import '../kilit.dart';
import '../parcalar.dart';
import '../tema.dart';
import '../yollar.dart';
import 'boyum_hesap.dart';
import 'boyum_kaynak.dart';
import 'boyum_karsilastir.dart';
import 'olc_direk.dart';

// Boyum'un grafiğin altındaki bölümleri: hız, tahmin cetveli, 100 kişi, aile.

/// Çizimi bir kez, ekrana geldiğinde canlandırır.
class Canlan extends StatelessWidget {
  final double yuk;
  final CustomPainter Function(double f) boya;
  final Duration sure;
  const Canlan({
    super.key,
    required this.yuk,
    required this.boya,
    this.sure = const Duration(milliseconds: 900),
  });

  @override
  Widget build(BuildContext context) {
    unawaited(DirekResim.yukle());
    return RepaintBoundary(
      child: ValueListenableBuilder<int>(
        valueListenable: DirekResim.degisti,
        builder: (_, n, _) => TweenAnimationBuilder<double>(
          // Direğin boyası gelince çizim baştan canlanır.
          key: ValueKey(n > 0),
          tween: Tween(begin: 0, end: 1),
          duration: sure,
          curve: Hareket.agir,
          builder: (_, f, _) =>
              CustomPaint(size: Size(double.infinity, yuk), painter: boya(f)),
        ),
      ),
    );
  }
}

String bosluksuz(String s) => s.replaceAll(' ', '\u00A0');

// ── Hız ────────────────────────────────────────────────────────────────

class HizKarti extends StatelessWidget {
  final BoyVeri v;
  const HizKarti(this.v, {super.key});

  @override
  Widget build(BuildContext context) {
    final acik = acikMi(context, Ozellik.hiz);
    final u = v.p.units;
    String cm(double x) => bosluksuz(u.formatHeightAmount(x));
    final hz = v.hizi;
    final h = v.hiz;
    final bant = hz != null && hz.isBand;
    final ilk = v.kayit.firstOrNull;

    final String ad;
    String? alt;
    if (h == null) {
      ad = context.m('Büyüme hızın', 'Your growth speed');
      final t = ilk == null ? null : hizGunu(ilk.$1);
      alt = ilk == null
          ? context.m(
              'Hızın ilk ölçümünden 12 hafta sonra çıkar.',
              'Your speed shows up 12 weeks after your first reading.',
            )
          : t == null
          ? context.m(
              'Bugün ölç, büyüme hızın çıksın.',
              'Measure today and your growth speed comes out.',
            )
          : context.m(
              'Hızın ilk ölçümünden 12 hafta sonra, ${gunAy(context, t)} günü çıkar. O güne kadar ayda bir ölç.',
              'Your speed shows up 12 weeks after your first reading, on {0}. Measure once a month until then.',
              [gunAy(context, t)],
            );
    } else if (!acik) {
      ad = v.p.totalGrowth >= .05
          ? context.m(
              '${aydanBeri(context, ilk!.$1)} ${cm(v.p.totalGrowth)}',
              '{0} {1}',
              [cm(v.p.totalGrowth), kucukBas(aydanBeri(context, ilk.$1))],
            )
          : context.m('Büyüme hızın', 'Your growth speed');
    } else if (h < .05 && !bant) {
      ad = context.m(
        '${aydanBeri(context, ilk!.$1)} boyun aynı',
        'Same height {0}',
        [kucukBas(aydanBeri(context, ilk.$1))],
      );
    } else {
      final y = hz!.yaz(u);
      ad = context.m('Yılda $y uzuyorsun', 'You grow {0} a year', [y]);
      final t = bant ? hizGunu(ilk!.$1, sayi: true) : null;
      if (t != null) {
        alt = context.m(
          'Aralık ${gunAy(context, t)} günü tek sayıya iner.',
          'This narrows to a single number on {0}.',
          [gunAy(context, t)],
        );
      }
    }
    final ben = h != null && acik && (bant || h >= .05);
    final uc = bant ? hz.high : h ?? 0;

    return Kart(
      ic: EdgeInsets.zero,
      kirp: true,
      child: Padding(
        padding: const EdgeInsets.only(top: 18, bottom: 22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              child: Text(context.sayi(ad), style: baslik(27)),
            ),
            if (alt != null)
              Padding(
                padding: const EdgeInsets.fromLTRB(18, 6, 18, 0),
                child: Text(context.sayi(alt), style: ince()),
              ),
            if (ben) ...[
              const SizedBox(height: 14),
              // Aralıkta direğin kesin kısmı boyalı, olabilecek kısmı soluk.
              Stack(
                children: [
                  for (final (son, soluk) in [
                    if (bant) (uc, true),
                    (bant ? hz.low : h, false),
                  ])
                    Ayna(
                      child: Canlan(
                        yuk: 46,
                        boya: (f) => _CubukBoya(
                          cm: son * f,
                          enCok: math.max(uc, v.tipik),
                          soluk: soluk,
                          bant: u.imperialHeight ? 2.54 / 2 : 1,
                        ),
                      ),
                    ),
                ],
              ),
            ],
            const SizedBox(height: 14),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              child: Text(
                context.m(
                  '${yasitlar(context, v)} yılda ${cm(v.tipik)} uzuyor',
                  '{0} grow {1} a year',
                  [yasitlar(context, v), cm(v.tipik)],
                ),
                style: yazi(16, k: 560, sat: 1.25),
              ),
            ),
            const SizedBox(height: 9),
            Ayna(
              child: Canlan(
                yuk: 30,
                boya: (f) => _CubukBoya(
                  cm: v.tipik * f,
                  enCok: math.max(ben ? uc : 0, v.tipik),
                  soluk: true,
                  bant: u.imperialHeight ? 2.54 / 2 : 1,
                ),
              ),
            ),
            if (!acik && h != null) ...[
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                child: IkinciDugme(
                  context.m('Senin yıllık hızını gör', 'See your yearly speed'),
                  genis: true,
                  yuk: 48,
                  punto: 15,
                  dokun: () => kapidanGec(context, Ozellik.hiz),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Bir bant bir santim (inçte yarım inç).
class _CubukBoya extends CustomPainter {
  final double cm, enCok, bant;
  final bool soluk;
  const _CubukBoya({
    required this.cm,
    required this.enCok,
    required this.soluk,
    required this.bant,
  });

  @override
  void paint(Canvas c, Size z) {
    final k = math.min(60.0, (z.width - 18) / math.max(1, enCok));
    final r = Rect.fromLTWH(0, 0, cm * k, z.height);
    if (r.width < 1) return;
    direkGolgesi(c, r, g: .5, bul: 6);
    yatayDirekCiz(c, r, cm: k * bant, suz: soluk ? _soluk : null);
  }

  static const _soluk = ColorFilter.matrix([
    .28, .43, .06, 0, 0, //
    .22, .49, .06, 0, 2,
    .22, .43, .12, 0, 8,
    0, 0, 0, 1, 0,
  ]);

  @override
  bool shouldRepaint(_CubukBoya e) => e.cm != cm || e.enCok != enCok;
}

// ── Tahmin ve aralık ───────────────────────────────────────────────────

class AralikBolumu extends StatelessWidget {
  final BoyVeri v;
  const AralikBolumu(this.v, {super.key});

  @override
  Widget build(BuildContext context) {
    final acik = acikMi(context, Ozellik.aralik);
    final u = v.p.units;
    String cm(double x) => bosluksuz(u.formatHeight(x));
    String sayi(double x) => u.imperialHeight ? u.formatHeight(x) : x.fixedL(1);
    final n = v.kayit.length;
    final String alt;
    if (!acik) {
      alt = n > 1
          ? context.m(
              '$n ölçümün bu tahmini besliyor.',
              'Built from your {0} readings.',
              [n],
            )
          : context.m(
              'Ölçtüğün her ay bu tahmini netleştirir.',
              'Every month you measure sharpens this estimate.',
            );
    } else if (v.daraldi) {
      alt = context.m(
        'İlk ölçümde ${sayi(v.ilkAlt)} ile ${sayi(v.ilkUst)} arasıydı. $n ölçümle ${sayi(v.alt)} ile ${sayi(v.ust)} arasına indi.',
        'It was {0} to {1} after your first reading. {2} readings brought it to {3} to {4}.',
        [sayi(v.ilkAlt), sayi(v.ilkUst), n, sayi(v.alt), sayi(v.ust)],
      );
    } else {
      alt = context.m(
        'Şimdilik ${sayi(v.alt)} ile ${sayi(v.ust)} arası. Ölçtükçe daralır.',
        '{0} to {1} for now. It narrows as you measure.',
        [sayi(v.alt), sayi(v.ust)],
      );
    }
    return Padding(
      padding: const EdgeInsets.fromLTRB(Olcu.kenar, 32, Olcu.kenar, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            v.yetiskin
                ? context.m(
                    'Ulaşabileceğin boy ${cm(v.pot)}',
                    'You can reach {0}',
                    [cm(v.pot)],
                  )
                : context.m(
                    'En olası yetişkin boyun ${cm(v.pot)}',
                    'Your most likely adult height is {0}',
                    [cm(v.pot)],
                  ),
            style: baslik(22),
          ),
          const SizedBox(height: 5),
          Text(context.sayi(alt), style: ince(15.5)),
          const SizedBox(height: 14),
          Canlan(
            yuk: 112,
            sure: const Duration(milliseconds: 1000),
            boya: (f) => _AralikBoya(
              v: v,
              f: f,
              acik: acik,
              ilk: context.m('İlk ölçüm', 'First reading'),
              ile: context.m('ile', 'to'),
              sayi: sayi,
            ),
          ),
          const SizedBox(height: 8),
          if (!acik)
            Satir(
              ad: context.m('Aralığını gör', 'See your range'),
              alt: context.m(
                'En az ve en çok kaç olabileceğin',
                'The least and the most you could reach',
              ),
              ok: true,
              dokun: () => kapidanGec(context, Ozellik.aralik),
            ),
          if (v.kalan >= .1)
            Satir(
              ad: context.m(
                'Kalan ${bosluksuz(u.formatHeightAmount(v.kalan))} nereden geliyor',
                'Where the last {0} come from',
                [bosluksuz(u.formatHeightAmount(v.kalan))],
              ),
              ok: true,
              cizgi: !acik,
              dokun: () => kaynakYapragi(context, v),
            ),
        ],
      ),
    );
  }
}

class _AralikBoya extends CustomPainter {
  final BoyVeri v;
  final double f;
  final bool acik;
  final String ilk, ile;
  final String Function(double) sayi;
  const _AralikBoya({
    required this.v,
    required this.f,
    required this.acik,
    required this.ilk,
    required this.ile,
    required this.sayi,
  });

  @override
  void paint(Canvas c, Size z) {
    final ilkVar = acik && v.kayit.length > 1 && v.daraldi;
    final az = ilkVar ? math.min(v.ilkAlt, v.alt) : v.alt;
    final cok = ilkVar ? math.max(v.ilkUst, v.ust) : v.ust;
    final sol = (az - .8).floorToDouble(), sag = (cok + .8).ceilToDouble();
    double x(double h) => 6 + (h - sol) / (sag - sol) * (z.width - 12);
    final bir = x(1) - x(0);
    final p = Paint();
    // cetvel: her çentik yarım cm, tam santimler uzun
    for (var k = 0; k <= (sag - sol) * (bir > 26 ? 10 : 2); k++) {
      final adim = bir > 26 ? .1 : .5;
      final h = sol + k * adim;
      final tam = (h - h.round()).abs() < .01;
      final yarim = !tam && ((h * 2) - (h * 2).round()).abs() < .02;
      final u = tam
          ? 13.0
          : yarim
          ? 9.0
          : 5.0;
      c.drawRect(
        Rect.fromLTWH(x(h) - .6, 93 - u, 1.2, u),
        p..color = Renk.kemik.withValues(alpha: tam ? .5 : .28),
      );
      if (tam && !v.p.useImperial && (bir > 34 || h.round().isEven)) {
        final ort = (x(h) - x(v.pot)).abs() < 34;
        metinCiz(
          c,
          '${h.round()}',
          x(h),
          108,
          yazi(12.5, k: 600, renk: Renk.sonuk),
          yan: .5,
          saydam: ort ? 1 - yumusak(f, .5, .9) : 1,
        );
      }
    }
    if (ilkVar) {
      final r = Rect.fromLTRB(x(v.ilkAlt), 26, x(v.ilkUst), 34);
      c.drawRect(r, p..color = const Color(0xFF3A4351));
      final st = yazi(13, k: 600, renk: Renk.ikinci);
      final a = '$ilk ${sayi(v.ilkAlt)}', b = sayi(v.ilkUst);
      if (metin(a, st).width + metin(b, st).width + 14 < r.width) {
        metinCiz(c, a, r.left, 18, st);
        metinCiz(c, b, r.right, 18, st, yan: 1);
      } else {
        // Dar aralıkta iki uç tek yazıda.
        final s = '$a $ile $b';
        final w = metin(s, st).width;
        metinCiz(c, s, (r.center.dx - w / 2).clamp(0.0, z.width - w), 18, st);
      }
    }
    if (acik) {
      // İlk aralıktan bugünkü aralığa daralır.
      double ar(double a, double b) => ilkVar ? a + (b - a) * f : b;
      final a = ar(v.ilkAlt, v.alt), b = ar(v.ilkUst, v.ust);
      final r = Rect.fromLTRB(x(a), 44, math.max(x(a) + 3, x(b)), 70);
      direkGolgesi(c, r, g: .5, bul: 7);
      c.save();
      c.clipRect(r);
      yatayDirekCiz(
        c,
        Rect.fromLTRB(x(sol), 44, x(sag), 70),
        cm: bir > 26 ? bir / 2 : bir,
      );
      c.restore();
      final st = dar(21);
      final g = yumusak(f, .5, 1);
      final wa = metin(sayi(v.alt), st).width;
      if (r.left - wa - 8 > 0 && r.right + wa + 8 < z.width) {
        metinCiz(c, sayi(v.alt), r.left - 8, 64, st, yan: 1, saydam: g);
        metinCiz(c, sayi(v.ust), r.right + 8, 64, st, saydam: g);
      } else if (!ilkVar) {
        // Geniş aralıkta yanlara sığmaz, uçların üstüne yazılır.
        metinCiz(c, sayi(v.alt), r.left, 35, st, saydam: g);
        metinCiz(c, sayi(v.ust), r.right, 35, st, yan: 1, saydam: g);
      }
    }
    final m = x(v.pot);
    c.drawRect(Rect.fromLTWH(m - 1.8, 40, 3.6, 40 * f), p..color = Renk.mor2);
    final w = metin(sayi(v.pot), dar(23)).width;
    metinCiz(
      c,
      sayi(v.pot),
      m.clamp(w / 2, z.width - w / 2),
      110,
      dar(23),
      yan: .5,
      saydam: yumusak(f, .5, .9),
    );
  }

  @override
  bool shouldRepaint(_AralikBoya e) =>
      e.f != f || e.acik != acik || e.v.pot != v.pot || e.v.ust != v.ust;
}

// ── 100 kişi ───────────────────────────────────────────────────────────

class YuzKarti extends StatelessWidget {
  final BoyVeri v;
  const YuzKarti(this.v, {super.key});

  @override
  Widget build(BuildContext context) => Kart(
    dis: const EdgeInsets.fromLTRB(Olcu.kenar, 26, Olcu.kenar, 0),
    dokun: () => karsilastirAc(context),
    etiket: context.m(
      '100 kişide ${v.sira}. sıradasın',
      'You are number {0} of 100',
      [v.sira],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                context.m(
                  '100 kişide ${v.sira}. sıradasın',
                  'You are number {0} of 100',
                  [v.sira],
                ),
                style: baslik(24),
              ),
            ),
            const Simge(Cizim.ileri, boy: 22, renk: Renk.ikinci),
          ],
        ),
        const SizedBox(height: 3),
        Text(
          context.m(
            '${yasitlar(context, v)}, kısadan uzuna',
            '{0}, shortest to tallest',
            [yasitlar(context, v)],
          ),
          style: ince(),
        ),
        const SizedBox(height: 10),
        Canlan(
          yuk: 92,
          boya: (f) => YuzBoya(v: v, f: f, sen: context.m('Sen', 'You')),
        ),
      ],
    ),
  );
}

/// Yaşıtların yüz kişiye indirilmiş hâli: her çizgi o sıradaki kişinin
/// gerçek boyu, hepsi aynı ölçekte.
class YuzBoya extends CustomPainter {
  final BoyVeri v;
  final double f;
  final String sen;
  const YuzBoya({required this.v, required this.f, required this.sen});

  @override
  void paint(Canvas c, Size z) {
    final ay = v.profil?.ageInMonths ?? 240;
    final si = v.sira.clamp(1, 100);
    final uc = HeightReference.heightAtPercentile(.5, ay, v.erkek);
    final son = HeightReference.heightAtPercentile(99.5, ay, v.erkek);
    final yer = z.height - 26;
    double yuk(double h) => 20 + (h - uc) / (son - uc) * (yer - 20);
    final p = Paint();
    final adim = (z.width - 2) / 99;
    for (var i = 1; i <= 100; i++) {
      if (i == si) continue;
      // Soldan sağa sırayla ayağa kalkarlar.
      final g = yumusak(f * 1.5 - i / 200, 0, 1);
      final h =
          yuk(HeightReference.heightAtPercentile(i - .5, ay, v.erkek)) * g;
      c.drawRect(
        Rect.fromLTWH((i - 1) * adim, z.height - h, 1.7, h),
        p..color = i < si ? const Color(0xFF9A9EA5) : const Color(0xFF4B5463),
      );
    }
    final x = (si - 1) * adim;
    final h = yuk(v.boy.clamp(uc, son)) * f + 10 * f;
    c.drawRect(
      Rect.fromLTWH(x - 1.3, z.height - h, 4.4, h),
      p..color = const Color(0xFF8B52F6),
    );
    final w = metin(sen, yazi(14, k: 700)).width;
    metinCiz(
      c,
      sen,
      (x + 1).clamp(w / 2, z.width - w / 2),
      z.height - h - 6,
      yazi(14, k: 700),
      yan: .5,
      saydam: yumusak(f, .6, 1),
    );
  }

  @override
  bool shouldRepaint(YuzBoya e) =>
      e.f != f || e.v.sira != v.sira || e.v.boy != v.boy;
}

// ── Aile ───────────────────────────────────────────────────────────────

class AileBolumu extends StatelessWidget {
  final BoyVeri v;
  const AileBolumu(this.v, {super.key});

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: Depo.i,
    builder: (context, _) {
      final l = aileOku(context, v);
      if (l.length < 2) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(Olcu.kenar, 24, Olcu.kenar, 0),
          child: Satir(
            ad: context.m(
              'Annenin ve babanın boyunu yaz',
              'Add your parents\' heights',
            ),
            alt: context.m(
              'Tahminin onlarla birlikte netleşir',
              'They make your estimate sharper',
            ),
            ok: true,
            dokun: () => sekmeyeGit(context, 3),
          ),
        );
      }
      final (ad, alt) = aileCumlesi(context, v, l);
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          BolumBasi(
            ad,
            alt: alt,
            eylem: context.m('Düzenle', 'Edit'),
            dokun: () => sekmeyeGit(context, 3),
          ),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: Olcu.kenar),
            child: Canlan(
              yuk: 214,
              boya: (f) => AileBoya(
                l: l,
                f: f,
                sayi: (x) => v.p.units.imperialHeight
                    ? v.p.units.formatHeight(x)
                    : (x - x.round()).abs() < .05
                    ? '${x.round()}'
                    : x.fixedL(1),
              ),
            ),
          ),
        ],
      );
    },
  );
}

class AileBoya extends CustomPainter {
  final List<AileKisi> l;
  final double f;
  final String Function(double) sayi;
  const AileBoya({required this.l, required this.f, required this.sayi});

  @override
  void paint(Canvas c, Size z) {
    final yer = z.height - 26;
    final az = l.first.boy, cok = l.last.boy;
    final cm = math.min(5.0, (yer - 34 - 40) / math.max(6, cok - az));
    final taban = az - 40 / cm;
    double y(double h) => yer - (h - taban) * cm * f;
    final n = l.length;
    final w = math.min(40.0, (z.width - 10 * (n + 1)) / n);
    final ara = (z.width - 12 - n * w) / math.max(1, n - 1);
    final p = Paint();
    c.drawRect(
      Rect.fromLTWH(0, yer, z.width, 1),
      p..color = Renk.kemik.withValues(alpha: .18),
    );
    final si = l.indexWhere((k) => k.kim == 3);
    for (var i = 0; i < n; i++) {
      final k = l[i];
      final x = 6 + i * (w + ara), sen = k.kim == 3;
      final r = Rect.fromLTRB(x, y(k.boy), x + w, yer);
      direkGolgesi(c, r, g: .5, bul: 9);
      if (sen) {
        direkCiz(c, r, ustDeger: k.boy, cm: cm, bant: 5);
        c.drawRect(Rect.fromLTWH(x, r.top, w, 3), p..color = Renk.mor2);
      } else {
        c.drawRect(
          r,
          p
            ..color = k.kim == 2
                ? const Color(0xFF5A6476)
                : const Color(0xFF404958),
        );
        if (DirekResim.golge != null) {
          resimCiz(c, DirekResim.golge!, r);
          resimCiz(c, DirekResim.parla!, r, saydam: .35);
        }
      }
      final g = yumusak(f, .5, 1);
      metinCiz(
        c,
        sayi(k.boy),
        x + w / 2,
        r.top - 8,
        dar(sen ? 26 : 22, renk: sen ? Renk.kemik : const Color(0xFFD2CDC4)),
        yan: .5,
        saydam: g,
      );
      var ad = k.ad;
      final st = yazi(
        n > 5 ? 12.5 : 14,
        k: sen ? 750 : 560,
        renk: sen ? Renk.kemik : Renk.ikinci,
      );
      while (ad.length > 3 && metin(ad, st).width > w + ara - 4) {
        ad = ad.substring(0, ad.length - 1);
      }
      metinCiz(c, ad, x + w / 2, z.height - 6, st, yan: .5);
    }
    // senin boyun, sıradaki kişiye kadar
    if (si >= 0 && si < n - 1 && f > .7) {
      final x0 = 6 + si * (w + ara) + w + 6, x1 = 6 + (si + 1) * (w + ara) + w;
      final ys = y(l[si].boy) + 1.5;
      final nokta = Paint()
        ..color = const Color(0xFFA98BF2)
        ..strokeWidth = 1.8
        ..strokeCap = StrokeCap.round;
      for (var x = x0; x < x1; x += 6) {
        c.drawLine(Offset(x, ys), Offset(math.min(x + 1.6, x1), ys), nokta);
      }
    }
  }

  @override
  bool shouldRepaint(AileBoya e) => e.f != f || e.l != l;
}
