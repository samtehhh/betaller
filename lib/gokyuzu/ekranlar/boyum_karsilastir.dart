import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../l10n/app_localizations.dart';
import '../../providers/app_provider.dart';
import '../../utils/calculations.dart';
import '../../utils/height_reference.dart';
import '../../utils/localized_data.dart';
import '../../utils/num_format.dart';
import '../parcalar.dart';
import '../tema.dart';
import '../yollar.dart';
import 'boyum_bolum.dart' show Canlan, bosluksuz;
import 'boyum_hesap.dart';
import 'olc_direk.dart';
import 'olc_sonuc.dart' show isaretli;

Future<void> karsilastirAc(BuildContext c) =>
    sayfaAc(c, const KarsilastirEkrani());

/// Tam karşılaştırma: çan eğrisi, eşikler, kitle indeksi, yaş tablosu.
class KarsilastirEkrani extends StatelessWidget {
  const KarsilastirEkrani({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.watch<AppProvider>();
    final v = BoyVeri.oku(p);
    final u = p.units;
    final ort = v.ortalama();
    final fark = v.boy - ort;
    String sayi(double x) => u.imperialHeight ? u.formatHeight(x) : x.fixedL(1);
    final kitle = v.profil == null
        ? null
        : Calculations.calculateBMI(v.boy, v.profil!.weight);

    return AltSayfa(
      ad: context.m('Yaşıtların', 'Your age group'),
      alt:
          '${yasYaz(context, v.yas)}, ${v.erkek ? context.m('erkek', 'boys') : context.m('kız', 'girls')}',
      gorsel: 'assets/gokyuzu/levha-boyum.webp',
      dilimler: [
        dilim(
          Padding(
            padding: const EdgeInsets.fromLTRB(Olcu.kenar, 14, Olcu.kenar, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  context.m(
                    'Yaşıtlarının ${v.sira.pctL()} kadarı senden kısa',
                    'You are taller than {0} of them',
                    [v.sira.pctL()],
                  ),
                  style: baslik(27),
                ),
                const SizedBox(height: 18),
                Canlan(
                  yuk: 236,
                  sure: const Duration(milliseconds: 1100),
                  boya: (f) => _CanBoya(
                    v: v,
                    f: f,
                    sayi: sayi,
                    eksen: u.formatHeightAxis,
                    sen: context.m('Sen', 'You'),
                    ort: context.m('Ortalama', 'Average'),
                    inc: u.imperialHeight,
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    _Sayi(sayi(v.boy), context.m('Boyun', 'You')),
                    _Sayi(sayi(ort), context.m('Ortalama', 'Average')),
                    _Sayi(
                      isaretli(u.heightNumber(fark)),
                      '${context.m('Fark', 'Gap')}, ${u.heightLabel}',
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        dilim(_Esikler(v: v, eksen: u.formatHeightAxis)),
        if (kitle != null) dilim(_KitleKarti(kitle: kitle)),
        dilim(
          BolumBasi(
            context.m('Yaşlara göre', 'By age'),
            alt: context.m(
              'Senin yaşların, o yaştaki ortalamanın yanında',
              'Your heights next to the average at each age',
            ),
          ),
        ),
        dilim(_YasTablosu(v: v)),
        dilim(
          Padding(
            padding: const EdgeInsets.fromLTRB(Olcu.kenar, 16, Olcu.kenar, 0),
            child: Text(
              context.sayi(AppLocalizations.of(context)!.anPctBasis),
              style: ince(13.5, Renk.sonuk),
            ),
          ),
        ),
      ],
    );
  }
}

class _Sayi extends StatelessWidget {
  final String s, ad;
  const _Sayi(this.s, this.ad);
  @override
  Widget build(BuildContext context) => Expanded(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(context.sayi(s), style: dar(34)),
        ),
        const SizedBox(height: 4),
        Text(context.sayi(ad), style: ince(14)),
      ],
    ),
  );
}

/// Yaşıtların dağılımı: altı boyalı kısım senden kısa olanlar.
class _CanBoya extends CustomPainter {
  final BoyVeri v;
  final double f;
  final String Function(double) sayi, eksen;
  final String sen, ort;
  final bool inc;
  const _CanBoya({
    required this.v,
    required this.f,
    required this.sayi,
    required this.eksen,
    required this.sen,
    required this.ort,
    required this.inc,
  });

  @override
  void paint(Canvas c, Size z) {
    final m = v.ortalama(), s = v.sapma();
    final sol = math.min(m - 3 * s, v.boy - 2),
        sag = math.max(m + 3 * s, v.boy + 2);
    final yer = z.height - 28;
    const ust = 44.0;
    double x(double h) => (h - sol) / (sag - sol) * z.width;
    double y(double h) {
      final q = (h - m) / s;
      return yer - math.exp(-q * q / 2) * (yer - ust) * f;
    }

    Path alan(double a, double b) {
      final p = Path()..moveTo(x(a), yer);
      for (var i = 0; i <= 80; i++) {
        final h = a + (b - a) * i / 80;
        p.lineTo(x(h), y(h));
      }
      return p
        ..lineTo(x(b), yer)
        ..close();
    }

    final p = Paint();
    c.drawPath(alan(sol, sag), p..color = const Color(0xFF242B37));
    c.drawPath(
      alan(sol, v.boy.clamp(sol, sag)),
      p..color = const Color(0xFFC9C1B1),
    );
    final hat = Path();
    for (var i = 0; i <= 100; i++) {
      final h = sol + (sag - sol) * i / 100;
      i == 0 ? hat.moveTo(x(h), y(h)) : hat.lineTo(x(h), y(h));
    }
    c.drawPath(
      hat,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.4
        ..color = Renk.kemik,
    );
    // santim cetveli
    final adim = inc ? 2.54 : 1.0;
    for (var k = (sol / adim).ceil(); k * adim <= sag; k++) {
      final h = k * adim;
      final uzun = inc ? k % 3 == 0 : k % 5 == 0;
      c.drawRect(
        Rect.fromLTWH(x(h) - .6, yer, 1.2, uzun ? 10 : 6),
        p..color = Renk.kemik.withValues(alpha: uzun ? .7 : .35),
      );
      if (inc ? k % 6 == 0 : k % 10 == 0) {
        metinCiz(
          c,
          eksen(h),
          x(h).clamp(14, z.width - 14),
          z.height - 1,
          yazi(12.5, k: 600, renk: Renk.ikinci),
          yan: .5,
        );
      }
    }
    // ortalama
    final g = yumusak(f, .55, 1);
    final yakin = (x(m) - x(v.boy)).abs() < 74;
    c.drawRect(
      Rect.fromLTRB(x(m) - .7, y(m) + 1, x(m) + .7, yer),
      p..color = (v.boy > m ? Renk.murekkep : Renk.kemik).withValues(alpha: .4),
    );
    final sola = v.boy > m;
    metinCiz(
      c,
      '$ort ${sayi(m)}',
      x(m) + (yakin ? (sola ? -8 : 8) : 0),
      y(m) - 10,
      yazi(13, k: 600, renk: Renk.ikinci),
      yan: yakin ? (sola ? 1 : 0) : .5,
      saydam: g,
    );
    // sen
    final xs = x(v.boy.clamp(sol, sag));
    final yt = math.min(y(v.boy), yakin ? y(m) : y(v.boy)) - (yakin ? 8 : 26);
    c.drawRect(
      Rect.fromLTRB(
        xs - 1.8,
        yer + 12 - (yer + 12 - yt) * f,
        xs + 1.8,
        yer + 12,
      ),
      p..color = Renk.mor2,
    );
    final yz = '$sen ${sayi(v.boy)}';
    final w = metin(yz, yazi(15, k: 720)).width;
    metinCiz(
      c,
      yz,
      (yakin ? xs + (sola ? w / 2 : -w / 2) + (sola ? 0 : 6) : xs).clamp(
        w / 2,
        z.width - w / 2,
      ),
      yt - 8,
      yazi(15, k: 720),
      yan: .5,
      saydam: g,
    );
  }

  @override
  bool shouldRepaint(_CanBoya e) => e.f != f || e.v.boy != v.boy;
}

/// Eşik boylar: 100 kişide 5., 25., 50., 75. ve 95. sıradakiler.
class _Esikler extends StatelessWidget {
  final BoyVeri v;
  final String Function(double) eksen;
  const _Esikler({required this.v, required this.eksen});

  @override
  Widget build(BuildContext context) {
    final r = HeightReference.referenceHeights(
      v.profil?.age ?? 16,
      v.erkek,
      ageMonths: v.profil?.ageInMonths,
    );
    final l = [
      for (final k in const [5, 25, 50, 75, 95]) (k, r['p$k']!),
    ];
    final sonraki = l.where((e) => e.$2 > v.boy).firstOrNull;
    final u = v.p.units;
    return Kart(
      dis: const EdgeInsets.fromLTRB(Olcu.kenar, 28, Olcu.kenar, 0),
      ic: const EdgeInsets.fromLTRB(18, 18, 18, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            sonraki == null
                ? context.m(
                    'En uzun 5 kişinin arasındasın',
                    'You are among the tallest 5',
                  )
                : context.m(
                    '${sonraki.$1}. sıraya ${bosluksuz(u.formatHeightAmount(sonraki.$2 - v.boy))} var',
                    '{0} to number {1}',
                    [
                      bosluksuz(u.formatHeightAmount(sonraki.$2 - v.boy)),
                      sonraki.$1,
                    ],
                  ),
            style: baslik(21),
          ),
          const SizedBox(height: 4),
          Text(
            context.m(
              '100 yaşıtın kısadan uzuna dizilseydi',
              'If 100 people your age lined up by height',
            ),
            style: ince(14.5),
          ),
          const SizedBox(height: 14),
          Canlan(
            yuk: 84,
            boya: (f) => _EsikBoya(
              l: l,
              boy: v.boy,
              f: f,
              eksen: eksen,
              sira: (k) => context.m('$k.', '{0}', [k]),
            ),
          ),
        ],
      ),
    );
  }
}

class _EsikBoya extends CustomPainter {
  final List<(int, double)> l;
  final double boy, f;
  final String Function(double) eksen;
  final String Function(int) sira;
  const _EsikBoya({
    required this.l,
    required this.boy,
    required this.f,
    required this.eksen,
    required this.sira,
  });

  @override
  void paint(Canvas c, Size z) {
    final sol = math.min(l.first.$2 - 3, boy - 1),
        sag = math.max(l.last.$2 + 3, boy + 1);
    double x(double h) => (h - sol) / (sag - sol) * z.width;
    const r0 = 26.0, r1 = 52.0;
    direkGolgesi(c, Rect.fromLTRB(0, r0, z.width, r1), g: .4, bul: 6);
    final cm = x(1) - x(0);
    yatayDirekCiz(
      c,
      Rect.fromLTRB(0, r0, z.width, r1),
      cm: cm * 5,
      kay: (sol % 10) * cm,
    );
    final p = Paint();
    for (final (k, h) in l) {
      final q = x(h);
      c.drawRect(
        Rect.fromLTRB(q - .9, r0 - 4, q + .9, r1 + 4),
        p..color = Renk.kemik,
      );
      if ((q - x(boy)).abs() > 26) {
        metinCiz(
          c,
          sira(k),
          q,
          16,
          yazi(13, k: 600, renk: Renk.ikinci),
          yan: .5,
        );
      }
      metinCiz(c, eksen(h), q, 73, yazi(13, k: 650), yan: .5);
    }
    final q = x(sol + (boy - sol) * f);
    c.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTRB(q - 2.2, 14, q + 2.2, r1 + 5),
        const Radius.circular(2),
      ),
      p..color = Renk.mor2,
    );
    metinCiz(c, eksen(boy), q, 10, dar(17), yan: .5);
  }

  @override
  bool shouldRepaint(_EsikBoya e) => e.f != f || e.boy != boy;
}

class _KitleKarti extends StatelessWidget {
  final double kitle;
  const _KitleKarti({required this.kitle});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final ad = localizedBmiCategory(l, Calculations.bmiCategory(kitle));
    return Padding(
      padding: const EdgeInsets.fromLTRB(Olcu.kenar, 30, Olcu.kenar, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            context.m(
              'Vücut kitle indeksin ${kitle.fixedL(1)}',
              'Your BMI is {0}',
              [kitle.fixedL(1)],
            ),
            style: baslik(22),
          ),
          const SizedBox(height: 4),
          Text(context.sayi(ad), style: ince()),
          const SizedBox(height: 14),
          Canlan(yuk: 46, boya: (f) => _KitleBoya(kitle, f)),
        ],
      ),
    );
  }
}

class _KitleBoya extends CustomPainter {
  final double k, f;
  const _KitleBoya(this.k, this.f);
  @override
  void paint(Canvas c, Size z) {
    const sol = 13.0, sag = 35.0;
    double x(double v) => (v.clamp(sol, sag) - sol) / (sag - sol) * z.width;
    final p = Paint();
    // normal aralık
    c.drawRect(
      Rect.fromLTRB(x(18.5), 10, x(25), 24),
      p..color = const Color(0xFFC9C1B1),
    );
    c.drawRect(
      Rect.fromLTRB(0, 10, x(18.5) - 2, 24),
      p..color = const Color(0xFF3A4351),
    );
    c.drawRect(
      Rect.fromLTRB(x(25) + 2, 10, x(30) - 1, 24),
      p..color = const Color(0xFF3A4351),
    );
    c.drawRect(
      Rect.fromLTRB(x(30) + 1, 10, z.width, 24),
      p..color = const Color(0xFF2C3440),
    );
    for (final e in const [18.5, 25.0, 30.0]) {
      metinCiz(
        c,
        e == 18.5 ? e.fixedL(1) : '${e.round()}',
        x(e),
        42,
        yazi(12.5, k: 600, renk: Renk.ikinci),
        yan: .5,
      );
    }
    final q = x(sol + (k - sol) * f);
    c.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTRB(q - 2, 4, q + 2, 30),
        const Radius.circular(2),
      ),
      p..color = Renk.mor2,
    );
  }

  @override
  bool shouldRepaint(_KitleBoya e) => e.f != f || e.k != k;
}

class _YasTablosu extends StatelessWidget {
  final BoyVeri v;
  const _YasTablosu({required this.v});

  @override
  Widget build(BuildContext context) {
    final yas = v.profil?.age ?? 18;
    final yaslar = {
      for (var i = 0; i < 8; i++) (yas - 3 + i).clamp(10, 25),
    }.toList()..sort();
    final u = v.p.units;
    final ileri = v.p.potentialByAge;
    String s(double x) => u.imperialHeight ? u.formatHeight(x) : x.fixedL(1);

    (double?, bool) boyu(int a) {
      if (a == yas) return (v.boy, false);
      if (a > yas) return (ileri[a], true);
      final g = v.p.pastHeights[a];
      if (g != null) return (g, false);
      // O yaşa en yakın kayıt, en çok bir yıl uzaktaysa.
      (double, double)? e;
      for (final n in v.noktalar) {
        if (e == null || (n.$1 - a - .5).abs() < (e.$1 - a - .5).abs()) e = n;
      }
      return (e != null && (e.$1 - a - .5).abs() <= 1 ? e.$2 : null, false);
    }

    Widget hucre(String t, {int esnek = 3, TextStyle? st, bool sag = true}) =>
        Expanded(
          flex: esnek,
          child: Text(
            context.sayi(t),
            maxLines: 1,
            textAlign: sag ? TextAlign.end : TextAlign.start,
            style: st ?? yazi(13.5, k: 580, renk: Renk.ikinci),
          ),
        );

    return Padding(
      padding: const EdgeInsets.fromLTRB(Olcu.kenar, 12, Olcu.kenar, 0),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 4, 12, 8),
            child: Row(
              children: [
                hucre(context.m('Yaş', 'Age'), esnek: 2, sag: false),
                hucre(context.m('Ortalama', 'Average')),
                hucre(context.m('Sen', 'You')),
                hucre(context.m('Sıran', 'Rank')),
              ],
            ),
          ),
          for (final a in yaslar)
            Builder(
              builder: (context) {
                final (h, tahmin) = boyu(a);
                final bu = a == yas;
                final ay = bu ? v.profil?.ageInMonths : null;
                final ort = HeightReference.getMean(a, v.erkek, ageMonths: ay);
                final sira = h == null
                    ? null
                    : HeightReference.percentile(
                        heightCm: h,
                        age: a,
                        isMale: v.erkek,
                        ageMonths: ay,
                      ).round().clamp(1, 99);
                final ana = yazi(
                  16,
                  k: bu ? 750 : 600,
                  renk: tahmin ? const Color(0xFFBFB9AD) : Renk.kemik,
                );
                return Container(
                  decoration: bu
                      ? BoxDecoration(
                          color: Renk.yuz2,
                          borderRadius: BorderRadius.circular(12),
                        )
                      : null,
                  padding: const EdgeInsets.fromLTRB(12, 13, 12, 13),
                  child: Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: Row(
                          children: [
                            Text('$a', style: dar(22, k: bu ? 850 : 700)),
                            if (bu) ...[
                              const SizedBox(width: 7),
                              Container(width: 4, height: 18, color: Renk.mor2),
                            ],
                          ],
                        ),
                      ),
                      hucre(s(ort), st: yazi(16, k: 500, renk: Renk.ikinci)),
                      hucre(h == null ? '' : s(h), st: ana),
                      hucre(
                        sira == null ? '' : context.m('$sira.', '{0}', [sira]),
                        st: ana,
                      ),
                    ],
                  ),
                );
              },
            ),
          if (ileri.isNotEmpty)
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 10, 12, 0),
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                child: Text(
                  context.m(
                    '${yas + 1} yaş ve sonrası tahmin yolundan',
                    'Ages {0} and up follow your estimated path',
                    [yas + 1],
                  ),
                  style: ince(14, Renk.sonuk),
                ),
              ),
            ),
          if (v.gecmis.isEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 16),
              child: IkinciDugme(
                context.m('Eski boylarını ekle', 'Add your past heights'),
                genis: true,
                yuk: 50,
                punto: 15.5,
                dokun: () => gecmisBoylarAc(context),
              ),
            ),
        ],
      ),
    );
  }
}
