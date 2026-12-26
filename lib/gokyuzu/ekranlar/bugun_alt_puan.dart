import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../l10n/app_localizations.dart';
import '../../models/height_record.dart';
import '../../providers/app_provider.dart';
import '../../utils/betaller_score.dart';
import '../gun.dart';
import '../parcalar.dart';
import '../tema.dart';
import '../yollar.dart';
import 'bugun_alt_cizim.dart';
import 'skor_sinyal.dart';

// ── Puan ───────────────────────────────────────────────────────────────

/// Haftanın puanı 0-100 cetvelinde; altında en çok kazandıracak iş.
class PuanKarti extends StatelessWidget {
  const PuanKarti({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final p = context.watch<AppProvider>();
    final s = p.betallerScore;
    if (s == null) return const SizedBox.shrink();
    final t = s.total;
    puaniKaydet(p, t);
    final hizli = t == null ? null : s.fastestWin;
    final is_ = hizli == null ? null : sinyalIs(l, hizli, p);
    final fark = t == null ? null : haftaFarki(context, p.lastWeekScore, t);
    final gereken = t == null ? puanIcinGereken(s) : const <ScoreFactor>[];

    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: Kart(
        dokun: () => skorAc(context),
        etiket: context.m('Puan', 'Score'),
        ic: const EdgeInsets.fromLTRB(18, 16, 18, 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                if (t != null) ...[
                  SayanSayi(
                    t.toDouble(),
                    bicim: (v) => '${v.round()}',
                    stil: dar(76, k: 850, g: 66, sat: .9),
                    sure: Hareket.uzun,
                  ),
                  const SizedBox(width: 14),
                ],
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          t == null
                              ? context.m(
                                  'Puanın çıkmak üzere',
                                  'Your score is almost ready',
                                )
                              : context.m(
                                  'Puanın: ${seviyeAdi(l, s.tier!)}',
                                  'Your score: {0}',
                                  [seviyeAdi(l, s.tier!)],
                                ),
                          style: baslik(21),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          t == null
                              ? context.m(
                                  'Şunları gir, hemen hesaplansın',
                                  'Log these and it shows up right away',
                                )
                              : fark ??
                                    context.m(
                                      'Gelecek hafta kıyaslamaya başlarız',
                                      'Next week it gets something to compare with',
                                    ),
                          style: ince(),
                        ),
                      ],
                    ),
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.only(bottom: 6),
                  child: Simge(Cizim.ileri, boy: 20, renk: Renk.sonuk),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Canlan(
              yap: (_, a) => RepaintBoundary(
                child: CustomPaint(
                  size: const Size(double.infinity, 42),
                  painter: PuanCetveli(a: a, puan: t, gecen: p.lastWeekScore),
                ),
              ),
            ),
            const SizedBox(height: 6),
            if (t == null)
              for (final f in gereken)
                Satir(
                  ad: sinyalIs(l, s.factor(f), p) ?? sinyalAdi(l, f),
                  cizgi: true,
                  enAz: 54,
                  ok: true,
                  dokun: () => sinyalYap(context, s.factor(f)),
                )
            else if (hizli != null && is_ != null)
              Satir(
                ad: is_,
                alt: context.m(
                  'Puanını en çok bu yükseltir',
                  'This lifts your score the most',
                ),
                cizgi: true,
                son: Text(
                  context.sayi('+${sinyalKazanci(s, hizli)}'),
                  style: dar(26, renk: Renk.lila),
                ),
                dokun: () => sinyalYap(context, hizli),
              ),
          ],
        ),
      ),
    );
  }
}

/// 0-100 cetveli: uzun çentikler seviye sınırları, mor işaret bugün,
/// kemik ok geçen hafta.
class PuanCetveli extends CustomPainter {
  final Animation<double> a;
  final int? puan, gecen;
  final double punto;
  PuanCetveli({
    required this.a,
    required this.puan,
    required this.gecen,
    this.punto = 12.5,
  }) : super(repaint: a);

  static const _sinir = [0, 40, 60, 75, 90, 100];

  @override
  void paint(Canvas c, Size s) {
    double x(num v) => 1 + (s.width - 2) * v / 100;
    final v = (puan ?? 0) * a.value;
    for (var i = 0; i <= 100; i += 2) {
      if (_sinir.any((k) => (k - i).abs() == 1)) continue;
      c.drawRect(
        Rect.fromLTWH(x(i) - .8, 9, 1.6, 9),
        Paint()
          ..color = Renk.kemik.withValues(
            alpha: puan != null && i <= v ? .95 : .24,
          ),
      );
    }
    for (final i in _sinir) {
      c.drawRect(
        Rect.fromLTWH(x(i) - 1, 3, 2, 18),
        Paint()
          ..color = Renk.kemik.withValues(
            alpha: puan != null && i <= v ? 1 : .42,
          ),
      );
      tuvalYaz(
        c,
        '$i',
        // 90 ile 100 dar ekranda birbirine değmesin.
        i == 90 ? x(i) + 3 : x(i),
        36,
        yazi(punto, k: 580, renk: Renk.sonuk),
        hiza: i == 0 ? 0 : (i >= 90 ? 2 : 1),
      );
    }
    if (puan == null) return;
    if (gecen != null && (gecen! - puan!).abs() > 1) {
      final g = x(gecen!);
      c.drawPath(
        Path()
          ..moveTo(g, 7)
          ..lineTo(g - 4.5, 0)
          ..lineTo(g + 4.5, 0)
          ..close(),
        Paint()..color = Renk.sonuk,
      );
    }
    c.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(x(v) - 2, 0, 4, 24),
        const Radius.circular(2),
      ),
      Paint()..color = const Color(0xFF8B52F6),
    );
  }

  @override
  bool shouldRepaint(PuanCetveli e) =>
      e.puan != puan || e.gecen != gecen || e.a != a;
}

// ── Son ölçümler ───────────────────────────────────────────────────────

/// Kapı pervazındaki çizgiler gibi: direğin üstünde son beş ölçüm.
class SonOlcumler extends StatelessWidget {
  const SonOlcumler({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.watch<AppProvider>();
    BoyaResim.yukle();
    final l = p.heightRecords;
    if (l.isEmpty) return const SizedBox.shrink();
    final son = l.length > 5 ? l.sublist(l.length - 5) : l;
    final u = p.units;
    String deger(double cm) => u.imperialHeight
        ? u.formatHeight(cm)
        : u.formatHeight(cm).split(' ')[0];
    String fark(HeightRecord r) {
      final i = l.indexOf(r);
      if (i == 0) return '';
      final d = r.height - l[i - 1].height;
      final s = u.formatHeightAmount(d.abs()).split(' ').first;
      return '${d < -.049 ? '−' : '+'}$s';
    }

    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: Kart(
        dokun: () => sekmeyeGit(context, 1),
        etiket: context.m('Son ölçümler', 'Latest readings'),
        ic: const EdgeInsets.fromLTRB(0, 18, 0, 6),
        kirp: true,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(18, 0, 14, 0),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      context.m('Son ölçümler', 'Latest readings'),
                      style: baslik(22),
                    ),
                  ),
                  const Simge(Cizim.ileri, boy: 20, renk: Renk.sonuk),
                ],
              ),
            ),
            const SizedBox(height: 4),
            Canlan(
              yap: (_, a) => RepaintBoundary(
                child: CustomPaint(
                  size: Size(
                    double.infinity,
                    math.max(150, 88.0 + 28 * son.length),
                  ),
                  painter: _SonBoya(
                    a: a,
                    boy: [for (final r in son) r.height],
                    tarih: [
                      for (final r in son)
                        gunAy(
                          context,
                          DateTime.tryParse(r.date) ?? DateTime.now(),
                        ),
                    ],
                    deger: [for (final r in son) deger(r.height)],
                    fark: [for (final r in son) fark(r)],
                    inc: u.imperialHeight,
                    bos: l.length == 1
                        ? context.m(
                            'Sıradaki çizgin buraya gelecek',
                            'Your next line goes here',
                          )
                        : null,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SonBoya extends CustomPainter {
  final Animation<double> a;
  final List<double> boy;
  final List<String> tarih, deger, fark;
  final bool inc;
  final String? bos;
  _SonBoya({
    required this.a,
    required this.boy,
    required this.tarih,
    required this.deger,
    required this.fark,
    required this.inc,
    required this.bos,
  }) : super(repaint: Listenable.merge([a, BoyaResim.degisti]));

  @override
  void paint(Canvas c, Size s) {
    final birim = inc ? 2.54 : 1.0;
    final enAz = boy.reduce(math.min), enCok = boy.reduce(math.max);
    final px = math.min(52.0, (s.height - 62) / math.max(.1, enCok - enAz));
    final alt = bos != null ? s.height * .66 : s.height - 30;
    double y(double v) => alt - (v - enAz) * px;
    final t = a.value;

    // Direk yerden yükselir.
    final ust = s.height * (1 - yumusak(t, 0, .7));
    c.save();
    c.clipRect(Rect.fromLTRB(0, ust, s.width, s.height));
    c.drawRect(
      Rect.fromLTRB(17, 0, 60, s.height),
      Paint()
        ..color = const Color(0x73000000)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 7),
    );
    final direk = Rect.fromLTRB(24, 0, 70, s.height);
    direkCiz(c, direk, enAz + alt / px, px, bant: birim);
    // Çentikler gerçek ölçek: sığan en ince bölme.
    final bol = [
      .1,
      .5,
      1.0,
    ].firstWhere((b) => b * birim * px >= 4, orElse: () => 5.0);
    final ilk = ((enAz + (alt - s.height) / px) / (bol * birim)).ceil();
    final son = ((enAz + alt / px) / (bol * birim)).floor();
    for (var k = ilk; k <= son; k++) {
      final v = k * bol;
      final yy = y(v * birim);
      final tam = (v - v.roundToDouble()).abs() < .001;
      final yar = ((v * 2) - (v * 2).roundToDouble()).abs() < .001;
      final en = tam ? 20.0 : (yar ? 12.0 : 7.0);
      final mavi = (v + (tam ? -.01 : 0)).floor().isEven;
      c.drawRect(
        Rect.fromLTWH(70 - en, yy - .6, en, 1.2),
        Paint()
          ..color = (mavi ? Renk.kemik : const Color(0xFF1A2230)).withValues(
            alpha: .9,
          ),
      );
    }
    c.restore();

    final ye = aralikla([for (final b in boy) y(b)], 27, 16, s.height - 14);
    final n = boy.length;
    for (var i = 0; i < n; i++) {
      final g = yumusak(t, .35 + .45 * i / n, .6 + .4 * (i + 1) / n);
      final sonu = i == n - 1;
      final yy = y(boy[i]);
      final cizgi = Paint()
        ..color = sonu ? const Color(0xFF8B52F6) : Renk.kemik
        ..strokeWidth = 2.5;
      if (g > 0) c.drawLine(Offset(24, yy), Offset(24 + 60 * g, yy), cizgi);
      if (g > .9 && (ye[i] - yy).abs() > 1) {
        c.drawLine(Offset(84, yy), Offset(91, ye[i]), cizgi..strokeWidth = 1.6);
      }
      const r = Renk.kemik;
      final d = tuvalYaz(
        c,
        deger[i],
        s.width - 72,
        ye[i] + 7,
        dar(sonu ? 24 : 20, renk: r),
        hiza: 2,
      );
      tuvalYaz(
        c,
        tarih[i],
        96,
        ye[i] + 5,
        yazi(
          14.5,
          k: sonu ? 700 : 560,
          renk: sonu ? r : const Color(0xFFC9C6BF),
        ),
        enCok: math.max(40, d.left - 104),
      );
      if (fark[i].isNotEmpty) {
        tuvalYaz(
          c,
          fark[i],
          s.width - 20,
          ye[i] + 5,
          yazi(
            14,
            k: 600,
            renk: (sonu ? const Color(0xFFC7B4F8) : const Color(0xFFA6A8AC)),
          ),
          hiza: 2,
        );
      }
    }
    if (bos != null && t > .6) {
      final yy = y(boy.first) - 44;
      final p = Paint()
        ..color = Renk.sonuk
        ..strokeWidth = 2;
      for (var x = 74.0; x < 88; x += 6) {
        c.drawLine(Offset(x, yy), Offset(x + 3, yy), p);
      }
      tuvalYaz(
        c,
        bos!,
        96,
        yy + 5,
        yazi(14.5, k: 540, renk: Renk.sonuk),
        enCok: s.width - 110,
      );
    }
  }

  @override
  bool shouldRepaint(_SonBoya e) =>
      e.a != a || e.inc != inc || '${e.deger}' != '$deger' || e.bos != bos;
}
