import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../l10n/app_localizations.dart';
import '../../providers/app_provider.dart';
import '../../utils/betaller_score.dart';
import '../../utils/daily_plan.dart' show weekKey;
import '../kilit.dart';
import '../parcalar.dart';
import '../tema.dart';
import 'bugun_alt_cizim.dart';
import 'bugun_alt_puan.dart' show PuanCetveli;
import 'skor_sinyal.dart';

export 'skor_seri.dart';

/// Puan sayfası: haftanın sayısı, geçmişi ve onu oluşturan dokuz sinyal.
class SkorEkrani extends StatelessWidget {
  const SkorEkrani({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final p = context.watch<AppProvider>();
    final s = p.betallerScore;
    if (s == null) {
      return AltSayfa(
        ad: context.m('Puanın', 'Your score'),
        dilimler: const [],
      );
    }
    final t = s.total;
    puaniKaydet(p, t);
    final acik = acikMi(context, Ozellik.skorAyrintisi);
    final hizli = t == null ? null : s.fastestWin;
    // En çok kazandıracak olan üstte; sayılmayan ve eksik olan sonda.
    final sirali = [...s.factors]
      ..sort((a, b) {
        double k(FactorResult f) => !f.counted
            ? -2
            : f.score == null
            ? -1
            : (100 - f.score!) * f.weight.toDouble();
        final d = k(b).compareTo(k(a));
        return d != 0 ? d : b.weight.compareTo(a.weight);
      });

    return AltSayfa(
      ad: context.m('Puanın', 'Your score'),
      gorsel: 'assets/gokyuzu/ufuk-pota.webp',
      // Puan yokken pota tek başına durur; istenenler ufkun altındadır.
      ufukAlti: t == null ? const SizedBox(height: 210) : _Bas(s: s, toplam: t),
      dilimler: [
        if (t == null) dilim(_Bos(s)),
        if (hizli != null) dilim(_EnHizli(s: s, r: hizli)),
        if (t != null) dilim(_Haftalar(simdi: t)),
        dilim(
          BolumBasi(
            context.m('Neler sayılıyor', 'What counts'),
            alt: context.m(
              'Uzun cetvel puanı daha çok etkiler',
              'A longer ruler moves your score more',
            ),
          ),
        ),
        dilim(const SizedBox(height: 6)),
        SliverList.builder(
          itemCount: sirali.length,
          itemBuilder: (context, i) => _Sinyal(
            s: s,
            r: sirali[i],
            acik: acik || sirali[i].factor == hizli?.factor,
          ),
        ),
        if (!acik)
          dilim(
            Padding(
              padding: const EdgeInsets.fromLTRB(Olcu.kenar, 14, Olcu.kenar, 0),
              child: IkinciDugme(
                context.m(
                  '${sirali.length} sinyalin hepsini gör',
                  'See all {0} signals',
                  [sirali.length],
                ),
                genis: true,
                yuk: 54,
                punto: 16,
                kose: Olcu.dugmeKose,
                dokun: () => kapidanGec(context, Ozellik.skorAyrintisi),
              ),
            ),
          )
        else if (s.signalsWithData < s.signalsCounted)
          dilim(
            Padding(
              padding: const EdgeInsets.fromLTRB(Olcu.kenar, 20, Olcu.kenar, 0),
              child: Text(
                context.sayi(l.anCoverage(s.signalsWithData, s.signalsCounted)),
                style: ince(14, Renk.sonuk),
              ),
            ),
          ),
      ],
    );
  }
}

/// Dev sayı, seviye ve 0-100 cetveli.
class _Bas extends StatelessWidget {
  final BetallerScore s;
  final int toplam;
  const _Bas({required this.s, required this.toplam});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final p = context.watch<AppProvider>();
    final ust = BetallerScore.nextTierAt(toplam);
    final fark = haftaFarki(context, p.lastWeekScore, toplam);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Canlan(
          sure: const Duration(milliseconds: 1000),
          yap: (_, a) => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  AnimatedBuilder(
                    animation: a,
                    builder: (_, _) => Text(
                      '${(toplam * a.value).round()}',
                      textScaler: TextScaler.noScaling,
                      style: dar(172, k: 850, g: 64, sat: .92),
                    ),
                  ),
                  const SizedBox(width: 18),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 18),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            context.sayi(seviyeAdi(l, s.tier!)),
                            style: baslik(28),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            fark ??
                                context.m(
                                  'Gelecek hafta kıyaslamaya başlarız',
                                  'Comparison starts next week',
                                ),
                            style: yazi(15, k: 560, sat: 1.3),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              RepaintBoundary(
                child: CustomPaint(
                  size: const Size(double.infinity, 42),
                  painter: PuanCetveli(
                    a: a,
                    puan: toplam,
                    gecen: p.lastWeekScore,
                    punto: 13,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Text(
          context.sayi(
            ust == null
                ? l.anTopTier
                : l.anNextTier(
                    ust - toplam,
                    seviyeAdi(l, BetallerScore.tierFor(ust)),
                  ),
          ),
          style: yazi(16, k: 600, sat: 1.3),
        ),
      ],
    );
  }
}

/// Puan henüz çıkmadıysa: girilince çıkacak en az sayıda kayıt.
class _Bos extends StatelessWidget {
  final BetallerScore s;
  const _Bos(this.s);
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final p = context.watch<AppProvider>();
    final g = puanIcinGereken(s);
    return Padding(
      padding: const EdgeInsets.fromLTRB(Olcu.kenar, 22, Olcu.kenar, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            g.length <= 1
                ? context.m(
                    'Bunu girince puanın çıkar.',
                    'Log this and your score shows up.',
                  )
                : context.m(
                    'Şu ${g.length == 2 ? 'ikisini' : 'üçünü'} girince puanın çıkar.',
                    g.length == 2
                        ? 'Log these two and your score shows up.'
                        : 'Log these three and your score shows up.',
                  ),
            style: baslik(24),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 42,
            child: CustomPaint(
              painter: PuanCetveli(
                a: kAlwaysCompleteAnimation,
                puan: null,
                gecen: null,
                punto: 14,
              ),
            ),
          ),
          const SizedBox(height: 26),
          for (final (i, f) in g.indexed)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: i == 0
                  ? AnaDugme(
                      sinyalIs(l, s.factor(f), p) ?? sinyalAdi(l, f),
                      dokun: () => sinyalYap(context, s.factor(f)),
                    )
                  : IkinciDugme(
                      sinyalIs(l, s.factor(f), p) ?? sinyalAdi(l, f),
                      genis: true,
                      yuk: 56,
                      punto: 17,
                      kose: Olcu.dugmeKose,
                      dokun: () => sinyalYap(context, s.factor(f)),
                    ),
            ),
        ],
      ),
    );
  }
}

/// En çok kazandıracak sinyal ve sayfanın ana eylemi.
class _EnHizli extends StatelessWidget {
  final BetallerScore s;
  final FactorResult r;
  const _EnHizli({required this.s, required this.r});
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final p = context.watch<AppProvider>();
    final is_ = sinyalIs(l, r, p);
    return Kart(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.m(
                        'En çok ${sinyalAdi(l, r.factor).toLowerCase()} kazandırır',
                        '{0} adds the most',
                        [sinyalAdi(l, r.factor)],
                      ),
                      style: baslik(22),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      context.sayi(sinyalNeden(context, l, r, p)),
                      style: ince(),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 14),
              Text(
                context.sayi('+${sinyalKazanci(s, r)}'),
                style: dar(46, renk: Renk.lila, sat: .95),
              ),
            ],
          ),
          if (is_ != null) ...[
            const SizedBox(height: 16),
            AnaDugme(
              is_,
              yuk: 52,
              punto: 17,
              dokun: () => sinyalYap(context, r),
            ),
          ],
        ],
      ),
    );
  }
}

/// Son sekiz haftanın puanı, kazık kazık.
class _Haftalar extends StatelessWidget {
  final int simdi;
  const _Haftalar({required this.simdi});
  @override
  Widget build(BuildContext context) {
    final p = context.watch<AppProvider>();
    final n = DateTime.now();
    final v = <int?>[
      for (var h = 7; h >= 1; h--)
        p.scoreHistory[weekKey(DateTime(n.year, n.month, n.day - 7 * h))],
      simdi,
    ];
    if (v.whereType<int>().length < 2) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        BolumBasi(context.m('Son 8 hafta', 'Last 8 weeks')),
        Padding(
          padding: const EdgeInsets.fromLTRB(Olcu.kenar, 10, Olcu.kenar, 0),
          child: Canlan(
            yap: (_, a) => RepaintBoundary(
              child: CustomPaint(
                size: const Size(double.infinity, 150),
                painter: _HaftaBoya(
                  a,
                  v,
                  context.m('bu hafta', 'this week'),
                  context.m('7 hafta önce', '7 weeks ago'),
                  Ayna.ters(context),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _HaftaBoya extends CustomPainter {
  final Animation<double> a;
  final List<int?> v;
  final String bu, eski;
  final bool ters;
  _HaftaBoya(this.a, this.v, this.bu, this.eski, this.ters) : super(repaint: a);
  @override
  void paint(Canvas c, Size s) {
    final alt = s.height - 22;
    const ust = 24.0;
    final d = v.whereType<int>();
    // Taban sıfır değil, en düşük puanın altındaki onluk: fark görünsün.
    final dip = math.max(0, (d.reduce(math.min) ~/ 10) * 10 - 10);
    final tavan = d.reduce(math.max);
    double y(num p) => alt - (alt - ust) * (p - dip) / math.max(1, tavan - dip);
    final ara = s.width / v.length;
    // Onluk çizgiler
    for (var p = dip; p <= tavan; p += 10) {
      c.drawRect(
        Rect.fromLTWH(0, y(p) - .5, s.width, 1),
        Paint()..color = Renk.kemik.withValues(alpha: p == dip ? .2 : .08),
      );
    }
    for (var i = 0; i < v.length; i++) {
      final p = v[i];
      final x = ara * ((ters ? v.length - 1 - i : i) + .5);
      final son = i == v.length - 1;
      if (p != null) {
        final g = yumusak(a.value, i * .07, i * .07 + .5);
        final yy = alt - (alt - y(p)) * g;
        c.drawRect(
          Rect.fromLTRB(x - 1.5, yy, x + 1.5, alt),
          Paint()
            ..color = son
                ? const Color(0xFF8B52F6)
                : Renk.kemik.withValues(alpha: .5),
        );
        c.drawRect(
          Rect.fromLTWH(x - 11, yy - 1.5, 22, 3),
          Paint()..color = son ? const Color(0xFF8B52F6) : Renk.kemik,
        );
        tuvalYaz(
          c,
          '$p',
          x,
          yy - 8,
          dar(
            son ? 24 : 19,
            renk: (son ? Renk.kemik : Renk.ikinci).withValues(alpha: g),
          ),
          hiza: 1,
        );
      } else {
        c.drawRect(
          Rect.fromLTWH(x - 5, alt - 2, 10, 2),
          Paint()..color = Renk.kemik.withValues(alpha: .35),
        );
      }
    }
    tuvalYaz(
      c,
      bu,
      ters ? 0 : s.width,
      s.height - 4,
      yazi(13, k: 620, renk: Renk.kemik),
      hiza: ters ? 0 : 2,
    );
    tuvalYaz(
      c,
      eski,
      ters ? s.width : 0,
      s.height - 4,
      yazi(13, k: 540, renk: Renk.sonuk),
      hiza: ters ? 2 : 0,
    );
  }

  @override
  bool shouldRepaint(_HaftaBoya e) => '${e.v}' != '$v' || e.a != a;
}

/// Bir sinyal: cetvelinin boyu ağırlığı, dolusu puana kattığı.
class _Sinyal extends StatelessWidget {
  final BetallerScore s;
  final FactorResult r;
  final bool acik;
  const _Sinyal({required this.s, required this.r, required this.acik});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final p = context.watch<AppProvider>();
    final is_ = acik ? sinyalIs(l, r, p) : null;
    final puan = r.score;
    final sonuk = !r.counted || puan == null;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: Olcu.kenar),
      child: Container(
        padding: const EdgeInsets.fromLTRB(0, 16, 0, 14),
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: Color(0x12FFECD6))),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Expanded(
                  child: Text(
                    context.sayi(sinyalAdi(l, r.factor)),
                    style: baslik(20),
                  ),
                ),
                if (!acik)
                  Text(
                    context.m('${r.weight} puanlık', 'worth {0}', [r.weight]),
                    style: yazi(14, k: 580, renk: Renk.ikinci),
                  )
                else if (!r.counted)
                  Text(
                    context.sayi(l.anNotCounted),
                    style: yazi(14, k: 580, renk: Renk.sonuk),
                  )
                else if (puan == null)
                  Text(
                    context.sayi(l.anNoData),
                    style: yazi(14, k: 580, renk: Renk.sonuk),
                  )
                else
                  // "7 / 10" her dilde soldan sağa okunur.
                  Row(
                    textDirection: TextDirection.ltr,
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text(
                        '${(puan * r.weight / 100).round()}',
                        style: dar(30),
                      ),
                      Text(
                        context.sayi(' / ${r.weight}'),
                        style: yazi(15, k: 580, renk: Renk.ikinci),
                      ),
                    ],
                  ),
              ],
            ),
            const SizedBox(height: 10),
            Canlan(
              sure: const Duration(milliseconds: 760),
              yap: (_, a) => RepaintBoundary(
                child: Ayna(
                  child: CustomPaint(
                    size: const Size(double.infinity, 18),
                    painter: _AgirlikBoya(
                      a,
                      r.weight,
                      acik && !sonuk
                          ? (puan * r.weight / 100).round() / r.weight
                          : 0,
                      r.counted,
                    ),
                  ),
                ),
              ),
            ),
            if (acik) ...[
              const SizedBox(height: 10),
              Text(context.sayi(sinyalNeden(context, l, r, p)), style: ince()),
              if (is_ != null && (puan ?? 0) < 100)
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: Basilir(
                    dokun: () => sinyalYap(context, r),
                    etiket: is_,
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(minHeight: 44),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Flexible(
                            child: Text(
                              context.sayi(is_),
                              style: yazi(15.5, k: 650, renk: Renk.lila),
                            ),
                          ),
                          const SizedBox(width: 4),
                          const Simge(
                            Cizim.ileri,
                            boy: 17,
                            kalin: 2.2,
                            renk: Renk.lila,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Her çentik bir puan: 20 puanlık sinyalin cetveli tam boy, 5 puanlığınki
/// dörtte biri.
class _AgirlikBoya extends CustomPainter {
  final Animation<double> a;
  final int agirlik;
  final double dolu;
  final bool sayilir;
  _AgirlikBoya(this.a, this.agirlik, this.dolu, this.sayilir)
    : super(repaint: a);
  @override
  void paint(Canvas c, Size s) {
    final bir = (s.width - 2) / 20;
    final d = agirlik * dolu * a.value;
    if (dolu > 0) {
      final r = Rect.fromLTWH(0, 6, d * bir + 1, 12);
      c.drawRect(
        r,
        Paint()
          ..shader = const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFFBF6EC), Renk.kemik, Color(0xFFC9BFAC)],
            stops: [0, .5, 1],
          ).createShader(r),
      );
    }
    c.drawRect(
      Rect.fromLTWH(0, 16.8, agirlik * bir + 2, 1.2),
      Paint()..color = Renk.kemik.withValues(alpha: sayilir ? .4 : .16),
    );
    for (var i = 0; i <= agirlik; i++) {
      final uc = i % 5 == 0;
      final icinde = i > 0 && i < d;
      c.drawRect(
        Rect.fromLTWH(i * bir, uc ? 2 : 9, 1.6, uc ? 16 : 9),
        Paint()
          ..color = icinde
              ? Renk.murekkep.withValues(alpha: .4)
              : Renk.kemik.withValues(alpha: sayilir ? (uc ? .7 : .34) : .2),
      );
    }
  }

  @override
  bool shouldRepaint(_AgirlikBoya e) =>
      e.a != a ||
      e.agirlik != agirlik ||
      e.dolu != dolu ||
      e.sayilir != sayilir;
}
