import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../l10n/app_localizations.dart';
import '../../providers/app_provider.dart';
import '../../utils/num_format.dart';
import '../gun.dart';
import '../parcalar.dart';
import '../tema.dart';
import '../yollar.dart';
import 'boyum_bolum.dart' show Canlan;
import 'boyum_hesap.dart';
import 'durus_veri.dart' show Bolge;
import 'olc_direk.dart';
import 'olc_sonuc.dart' show isaretli;

// Boyum'dan açılan sayfaların girişleri; her biri içinden gerçek bir parça
// gösterir.

/// Son ölçümler, direğin üstünde kendi yerlerinde. Dokununca hepsi.
class SonOlcumler extends StatelessWidget {
  final BoyVeri v;
  const SonOlcumler(this.v, {super.key});

  @override
  Widget build(BuildContext context) {
    final u = v.p.units;
    final n = v.kayit.length;
    final son = v.kayit.sublist(math.max(0, n - 5)).reversed.toList();
    final satir = <_SonSatir>[
      for (var i = 0; i < son.length; i++)
        _SonSatir(
          h: son[i].$2,
          gun: v.simdi.difference(son[i].$1).inHours < 24
              ? context.m('Bugün', 'Today')
              : gunAy(context, son[i].$1),
          sayi: u.imperialHeight
              ? u.formatHeight(son[i].$2)
              : son[i].$2.fixedL(1),
          fark: n - 1 - i > 0
              ? isaretli(u.heightNumber(son[i].$2 - v.kayit[n - 2 - i].$2))
              : '',
        ),
    ];
    final gec = v.p.pastHeights;
    final yaslar = gec.keys.toList()..sort();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        BolumBasi(
          context.m('Ölçümler', 'Readings'),
          alt: n == 0
              ? context.m('Henüz ölçüm yok', 'Nothing here yet')
              : n == 1
              ? context.m(
                  'Direkte ilk çizgin duruyor',
                  'Your first line is on the post',
                )
              : context.m(
                  '$n ölçüm, farklar ${u.heightLabel} olarak',
                  u.imperialHeight
                      ? '{0} readings, changes in inches'
                      : '{0} readings, changes in cm',
                  [n],
                ),
          eylem: n == 0 ? null : context.m('Hepsi', 'All'),
          dokun: () => olcumlerAc(context),
        ),
        if (n > 0)
          Basilir(
            dokun: () => olcumlerAc(context),
            etiket: context.m('Ölçümler', 'Readings'),
            gomul: 1,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(Olcu.kenar, 14, Olcu.kenar, 0),
              child: Canlan(
                yuk: math.max(96, satir.length * 38.0 + 22),
                boya: (f) => _SonBoya(satir, f),
              ),
            ),
          ),
        const SizedBox(height: 8),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: Olcu.kenar),
          child: Satir(
            ad: context.m('Eski boyların', 'Past heights'),
            alt: yaslar.isEmpty
                ? context.m(
                    'Karne, sağlık ocağı, kapı pervazı',
                    'School card, doctor, door frame',
                  )
                : yaslar.length == 1
                ? context.m(
                    '${yaslar.first} yaşındaki boyun kayıtlı',
                    'Your height at {0} is saved',
                    [yaslar.first],
                  )
                : context.m(
                    '${yaslar.first} yaştan ${yaslar.last} yaşa ${yaslar.length} boy',
                    '{0} heights, ages {1} to {2}',
                    [yaslar.length, yaslar.first, yaslar.last],
                  ),
            ok: true,
            dokun: () => gecmisBoylarAc(context),
          ),
        ),
      ],
    );
  }
}

class _SonSatir {
  final double h;
  final String gun, sayi, fark;
  const _SonSatir({
    required this.h,
    required this.gun,
    required this.sayi,
    required this.fark,
  });
}

class _SonBoya extends CustomPainter {
  final List<_SonSatir> l;
  final double f;
  const _SonBoya(this.l, this.f);

  @override
  void paint(Canvas c, Size z) {
    const w = 46.0;
    final cok = l.map((e) => e.h).reduce(math.max);
    final az = l.map((e) => e.h).reduce(math.min);
    const ust = 24.0;
    final alt = z.height - 22;
    final cm = math.min(56.0, (alt - ust) / math.max(.6, cok - az));
    double y(double h) => ust + (cok - h) * cm;
    final d = Rect.fromLTWH(0, 0, w, z.height);
    direkGolgesi(c, d, g: .5, bul: 9);
    direkCiz(c, d, ustDeger: cok + ust / cm, cm: cm, bant: cm > 14 ? 1 : 5);
    // çentikler: mm, yarım ve tam santim
    final p = Paint();
    if (cm > 30) {
      for (var k = ((cok + ust / cm) * 10).floor(); ; k--) {
        final yy = y(k / 10);
        if (yy > z.height) break;
        final u = k % 10 == 0
            ? 20.0
            : k % 5 == 0
            ? 12.0
            : 7.0;
        c.drawRect(
          Rect.fromLTWH(w - u, yy - .6, u, 1.2),
          p
            ..color = (maviBant(k ~/ 10) ? Renk.kemik : const Color(0xFF1A2230))
                .withValues(alpha: .85),
        );
      }
    }
    // satırlar çizgilerinin hizasında, sıkışınca açılır
    const ara = 34.0;
    final yer = [for (final e in l) y(e.h)];
    for (var i = 1; i < yer.length; i++) {
      yer[i] = math.max(yer[i], yer[i - 1] + ara);
    }
    final tas = yer.last - (z.height - 14);
    if (tas > 0) {
      for (var i = yer.length - 1; i >= 0; i--) {
        final enCok = i == yer.length - 1 ? z.height - 14 : yer[i + 1] - ara;
        yer[i] = math.min(yer[i], enCok);
      }
    }
    for (var i = 0; i < l.length; i++) {
      final e = l[i];
      final g = yumusak(f * 1.6 - i * .14, 0, .7);
      final ilk = i == 0;
      final yy = y(e.h);
      fircaCizgisi(
        c,
        0,
        w + 8,
        yy,
        renk: ilk ? Renk.mor2 : Renk.kemik,
        kalin: ilk ? 3.6 : 2.6,
        f: g,
      );
      final yol = Path()
        ..moveTo(w + 8, yy)
        ..cubicTo(w + 22, yy, w + 18, yer[i], w + 32, yer[i]);
      c.drawPath(
        yol,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.2
          ..color = Renk.kemik.withValues(alpha: .35 * g),
      );
      metinCiz(
        c,
        e.gun,
        w + 40,
        yer[i] + 5,
        yazi(
          15.5,
          k: ilk ? 720 : 560,
          renk: ilk ? Renk.kemik : const Color(0xFFC9C6BF),
        ),
        saydam: g,
      );
      metinCiz(
        c,
        e.sayi,
        z.width - 56,
        yer[i] + 7,
        dar(ilk ? 25 : 21, renk: ilk ? Renk.kemik : const Color(0xFFE2DCD0)),
        yan: 1,
        saydam: g,
      );
      metinCiz(
        c,
        e.fark,
        z.width,
        yer[i] + 5,
        yazi(14.5, k: 620, renk: ilk ? Renk.lila : const Color(0xFFA6A8AC)),
        yan: 1,
        saydam: g,
      );
    }
  }

  @override
  bool shouldRepaint(_SonBoya e) => e.f != f || e.l != l;
}

/// Fotoğraf, duruş ve hafta: solda son fotoğrafın kendisi, sağda ikisi.
class BoyumMozaik extends StatelessWidget {
  final BoyVeri v;
  const BoyumMozaik(this.v, {super.key});

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(Olcu.kenar, 26, Olcu.kenar, 0),
    child: IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(flex: 10, child: _FotoKarti(v)),
          const SizedBox(width: Olcu.kartArasi),
          Expanded(
            flex: 11,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _DurusKarti(v),
                const SizedBox(height: Olcu.kartArasi),
                const Expanded(child: _HaftaKarti()),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

class _FotoKarti extends StatelessWidget {
  final BoyVeri v;
  const _FotoKarti(this.v);

  @override
  Widget build(BuildContext context) {
    final u = v.p.units;
    final l = v.p.progressPhotos;
    final son = l.lastOrNull;
    final yol = son?['path'] as String?;
    final t = DateTime.tryParse('${son?['date']}');
    final en =
        (MediaQuery.sizeOf(context).width /
                2 *
                MediaQuery.devicePixelRatioOf(context))
            .round();
    final Widget zemin = yol == null
        ? const SizedBox()
        : Image.file(
            File(yol),
            fit: BoxFit.cover,
            cacheWidth: en,
            alignment: const Alignment(0, -.6),
            gaplessPlayback: true,
            excludeFromSemantics: true,
            errorBuilder: (_, _, _) => const SizedBox(),
          );
    return Basilir(
      dokun: () => fotografAc(context),
      etiket: context.m('Fotoğraflar', 'Photos'),
      child: CustomPaint(
        painter: const YuzeyBoya(),
        foregroundPainter: const YuzeyBoya(
          renkler: [Color(0x00000000), Color(0x00000000)],
          duraklar: null,
          golge: 0,
          isik: .2,
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(Olcu.kartKose),
          child: Stack(
            children: [
              Positioned.fill(child: zemin),
              if (yol != null)
                const Positioned.fill(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Color(0x000F131A), Color(0xE60F131A)],
                        stops: [.42, .95],
                      ),
                    ),
                  ),
                )
              else
                const Positioned.fill(
                  child: CustomPaint(painter: _KadrajBoya()),
                ),
              Positioned(
                left: 16,
                right: 12,
                bottom: 15,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l.length < 2
                          ? context.m('Fotoğraflar', 'Photos')
                          : context.m('${l.length} fotoğraf', '{0} photos', [
                              l.length,
                            ]),
                      style: baslik(20),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      son == null
                          ? context.m(
                              '${u.formatHeight(v.boy)} hâlini çek',
                              'Take one at {0}',
                              [u.formatHeight(v.boy)],
                            )
                          : context.sayi(
                              '${u.formatHeight((son['height'] as num).toDouble())}${t == null ? '' : ', ${kucukBas(kacGunOnce(context, t))}'}',
                            ),
                      style: yazi(
                        14,
                        k: 560,
                        renk: const Color(0xFFDDD7CB),
                        sat: 1.25,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Fotoğraf yokken: boş kadraj köşeleri ve boyun çizgisi.
class _KadrajBoya extends CustomPainter {
  const _KadrajBoya();
  @override
  void paint(Canvas c, Size z) {
    final p = Paint()
      ..color = Renk.kemik.withValues(alpha: .55)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2
      ..strokeCap = StrokeCap.round;
    final r = Rect.fromLTRB(22, 24, z.width - 22, z.height - 84);
    const u = 18.0;
    for (final (o, sx, sy) in [
      (r.topLeft, 1.0, 1.0),
      (r.topRight, -1.0, 1.0),
      (r.bottomLeft, 1.0, -1.0),
      (r.bottomRight, -1.0, -1.0),
    ]) {
      c.drawPath(
        Path()
          ..moveTo(o.dx + u * sx, o.dy)
          ..lineTo(o.dx, o.dy)
          ..lineTo(o.dx, o.dy + u * sy),
        p,
      );
    }
    fircaCizgisi(c, r.left + 24, r.right - 24, r.top + 30, renk: Renk.mor2);
  }

  @override
  bool shouldRepaint(_KadrajBoya e) => false;
}

class _DurusKarti extends StatelessWidget {
  final BoyVeri v;
  const _DurusKarti(this.v);

  @override
  Widget build(BuildContext context) {
    final son = v.p.postureAnalyses.lastOrNull;
    int s(String k) => (son?[k] as num?)?.toInt() ?? 0;
    return Kart(
      dis: EdgeInsets.zero,
      ic: const EdgeInsets.fromLTRB(16, 14, 16, 15),
      dokun: () => durusAc(context),
      etiket: context.m('Duruş', 'Posture'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(context.m('Duruş', 'Posture'), style: baslik(18)),
          const SizedBox(height: 5),
          if (son == null)
            Text(
              context.m(
                'Topuk, kalça ve omuz duvarda mı? 1 dakikada bak.',
                'Heels, hips and shoulders on the wall? Check in a minute.',
              ),
              style: ince(14),
            )
          else ...[
            Row(
              textDirection: TextDirection.ltr,
              mainAxisAlignment: context.sagdan
                  ? MainAxisAlignment.end
                  : MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Text('${s('totalScore')}', style: dar(38)),
                const SizedBox(width: 4),
                Text(
                  context.sayi('/ 100'),
                  style: yazi(13, k: 560, renk: Renk.ikinci),
                ),
              ],
            ),
            const SizedBox(height: 7),
            for (final b in Bolge.values)
              Padding(
                padding: const EdgeInsets.only(top: 5),
                child: Row(
                  children: [
                    SizedBox(
                      width: MediaQuery.textScalerOf(context).scale(68),
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: AlignmentDirectional.centerStart,
                        child: Text(
                          context.sayi(
                            b == Bolge.bel
                                ? context.m('Bel', 'Waist')
                                : b.ad(AppLocalizations.of(context)!),
                          ),
                          maxLines: 1,
                          style: yazi(13, k: 560, renk: Renk.ikinci, sat: 1),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: CentikOlcek(
                        oran: s(b.alan) / 100,
                        renk: Renk.kemik,
                        yuk: 10,
                        bolme: 20,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ],
      ),
    );
  }
}

class _HaftaKarti extends StatelessWidget {
  const _HaftaKarti();

  @override
  Widget build(BuildContext context) {
    final p = context.watch<AppProvider>();
    final n = DateTime.now();
    final bugun = n.weekday - 1;
    final oran = [
      for (var i = 0; i < 7; i++)
        i > bugun
            ? 0.0
            : p.dayCompletionRatio(
                DateTime(n.year, n.month, n.day - bugun + i),
              ),
    ];
    final ort = oran.take(bugun + 1).fold(0.0, (a, b) => a + b) / (bugun + 1);
    return Kart(
      dis: EdgeInsets.zero,
      ic: const EdgeInsets.fromLTRB(16, 14, 16, 13),
      dokun: () => raporAc(context),
      etiket: context.m('Bu haftanın raporu', 'This week\'s report'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Expanded(
                child: TekSatir(context.m('Bu hafta', 'This week'), baslik(18)),
              ),
              Text(context.sayi((ort * 100).round().pctL()), style: dar(22)),
            ],
          ),
          const SizedBox(height: 10),
          CustomPaint(
            size: const Size(double.infinity, 62),
            painter: _HaftaBoya(oran, bugun, [
              for (var i = 1; i <= 7; i++) haftaGunuHarf(context, i),
            ], Ayna.ters(context)),
          ),
        ],
      ),
    );
  }
}

class _HaftaBoya extends CustomPainter {
  final List<double> o;
  final int bugun;
  final List<String> ad;
  final bool ters;
  const _HaftaBoya(this.o, this.bugun, this.ad, this.ters);
  @override
  void paint(Canvas c, Size z) {
    final w = math.min(13.0, z.width / 7 - 4);
    final ara = (z.width - 7 * w) / 6;
    final yer = z.height - 18;
    final p = Paint();
    for (var i = 0; i < 7; i++) {
      final x = (ters ? 6 - i : i) * (w + ara);
      c.drawRect(
        Rect.fromLTWH(x, 0, w, yer),
        p
          ..color = const Color(
            0xFF12161D,
          ).withValues(alpha: i > bugun ? .45 : 1),
      );
      final h = yer * o[i].clamp(0.0, 1.0);
      c.drawRect(
        Rect.fromLTWH(x, yer - h, w, h),
        p..color = i == bugun ? Renk.mor2 : const Color(0xFFC9C1B1),
      );
      metinCiz(
        c,
        ad[i],
        x + w / 2,
        z.height - 2,
        yazi(
          12,
          k: i == bugun ? 750 : 560,
          renk: i == bugun ? Renk.kemik : Renk.sonuk,
        ),
        yan: .5,
      );
    }
  }

  @override
  bool shouldRepaint(_HaftaBoya e) => true;
}
