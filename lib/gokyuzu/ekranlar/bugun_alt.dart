import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:provider/provider.dart';

import '../../l10n/app_localizations.dart';
import '../../models/routine.dart';
import '../../providers/app_provider.dart';
import '../../utils/date_locale.dart';
import '../../utils/localized_data.dart';
import '../../utils/saat.dart';
import '../depo.dart';
import '../eylem.dart';
import '../gun.dart';
import '../parcalar.dart';
import '../tema.dart';
import '../yollar.dart';
import 'bugun.dart';
import 'bugun_alt_cizim.dart';
import 'bugun_alt_gorev.dart';
import 'bugun_alt_puan.dart';
import 'bugun_alt_sessiz.dart';
import 'ilk_gun.dart';
import 'yapraklar.dart';
import 'ben_yazi.dart';

/// Bugün ekranında üçlü kartın altında kalan bölümler.
List<Widget> bugunAlt(BuildContext context) => const [
  BaslangicYolu(),
  _OlcumYeri(),
  GeceSahnesi(),
  BugununIsleri(),
  PuanKarti(),
  Gorevler(),
  SonOlcumler(),
  SessizSatirlar(),
];

// ── Başlangıç yolculuğu ────────────────────────────────────────────────

/// Deney sürerken sıradaki ölçüm deneyin ölçümüdür: haftalık kart o bitince
/// gelir, iki kart iki ayrı gün söylemez.
class _OlcumYeri extends StatelessWidget {
  const _OlcumYeri();
  @override
  Widget build(BuildContext context) {
    final p = context.watch<AppProvider>();
    return ListenableBuilder(
      listenable: Depo.i,
      builder: (_, _) =>
          ilkGunSuruyor(p) ? const SizedBox.shrink() : const SiradakiOlcum(),
    );
  }
}

/// Yeni kullanıcının üç adımı. Tur bitince yerini ilk günün deneyine bırakır;
/// deney son adım yapılmadan biterse geri gelir.
class BaslangicYolu extends StatelessWidget {
  const BaslangicYolu({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.watch<AppProvider>();
    BoyaResim.yukle();
    return ListenableBuilder(
      listenable: Depo.i,
      builder: (context, _) {
        final yol = p.journeyComplete
            ? const SizedBox.shrink()
            : _yol(context, p);
        return Depo.i.ilkGun.isEmpty ? yol : IlkGunKarti(bitince: yol);
      },
    );
  }

  Widget _yol(BuildContext context, AppProvider p) {
    final n = p.journeyProgress.clamp(0, 3);
    final adimlar = [
      (context.m('Bilgilerini girdin', 'You filled in your details'), null),
      (
        context.m('Uygulamayı gez', 'Take the tour'),
        context.m('Altı durak, bir dakika', 'Six stops, one minute'),
      ),
      (
        context.m('İlk işini tikle', 'Tick your first task'),
        context.m(
          'Aşağıdaki listeden birini bitir',
          'Finish one from the list below',
        ),
      ),
    ];
    return Kart(
      ic: const EdgeInsets.fromLTRB(18, 18, 18, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Expanded(
                child: Text(
                  context.m('Başlangıç', 'Getting started'),
                  style: baslik(22),
                ),
              ),
              Text('$n', style: dar(26)),
              Text(
                context.m(' / 3 adım', ' of 3 steps'),
                style: yazi(14, k: 560, renk: Renk.ikinci),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Canlan(
            yap: (_, a) => TweenAnimationBuilder<double>(
              tween: Tween(end: n.toDouble()),
              duration: Hareket.uzun,
              curve: Hareket.agir,
              builder: (_, v, _) => RepaintBoundary(
                child: Ayna(
                  child: CustomPaint(
                    size: const Size(double.infinity, 20),
                    painter: _YatayBoya(a, 3, v),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 6),
          for (var i = 0; i < 3; i++)
            Satir(
              ad: adimlar[i].$1,
              alt: i == n ? adimlar[i].$2 : null,
              adRenk: i < n ? Renk.sonuk : Renk.kemik,
              enAz: i == n ? 58 : 46,
              bas: Tik(acik: i < n, boy: 22),
              son: i == n && i == 1
                  ? IkinciDugme(
                      context.m('Başla', 'Start'),
                      dokun: () => context
                          .findAncestorWidgetOfExactType<BugunSayfa>()
                          ?.turAc(),
                    )
                  : null,
            ),
        ],
      ),
    );
  }
}

class _YatayBoya extends CustomPainter {
  final Animation<double> a;
  final int n;
  final double dolu;
  _YatayBoya(this.a, this.n, this.dolu)
    : super(repaint: Listenable.merge([a, BoyaResim.degisti]));
  @override
  void paint(Canvas c, Size s) {
    c.drawRRect(
      RRect.fromRectAndRadius(
        (Offset.zero & s).shift(const Offset(-3, 7)),
        const Radius.circular(4),
      ),
      Paint()
        ..color = const Color(0x59000000)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 5),
    );
    yatayDirek(c, Offset.zero & s, n, dolu * a.value);
  }

  @override
  bool shouldRepaint(_YatayBoya e) => e.n != n || e.dolu != dolu || e.a != a;
}

// ── Sıradaki ölçüm ─────────────────────────────────────────────────────

/// Haftalık ölçümün günü. Yedi günlük cetvelde bugün mor durur; gün gelince
/// kart kemik rengine döner.
class SiradakiOlcum extends StatelessWidget {
  const SiradakiOlcum({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.watch<AppProvider>();
    final son = p.heightRecords.lastOrNull;
    final sonGun = son == null ? null : DateTime.tryParse(son.date);
    if (sonGun == null || p.measureDue) {
      final n = p.daysSinceMeasurement;
      return Padding(
        padding: const EdgeInsets.fromLTRB(
          Olcu.kenar,
          Olcu.kartArasi,
          Olcu.kenar,
          0,
        ),
        child: Basilir(
          dokun: () => olcAc(context),
          etiket: context.m('Şimdi ölç', 'Measure now'),
          child: CustomPaint(
            painter: const YuzeyBoya(
              renkler: [
                Color(0xFFFBF6EC),
                Color(0xFFEBE2D2),
                Color(0xFFDDD3C0),
              ],
              duraklar: [0, .5, 1],
              isik: .9,
              altKoyu: .25,
            ),
            child: Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(18, 17, 14, 17),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          sonGun == null
                              ? context.m(
                                  'İlk ölçümünü yap',
                                  'Take your first reading',
                                )
                              : context.m(
                                  'Ölçüm günün geldi',
                                  'Time to measure',
                                ),
                          style: baslik(24, renk: Renk.murekkep),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          sonGun == null
                              ? context.m(
                                  'Sabah kalkınca, duvarda',
                                  'In the morning, against a wall',
                                )
                              : context.m(
                                  '$n gün önce ${bagla(p.formatHeight(son!.height))} yazdın',
                                  'You were {0} {1} days ago',
                                  [bagla(p.formatHeight(son.height)), n],
                                ),
                          style: ince(15, const Color(0xFF4B515B)),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  IkinciDugme(
                    context.m('Şimdi ölç', 'Measure'),
                    yuk: 48,
                    punto: 15,
                    kose: Olcu.dugmeKose,
                    yuz: const Color(0xFF1F2733),
                    dokun: () => olcAc(context),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }
    final hedef = DateTime(sonGun.year, sonGun.month, sonGun.day + 7);
    final n = DateTime.now();
    final gecen = DateTime(
      n.year,
      n.month,
      n.day,
    ).difference(DateTime(sonGun.year, sonGun.month, sonGun.day));
    final gun = (gecen.inHours / 24).round().clamp(0, 7);
    return Kart(
      ic: const EdgeInsetsDirectional.fromSTEB(18, 17, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      gunAyHafta(context, hedef).ilkBuyuk(context),
                      style: baslik(22),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      context.m(
                        'Sıradaki sabah ölçümün',
                        'Your next morning reading',
                      ),
                      style: ince(),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              IkinciDugme(
                context.m('Şimdi ölç', 'Measure now'),
                dokun: () => olcAc(context),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Semantics(
            label: context.m('${7 - gun} gün kaldı', '{0} days left', [
              7 - gun,
            ]),
            child: CustomPaint(
              size: const Size(double.infinity, 40),
              painter: _HaftaBoya(
                gun,
                [
                  for (var i = 0; i <= 7; i++)
                    DateFormat.E(dateLocaleOf(context)).format(
                      DateTime(sonGun.year, sonGun.month, sonGun.day + i),
                    ),
                ],
                MediaQuery.textScalerOf(context).scale(12).clamp(12, 14),
                Ayna.ters(context),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Son ölçümden sıradakine yedi gün; her çentik bir gün.
class _HaftaBoya extends CustomPainter {
  final int gun;
  final List<String> ad;
  final double punto;
  final bool ters;
  const _HaftaBoya(this.gun, this.ad, this.punto, this.ters);
  @override
  void paint(Canvas c, Size s) {
    const pay = 11.0;
    double x(int i) => pay + (s.width - 2 * pay) * (ters ? 7 - i : i) / 7;
    c.drawRect(
      Rect.fromPoints(Offset(x(0), 7.2), Offset(x(7), 8.8)),
      Paint()..color = Renk.kemik.withValues(alpha: .2),
    );
    c.drawRect(
      Rect.fromPoints(Offset(x(0), 7.2), Offset(x(gun), 8.8)),
      Paint()..color = Renk.kemik,
    );
    for (var i = 0; i <= 7; i++) {
      final uc = i == 0 || i == 7;
      final b = i == gun;
      c.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(
            center: Offset(x(i), 8),
            width: b ? 3.4 : 2,
            height: b ? 16 : (uc ? 16 : 9),
          ),
          const Radius.circular(1),
        ),
        Paint()
          ..color = b
              ? Renk.mor2
              : Renk.kemik.withValues(alpha: i < gun || uc ? 1 : .42),
      );
      tuvalYaz(
        c,
        ad[i],
        x(i),
        33,
        yazi(
          punto,
          k: b || uc ? 680 : 540,
          renk: b || uc ? Renk.kemik : Renk.sonuk,
        ),
        hiza: 1,
      );
    }
  }

  @override
  bool shouldRepaint(_HaftaBoya e) =>
      e.gun != gun || e.punto != punto || e.ad.first != ad.first;
}

// ── Gece ───────────────────────────────────────────────────────────────

/// Gece göğünün önünde uykuda geri gelen boy.
class GeceSahnesi extends StatelessWidget {
  const GeceSahnesi({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.watch<AppProvider>();
    final g = gunOku(p);
    final uyku = p.todaySleep;
    final girildi = uyku > 0;
    final hedef = p.dailyTargets?.sleepH ?? 8;
    final saat = girildi ? uyku : hedef;
    final kazanc = geceKazanci(g, saat);
    final kalkis = (g.yatis + (saat * 60).round()) % 1440;
    final az = kazanc < .05;
    final buyuk = p.useImperial
        ? p.formatHeight
        : (double cm) => p.formatHeight(cm).split(' ').first;

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        Olcu.kenar,
        Olcu.kartArasi,
        Olcu.kenar,
        0,
      ),
      child: Basilir(
        dokun: () => uykuYapragi(context),
        etiket: context.m('Dün gecenin uykusu', 'Last night\'s sleep'),
        gomul: 1,
        child: CustomPaint(
          foregroundPainter: const YuzeyBoya(
            renkler: [Color(0x00000000), Color(0x00000000)],
            duraklar: null,
            isik: .22,
            golge: 0,
            altKoyu: .3,
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(Olcu.kartKose),
            child: Stack(
              children: [
                Positioned.fill(
                  child: LayoutBuilder(
                    builder: (_, k) => OverflowBox(
                      alignment: const Alignment(0, -.62),
                      maxHeight: double.infinity,
                      child: Image.asset(
                        'assets/gokyuzu/gok-gece.webp',
                        width: k.maxWidth,
                        fit: BoxFit.fitWidth,
                        cacheWidth: 900,
                        excludeFromSemantics: true,
                      ),
                    ),
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(18, 18, 18, 0),
                      child: Text(
                        !girildi
                            ? context.m(
                                'Dün gece kaç saat uyudun?',
                                'How long did you sleep?',
                              )
                            : az
                            ? context.m(
                                'Dün gece çok az uyudun',
                                'You barely slept last night',
                              )
                            : context.m(
                                'Dün gece ${bagla(p.formatHeightAmount(kazanc))} geri aldın',
                                'You got {0} back last night',
                                [bagla(p.formatHeightAmount(kazanc))],
                              ),
                        style: baslik(22),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(18, 4, 18, 0),
                      child: Text(
                        !girildi
                            ? context.m(
                                '${bagla(sureYaz(context, hedef))} uyursan ${bagla(p.formatHeightAmount(kazanc))} geri gelir',
                                '{0} of sleep gives {1} back',
                                [
                                  bagla(sureYaz(context, hedef)),
                                  bagla(p.formatHeightAmount(kazanc)),
                                ],
                              )
                            : uyku >= hedef - .25
                            ? context.m(
                                '${bagla(sureYaz(context, uyku))} uyudun, sana yeten bu',
                                '{0} of sleep, enough for you',
                                [bagla(sureYaz(context, uyku))],
                              )
                            : context.m(
                                '${bagla(sureYaz(context, uyku))} uyudun, ihtiyacın ${bagla(sureYaz(context, hedef))}',
                                '{0} of sleep, you need {1}',
                                [
                                  bagla(sureYaz(context, uyku)),
                                  bagla(sureYaz(context, hedef)),
                                ],
                              ),
                        style: ince(15, const Color(0xFFC4C6D0)),
                      ),
                    ),
                    Canlan(
                      key: ValueKey(girildi),
                      sure: const Duration(milliseconds: 1100),
                      yap: (_, a) => RepaintBoundary(
                        child: CustomPaint(
                          size: const Size(double.infinity, 118),
                          painter: _GeceBoya(
                            a: a,
                            gun: g,
                            saat: saat,
                            kesin: girildi,
                            bas: girildi ? buyuk(g.sabah - kazanc) : null,
                            son: girildi ? buyuk(g.sabah) : null,
                            yatis: saatGoster(g.yatis),
                            kalkis: saatGoster(kalkis),
                          ),
                        ),
                      ),
                    ),
                    if (!girildi)
                      Padding(
                        padding: const EdgeInsets.fromLTRB(18, 2, 18, 18),
                        child: IkinciDugme(
                          context.m('Uykunu yaz', 'Log your sleep'),
                          genis: true,
                          yuk: 48,
                          punto: 16,
                          kose: Olcu.dugmeKose,
                          yuz: const Color(0xFF2B3244),
                          dokun: () => uykuYapragi(context),
                        ),
                      )
                    else
                      const SizedBox(height: 8),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _GeceBoya extends CustomPainter {
  final Animation<double> a;
  final Gun gun;
  final double saat;
  final bool kesin;
  final String? bas, son;
  final String yatis, kalkis;
  _GeceBoya({
    required this.a,
    required this.gun,
    required this.saat,
    required this.kesin,
    required this.bas,
    required this.son,
    required this.yatis,
    required this.kalkis,
  }) : super(repaint: a);

  @override
  void paint(Canvas c, Size s) {
    final dk = math.max(1.0, saat * 60);
    final uyanik = ((gun.yatis - gun.kalkis) % 1440).toDouble();
    final dip = gun.sabah - gun.kayip;
    final kazanc = math.max(.001, geceKazanci(gun, saat));
    const sol = 28.0;
    final en = s.width - 2 * sol;
    double x(double d) => sol + en * d / dk;
    double y(double d) {
      final o = (gun.boy(math.min(1440, uyanik + d)) - dip) / kazanc;
      return 82 - 46 * o.clamp(0.0, 1.0);
    }

    // Eksende her çentik bir saat.
    final ilk = (60 - gun.yatis % 60) % 60;
    for (var d = ilk.toDouble(); d <= dk; d += 60) {
      c.drawRect(
        Rect.fromLTWH(x(d) - .6, 90, 1.2, 6),
        Paint()..color = Renk.kemik.withValues(alpha: .34),
      );
    }

    final t = a.value;
    final yol = Path()..moveTo(x(0), y(0));
    for (var d = 5.0; d < dk; d += 5) {
      yol.lineTo(x(d), y(d));
    }
    yol.lineTo(x(dk), y(dk));
    final olcum = yol.computeMetrics().first;
    final kalem = Paint()
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = kesin ? 4 : 3;
    if (kesin) {
      final p = olcum.extractPath(0, olcum.length * t);
      c.drawPath(
        p.shift(const Offset(-4, 8)),
        kalem
          ..color = const Color(0x66000000)
          ..strokeWidth = 6,
      );
      c.drawPath(
        p,
        kalem
          ..color = Renk.kemik
          ..strokeWidth = 4,
      );
    } else {
      kalem.color = Renk.kemik.withValues(alpha: .55);
      for (var u = 0.0; u < olcum.length * t; u += 11) {
        c.drawPath(
          olcum.extractPath(u, math.min(u + 4, olcum.length * t)),
          kalem,
        );
      }
    }

    void uc(double d, String? boy, String saat, bool sonu, double g) {
      if (g <= 0) return;
      final m = Offset(x(d), y(d));
      c.drawCircle(
        m,
        6,
        Paint()
          ..color = (sonu && kesin ? Renk.mor2 : Renk.zemin).withValues(
            alpha: g,
          ),
      );
      c.drawCircle(
        m,
        6,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.6
          ..color = Renk.kemik.withValues(alpha: kesin ? g : g * .7),
      );
      final dx = m.dx + (sonu ? 6 : -8);
      if (boy != null) {
        tuvalYaz(
          c,
          boy,
          dx,
          m.dy - 13,
          dar(24, renk: Renk.kemik.withValues(alpha: g)),
          hiza: sonu ? 2 : 0,
        );
      }
      tuvalYaz(
        c,
        saat,
        dx,
        110,
        yazi(12.5, k: 600, renk: const Color(0xFFC4C6D0)),
        hiza: sonu ? 2 : 0,
      );
    }

    uc(0, bas, yatis, false, 1);
    uc(dk, son, kalkis, true, yumusak(t, .8, 1));
  }

  @override
  bool shouldRepaint(_GeceBoya e) =>
      e.a != a ||
      e.gun != gun ||
      e.saat != saat ||
      e.kesin != kesin ||
      e.son != son ||
      e.bas != bas;
}

// ── Bugünün işleri ─────────────────────────────────────────────────────

/// Günün bütün işleri tek yatay direkte: her iş bir bant boya. Altında dört
/// alışkanlık.
class BugununIsleri extends StatelessWidget {
  const BugununIsleri({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.watch<AppProvider>();
    BoyaResim.yukle();
    final isler = p.todayRoutines;
    if (isler.isEmpty) return const SizedBox.shrink();
    final biten = isler.where((r) => r.completed).length;
    final kalan = isler.length - biten;
    final yok = p.daysAway;
    final seri = p.streak;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        BolumBasi(
          context.m('Bugünün işleri', 'Today\'s tasks'),
          alt: kalan == 0
              ? context.m('${isler.length} işin hepsi bitti', 'All {0} done', [
                  isler.length,
                ])
              : yok >= 2 && biten == 0
              ? context.m(
                  '$yok gündür yoktun, buradan devam et',
                  'You were away {0} days, pick up here',
                  [yok],
                )
              : biten == 0
              ? context.m('Bugün ${isler.length} iş var', '{0} to do today', [
                  isler.length,
                ])
              : context.m(
                  '${isler.length} işten $biten\'${iyelikEki(biten)} bitti',
                  '{0} of {1} done',
                  [biten, isler.length],
                ),
          eylem: context.m('Hepsi', 'See all'),
          dokun: () => sekmeyeGit(context, 2, plan: 0),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(Olcu.kenar, 14, Olcu.kenar, 4),
          child: Canlan(
            yap: (_, a) => TweenAnimationBuilder<double>(
              tween: Tween(end: biten.toDouble()),
              duration: const Duration(milliseconds: 760),
              curve: Hareket.agir,
              builder: (_, v, _) => RepaintBoundary(
                child: Ayna(
                  child: CustomPaint(
                    size: const Size(double.infinity, 28),
                    painter: _YatayBoya(a, isler.length, v),
                  ),
                ),
              ),
            ),
          ),
        ),
        Kart(
          ic: const EdgeInsetsDirectional.fromSTEB(4, 4, 16, 4),
          child: Column(
            children: [
              for (final (i, r) in bugunAliskanliklar(p).indexed)
                _IsSatiri(r, cizgi: i > 0),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: Olcu.kenar),
          child: Satir(
            ad: kalan == 0
                ? context.m(
                    'Bugünün bandı direğe boyandı',
                    'Today is painted on your pole',
                  )
                : context.m(
                    'Hepsi bitince serin ${seri + 1} gün olur',
                    'Finish them all for a {0} day streak',
                    [seri + 1],
                  ),
            alt: p.bestStreak > seri
                ? context.m(
                    'En uzun serin ${p.bestStreak} gün',
                    'Your longest is {0} days',
                    [p.bestStreak],
                  )
                : null,
            ok: true,
            dokun: () => seriAc(context),
          ),
        ),
      ],
    );
  }
}

/// Bir alışkanlık: solda tik, ortada adı ve bugünkü gerçek hâli.
class _IsSatiri extends StatelessWidget {
  final Routine r;
  final bool cizgi;
  const _IsSatiri(this.r, {required this.cizgi});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final p = context.watch<AppProvider>();
    final ad = r.id.startsWith('custom_')
        ? r.title
        : localizedRoutine(l, r.id)['title']!;
    final (String alt, VoidCallback ac) = switch (r.id) {
      'water' => (_su(context, p, r.completed), () => suYapragi(context)),
      'protein' => (_protein(context, p), () => ogunYapragi(context)),
      'quality_sleep' => (
        p.todaySleep > 0
            ? context.m(
                'Dün gece ${bagla(sureYaz(context, p.todaySleep))}',
                '{0} last night',
                [bagla(sureYaz(context, p.todaySleep))],
              )
            : context.m('Dün gece yazılmadı', 'Last night is not logged'),
        () => uykuYapragi(context),
      ),
      'posture_check' => (_durus(context, p), () => durusAc(context)),
      _ => (r.duration, () => sekmeyeGit(context, 2, plan: 0)),
    };
    final bitti = r.completed;
    return DecoratedBox(
      decoration: cizgi
          ? const BoxDecoration(
              border: Border(top: BorderSide(color: Color(0x12FFECD6))),
            )
          : const BoxDecoration(),
      child: Row(
        children: [
          Basilir(
            dokun: () => isaretle(context, r.id),
            titre: false,
            secili: bitti,
            etiket: ad,
            child: SizedBox(
              width: 54,
              height: 64,
              child: Center(child: Tik(acik: bitti)),
            ),
          ),
          Expanded(
            child: Basilir(
              dokun: ac,
              gomul: 1,
              child: TweenAnimationBuilder<double>(
                tween: Tween(end: bitti ? 1 : 0),
                duration: Hareket.uzun,
                curve: Hareket.agir,
                builder: (_, v, _) => ConstrainedBox(
                  constraints: const BoxConstraints(minHeight: 64),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CustomPaint(
                                foregroundPainter: _UstuCizgi(v),
                                child: Text(
                                  context.sayi(ad),
                                  style: yazi(
                                    16,
                                    k: 580,
                                    sat: 1.22,
                                    renk: Color.lerp(
                                      Renk.kemik,
                                      Renk.sonuk,
                                      v,
                                    )!,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                context.sayi(alt),
                                style: ince(
                                  14,
                                  Color.lerp(Renk.ikinci, Renk.sonuk, v)!,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Simge(Cizim.ileri, boy: 19, renk: Renk.sonuk),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  static String _su(BuildContext context, AppProvider p, bool bitti) {
    final u = p.units;
    final kalan = p.waterGoal - p.todayWater;
    // Elle tiklenen iş bitmiştir; altında yalnız yazılan miktar durur.
    if (bitti && p.todayWater <= 0) {
      return context.m('Bugün içtin', 'Done for today');
    }
    if (bitti || kalan <= .003) {
      return context.m(
        '${bagla(u.formatWater(p.todayWater))} içtin',
        '{0} so far',
        [bagla(u.formatWater(p.todayWater))],
      );
    }
    final gec = DateTime.now().hour >= 18 && p.todayWater / p.waterGoal < .6;
    return gec
        ? context.m(
            'Geride kaldın, ${bagla(u.formatWater(kalan))} daha iç',
            'Running behind, {0} to go',
            [bagla(u.formatWater(kalan))],
          )
        : context.m('${bagla(u.formatWater(kalan))} kaldı', '{0} to go', [
            bagla(u.formatWater(kalan)),
          ]);
  }

  static String _protein(BuildContext context, AppProvider p) {
    final m = bugunMenu(context, p);
    final y = yenenProtein(p, m).round();
    final h = hedefOku(p).proteinG;
    return y >= h
        ? context.m('$y\u00A0g aldın', '{0}\u00A0g so far', [y])
        : y == 0
        ? context.m('Bugün $h\u00A0g al', '{0}\u00A0g today', [h])
        : context.m('$y\u00A0g aldın, $h\u00A0g hedefin', '{0} of {1}\u00A0g', [
            y,
            h,
          ]);
  }

  static String _durus(BuildContext context, AppProvider p) {
    final s = p.postureAnalyses.lastOrNull;
    final t = DateTime.tryParse('${s?['date']}');
    if (s == null || t == null) {
      return context.m(
        'Sırtını duvara daya, bir dakika',
        'Back against the wall, one minute',
      );
    }
    final n = kacGunOnce(context, t);
    return context.m(
      'Son kontrolün ${n.toLowerCase()}, ${s['totalScore']} puan',
      'Last check {0}, {1} points',
      [kucukBas(n), s['totalScore']],
    );
  }
}

/// Bitince adın üstünden soldan sağa geçen çizgi.
class _UstuCizgi extends CustomPainter {
  final double v;
  const _UstuCizgi(this.v);
  @override
  void paint(Canvas c, Size s) {
    if (v <= 0) return;
    c.drawRect(
      Rect.fromLTWH(0, s.height * .54, s.width * v, 1.4),
      Paint()..color = Renk.sonuk,
    );
  }

  @override
  bool shouldRepaint(_UstuCizgi e) => e.v != v;
}
