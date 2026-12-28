import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:provider/provider.dart';

import '../../l10n/app_localizations.dart';
import '../../providers/app_provider.dart';
import '../../utils/daily_targets.dart' show planKindLabel;
import '../../utils/date_locale.dart';
import '../../utils/localized_data.dart';
import '../../widgets/discipline_widgets.dart'
    show disciplineTierIndex, disciplineTierName, kDisciplineTiers;
import '../eylem.dart';
import '../gun.dart';
import '../parcalar.dart';
import '../tema.dart';
import 'bugun_alt_cizim.dart';

/// Seri sayfası: her tamamlanan gün direğe bir bant boya. Kademeler direğin
/// üstünde kendi gün yüksekliğinde durur.
class SeriEkrani extends StatelessWidget {
  const SeriEkrani({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final p = context.watch<AppProvider>();
    BoyaResim.yukle();
    final seri = p.streak;
    final i = disciplineTierIndex(seri);
    final sonraki = i + 1 < kDisciplineTiers.length
        ? kDisciplineTiers[i + 1]
        : null;
    final ileride = [
      if (i + 2 < kDisciplineTiers.length) ...kDisciplineTiers.sublist(i + 2),
    ];
    final simdi = disciplineTierName(l, kDisciplineTiers[i].key);

    return AltSayfa(
      ad: context.m('Serin', 'Your streak'),
      gorsel: 'assets/gokyuzu/levha-ikindi.webp',
      ufukAlti: _Direk(seri: seri, enUzun: p.bestStreak),
      dilimler: [
        dilim(
          BolumBasi(
            sonraki == null
                ? context.m('En üstteki kademe: $simdi', 'The top tier: {0}', [
                    simdi,
                  ])
                : context.m(
                    '${disciplineTierName(l, sonraki.key)} kademesine ${sonraki.days - seri} gün',
                    sonraki.days - seri == 1
                        ? '1 day to {0}'
                        : '{1} days to {0}',
                    [disciplineTierName(l, sonraki.key), sonraki.days - seri],
                  ),
            alt: ileride.isEmpty
                ? context.m('Şu an $simdi', 'Now at {0}', [simdi])
                : context.m(
                    'Şu an $simdi. Sonra ${[for (final t in ileride) '${t.days}. günde ${disciplineTierName(l, t.key)}'].join(virgul(context))}.',
                    'Now at {0}. Then {1}.',
                    [
                      simdi,
                      [
                        for (final t in ileride)
                          context.m(
                            '${t.days}. günde ${disciplineTierName(l, t.key)}',
                            '{0} at day {1}',
                            [disciplineTierName(l, t.key), t.days],
                          ),
                      ].join(virgul(context)),
                    ],
                  ),
          ),
        ),
        dilim(const _Kalan()),
        dilim(
          BolumBasi(
            context.m('Son 5 hafta', 'Last 5 weeks'),
            alt: context.m(
              'Boyalı kutu, bütün işleri biten gün',
              'A painted box is a day with everything done',
            ),
          ),
        ),
        dilim(const _Takvim()),
      ],
    );
  }
}

class _Direk extends StatelessWidget {
  final int seri, enUzun;
  const _Direk({required this.seri, required this.enUzun});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final p = context.watch<AppProvider>();
    final bugun = p.allRoutinesCompleted;
    return Semantics(
      label: context.m(
        '$seri gün üst üste, en uzunu $enUzun',
        '{0} days in a row, best {1}',
        [seri, enUzun],
      ),
      child: Canlan(
        sure: const Duration(milliseconds: 1100),
        yap: (_, a) => RepaintBoundary(
          child: CustomPaint(
            size: const Size(double.infinity, 500),
            painter: _SeriDirek(
              a: a,
              seri: seri,
              enUzun: enUzun,
              bugunBoyandi: bugun && seri > 0,
              kademe: [
                for (final t in kDisciplineTiers)
                  if (t.days > 0) (t.days, disciplineTierName(l, t.key)),
              ],
              gunYazi: context.m(
                'gün üst üste',
                seri == 1 ? 'day in a row' : 'days in a row',
              ),
              enUzunYazi: context.m('en uzun', 'best'),
              bugunYazi: context.m('bugün', 'today'),
            ),
          ),
        ),
      ),
    );
  }
}

class _SeriDirek extends CustomPainter {
  final Animation<double> a;
  final int seri, enUzun;
  final bool bugunBoyandi;
  final List<(int, String)> kademe;
  final String gunYazi, enUzunYazi, bugunYazi;
  _SeriDirek({
    required this.a,
    required this.seri,
    required this.enUzun,
    required this.bugunBoyandi,
    required this.kademe,
    required this.gunYazi,
    required this.enUzunYazi,
    required this.bugunYazi,
  }) : super(repaint: Listenable.merge([a, BoyaResim.degisti]));

  @override
  void paint(Canvas c, Size s) {
    final sonraki = kademe
        .map((k) => k.$1)
        .firstWhere((d) => d > seri, orElse: () => seri);
    final tavan = [7, sonraki, enUzun, seri + 1].reduce(math.max) * 1.09;
    final px = s.height / tavan;
    double y(num g) => s.height - g * px;
    const en = 104.0;
    final direk = Rect.fromLTRB(0, 0, en, s.height);

    // Yer ve direğin gölgesi.
    c.drawRect(
      Rect.fromLTRB(-14, 6, en - 10, s.height),
      Paint()
        ..color = const Color(0x66000000)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 12),
    );
    celikCiz(c, direk);
    // Boyanmamış günlerin sınırları.
    for (var g = 1; g < tavan; g++) {
      c.drawRect(
        Rect.fromLTWH(0, y(g) - .5, en, 1),
        Paint()..color = const Color(0x33F1EADD),
      );
    }
    final boyali = seri * a.value;
    if (boyali > 0) {
      direkCiz(c, Rect.fromLTRB(0, y(boyali), en, s.height), boyali, px);
    }
    c.drawRect(
      Rect.fromLTRB(-20, s.height - 1.2, s.width + 20, s.height),
      Paint()..color = Renk.kemik.withValues(alpha: .4),
    );

    final gor = yumusak(a.value, .82, 1);
    // Bugünün bandı.
    final b = bugunBoyandi ? seri : seri + 1;
    final bant = Rect.fromLTRB(1, y(b) + 1, en - 1, y(b - 1) - 1);
    if (gor > 0) {
      if (bugunBoyandi) {
        // Islak boya: üstünden ışık geçer, altından bir damla sarkar.
        c.save();
        c.clipRect(bant);
        c.drawRect(
          bant,
          Paint()
            ..shader = LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                const Color(0x00FFFFFF),
                Colors.white.withValues(alpha: .5 * gor),
                const Color(0x00FFFFFF),
              ],
              stops: const [.3, .55, .8],
            ).createShader(bant),
        );
        c.restore();
      }
      c.drawRect(
        bant,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.4
          ..color = const Color(0xFF8B52F6).withValues(alpha: gor),
      );
      if (!bugunBoyandi && px >= 19) {
        tuvalYaz(
          c,
          bugunYazi,
          en / 2,
          bant.center.dy + 4.6,
          yazi(13.5, k: 650, renk: Renk.kemik.withValues(alpha: gor)),
          hiza: 1,
        );
      }
    }

    // Sağ: serinin sayısı kendi yüksekliğinde.
    final sy = y(seri).clamp(150.0, s.height - 34);
    c.drawRect(
      Rect.fromLTRB(en, y(seri) - 1.2, en + 12, y(seri) + 1.2),
      Paint()..color = const Color(0xFF8B52F6).withValues(alpha: gor),
    );
    final sayi = '${(seri * a.value).round()}';
    // Kademe adlarına yer kalsın diye sayı kalan genişliğe göre küçülür.
    final olcu = TextPainter(
      text: TextSpan(text: '$seri', style: dar(148, k: 850, g: 64)),
      textDirection: TextDirection.ltr,
    )..layout();
    final boy = 148.0 * math.min<double>(1, (s.width - 226) / olcu.width);
    olcu.dispose();
    tuvalYaz(c, sayi, s.width, sy - 2, dar(boy, k: 850, g: 64), hiza: 2);
    tuvalYaz(c, gunYazi, s.width, sy + 22, yazi(16, k: 620), hiza: 2);

    // Kademeler ve en uzun seri, direğin yanında kendi gününde.
    final e = <(int, String, bool)>[
      for (final (g, ad) in kademe)
        if (g <= tavan) (g, ad, false),
      if (enUzun > seri) (enUzun, enUzunYazi, true),
    ]..sort((m, n) => n.$1.compareTo(m.$1));
    final yy = aralikla([for (final k in e) y(k.$1)], 25, 12, s.height - 14);
    for (var i = 0; i < e.length; i++) {
      final (g, ad, rekor) = e[i];
      final gecti = g <= seri;
      final r = rekor
          ? Renk.toprak
          : Renk.kemik.withValues(alpha: gecti ? 1 : .78);
      final cz = Paint()
        ..color = r
        ..strokeWidth = 2;
      c.drawLine(Offset(en - 14, y(g)), Offset(en + 5, y(g)), cz);
      c.drawLine(
        Offset(en + 5, y(g)),
        Offset(en + 13, yy[i]),
        cz..strokeWidth = 1.4,
      );
      final d = tuvalYaz(
        c,
        '$g',
        en + 18,
        yy[i] + 7,
        dar(21, k: gecti || rekor ? 800 : 700, renk: r),
      );
      tuvalYaz(
        c,
        ad,
        d.right + 6,
        yy[i] + 5.5,
        yazi(14.5, k: gecti ? 640 : 540, renk: r),
      );
    }
  }

  @override
  bool shouldRepaint(_SeriDirek e) =>
      e.seri != seri ||
      e.enUzun != enUzun ||
      e.bugunBoyandi != bugunBoyandi ||
      e.a != a;
}

/// Bugünün bandını boyamak için geriye kalan işler.
class _Kalan extends StatelessWidget {
  const _Kalan();

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final p = context.watch<AppProvider>();
    final a = BugunAntrenman.oku(p);
    final kalan = p.todayRoutines.where((r) => !r.completed).length;
    if (p.todayRoutines.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Kart(
        ic: const EdgeInsets.fromLTRB(18, 18, 18, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              kalan == 0
                  ? context.m('Bugünün bandı boyandı', 'Today is painted')
                  : context.m(
                      'Bugünün bandına $kalan iş kaldı',
                      '{0} to go for today\'s band',
                      [kalan],
                    ),
              style: baslik(22),
            ),
            if (kalan == 0) ...[
              const SizedBox(height: 6),
              Text(
                context.m(
                  'Yarın sıradaki bandı boyarsın.',
                  'Tomorrow you paint the next one.',
                ),
                style: ince(),
              ),
              const SizedBox(height: 10),
            ] else ...[
              const SizedBox(height: 14),
              if (a.hareketler.isNotEmpty && !a.bitti && !p.movesLocked) ...[
                AnaDugme(
                  a.basladi
                      ? context.m(
                          'Antrenmana devam et, ${a.kac - a.biten.length} hareket',
                          'Continue workout, {0} moves',
                          [a.kac - a.biten.length],
                        )
                      : context.m(
                          '${planKindLabel(l, a.gun.kind)}, ${a.dakika} dk',
                          '{0}, {1} min',
                          [planKindLabel(l, a.gun.kind), a.dakika],
                        ),
                  yuk: 52,
                  punto: 17,
                  simge: const Simge(Cizim.oynat, boy: 18, renk: Colors.white),
                  dokun: () => antrenmanBaslat(context),
                ),
                const SizedBox(height: 8),
              ],
              for (final (i, r) in bugunAliskanliklar(p).indexed)
                Satir(
                  ad: r.id.startsWith('custom_')
                      ? r.title
                      : localizedRoutine(l, r.id)['title']!,
                  bas: Tik(acik: r.completed),
                  cizgi: i > 0,
                  enAz: 54,
                  adRenk: r.completed ? Renk.sonuk : Renk.kemik,
                  adCizgi: r.completed ? TextDecoration.lineThrough : null,
                  dokun: () => isaretle(context, r.id),
                ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Beş haftalık takvim. Biten gün boyalı, yarım gün yarısına kadar dolu.
class _Takvim extends StatelessWidget {
  const _Takvim();

  @override
  Widget build(BuildContext context) {
    final p = context.watch<AppProvider>();
    final n = DateTime.now();
    final bas = DateTime(n.year, n.month, n.day - (n.weekday - 1) - 28);
    DateTime gun(int i) => DateTime(bas.year, bas.month, bas.day + i);
    final bugun = 28 + n.weekday - 1;
    return Padding(
      padding: const EdgeInsets.fromLTRB(Olcu.kenar, 14, Olcu.kenar, 0),
      child: AspectRatio(
        aspectRatio: 353 / 252,
        child: Canlan(
          yap: (_, a) => RepaintBoundary(
            child: CustomPaint(
              painter: _TakvimBoya(
                a: a,
                ad: [
                  for (var i = 0; i < 7; i++)
                    DateFormat.E(dateLocaleOf(context)).format(gun(i)),
                ],
                gun: [for (var i = 0; i < 35; i++) gun(i).day],
                oran: [
                  for (var i = 0; i < 35; i++)
                    i > bugun ? -1 : p.dayCompletionRatio(gun(i)),
                ],
                bugun: bugun,
                ters: Ayna.ters(context),
                ay: [
                  for (var i = 0; i < 35; i++)
                    gun(i).day == 1 ? ayKisa(context, gun(i)) : null,
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _TakvimBoya extends CustomPainter {
  final Animation<double> a;
  final List<String> ad;
  final List<int> gun;
  final List<double> oran;
  final List<String?> ay;
  final int bugun;
  final bool ters;
  _TakvimBoya({
    required this.a,
    required this.ad,
    required this.gun,
    required this.oran,
    required this.ay,
    required this.bugun,
    required this.ters,
  }) : super(repaint: Listenable.merge([a, BoyaResim.degisti]));

  /// Gün sütunu: sağdan sola dilde hafta sağdan başlar.
  int _sutun(int g) => ters ? 6 - g : g;

  @override
  void paint(Canvas c, Size s) {
    const ust = 26.0, ara = 5.0;
    final en = (s.width - 6 * ara) / 7;
    final yuk = (s.height - ust - 4 * ara) / 5;
    for (var i = 0; i < 7; i++) {
      tuvalYaz(
        c,
        ad[i],
        _sutun(i) * (en + ara) + en / 2,
        13,
        yazi(13, k: 560, renk: Renk.sonuk),
        hiza: 1,
      );
    }
    final im = BoyaResim.boya;
    for (var i = 0; i < 35; i++) {
      final r = Rect.fromLTWH(
        _sutun(i % 7) * (en + ara),
        ust + i ~/ 7 * (yuk + ara),
        en,
        yuk,
      );
      final rr = RRect.fromRectAndRadius(r, const Radius.circular(7));
      final o = oran[i];
      final g = yumusak(a.value, i * .018, i * .018 + .34);
      c.drawRRect(
        rr,
        Paint()..color = Renk.kemik.withValues(alpha: o < 0 ? .03 : .075),
      );
      if (o > 0 && g > 0) {
        c.save();
        c.clipRRect(rr);
        final d = Rect.fromLTRB(
          r.left,
          r.bottom - r.height * o * g,
          r.right,
          r.bottom,
        );
        if (o >= .999 && im != null) {
          c.clipRect(d);
          c.drawImageRect(
            im,
            // Mavi bantların üçünden biri; leke hep aynı yerde durmasın.
            Rect.fromLTWH(10, (i % 3) * 720 + 30.0, 350, 300),
            r,
            Paint()..filterQuality = FilterQuality.medium,
          );
          c.drawRect(
            r,
            Paint()
              ..shader = const LinearGradient(
                begin: Alignment.topRight,
                end: Alignment.bottomLeft,
                colors: [
                  Color(0x33FFF3E0),
                  Color(0x00000000),
                  Color(0x4D000000),
                ],
              ).createShader(r),
          );
        } else {
          c.drawRect(
            d,
            Paint()..color = const Color(0xFF1E57B0).withValues(alpha: .42),
          );
        }
        c.restore();
      }
      if (i == bugun) {
        c.drawRRect(
          rr.inflate(1.4),
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2.4
            ..color = const Color(0xFF8B52F6),
        );
      }
      final y = tuvalYaz(
        c,
        '${gun[i]}',
        r.center.dx,
        r.center.dy + (ay[i] == null ? 6.5 : 10.5),
        dar(
          19,
          k: 720,
          renk: Renk.kemik.withValues(alpha: o < 0 ? .28 : (o > 0 ? 1 : .6)),
        ),
        hiza: 1,
      );
      if (ay[i] != null) {
        tuvalYaz(
          c,
          ay[i]!,
          r.center.dx,
          y.top + 1,
          yazi(10.5, k: 620, renk: Renk.kemik.withValues(alpha: .8)),
          hiza: 1,
        );
      }
    }
  }

  @override
  bool shouldRepaint(_TakvimBoya e) =>
      e.a != a || '${e.oran}' != '$oran' || e.ad.first != ad.first;
}
