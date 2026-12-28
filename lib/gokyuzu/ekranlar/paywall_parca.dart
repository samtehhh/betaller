import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../l10n/app_localizations.dart';
import '../../models/height_record.dart';
import '../../providers/app_provider.dart';
import '../../utils/calculations.dart';
import '../../utils/daily_targets.dart';
import '../../utils/num_format.dart';
import '../../widgets/exercise_media.dart';
import '../../widgets/plan_widgets.dart';
import '../depo.dart';
import '../eylem.dart';
import '../gun.dart';
import '../parcalar.dart';
import '../tema.dart';
import 'beslenme_parca.dart';
import 'boyum_hesap.dart';
import 'fotolar.dart';
import 'paywall_guven.dart';
import 'paywall_satis.dart';

bool buyumeCagi(AppProvider p) => (p.profile?.age ?? 16) < 21;

/// Pro'nun içindekiler; sıra `kilit.dart` listesiyle aynı sınırı anlatır.
List<String> proListesi(BuildContext c, AppProvider p) => [
  c.m('Her gün değişen antrenman', 'A new workout every day'),
  if (buyumeCagi(p)) c.m('Büyüme hızın', 'Your growth speed'),
  c.m('Ay ay daralan aralık', 'A range that narrows month by month'),
  c.m('Yaşına göre yemek planı', 'A meal plan for your age'),
  c.m('Duruş kontrolü', 'Posture check'),
  c.m('Haftalık rapor, aile raporu', 'Weekly and family reports'),
  c.m('Bütün yazılar ve tarifler', 'All articles and recipes'),
];

// ─────────────────────────────────────────────────────────────────────────
// Kişinin kendi verisinden parçalar
// ─────────────────────────────────────────────────────────────────────────

/// Bugünün antrenmanı: hareketlerin gerçek kareleri, yana kayar.
class ProAntrenman extends StatelessWidget {
  /// Pro'su açık olana başlatma yazısı da çıkar.
  final bool baslat;
  const ProAntrenman({super.key, this.baslat = false});

  static String? kare(String id) => ExerciseMedia.hasClip(id)
      ? ExerciseMedia.posterFor(id)
      : ExerciseMedia.hasStills(id)
      ? ExerciseMedia.stillFor(id, 2)
      : kHareketFoto.containsKey(id)
      ? hareketFoto(id)
      : null;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final p = context.watch<AppProvider>();
    final a = BugunAntrenman.proda(p);
    final y = p.isPremium ? null : p.proToday.next;
    final g = [
      for (final h in a.hareketler)
        if (kare(h.routineId) != null) h,
    ];
    if (a.hareketler.isEmpty) return const SizedBox.shrink();
    final ad = planKindLabel(l, a.gun.kind);
    final yAd = y == null ? null : planKindLabel(l, y.kind);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        BolumBasi(
          p.isPremium
              ? context.m('Bugün: $ad', 'Today: {0}', [ad])
              : context.m("Pro'da bugün: $ad", 'Today in Pro: {0}', [ad]),
          alt: yAd == null
              ? context.m(
                  '${a.kac} hareket, ${a.dakika}\u00A0dk',
                  '{0} moves, {1}\u00A0min',
                  [a.kac, a.dakika],
                )
              : context.m(
                  '${a.kac} hareket, ${a.dakika}\u00A0dk. Yarın: $yAd',
                  '{0} moves, {1}\u00A0min. Tomorrow: {2}',
                  [a.kac, a.dakika, yAd],
                ),
          eylem: baslat ? context.m('Başla', 'Start') : null,
          dokun: baslat ? () => antrenmanBaslat(context) : null,
        ),
        const SizedBox(height: 14),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: Olcu.kenar),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (var i = 0; i < g.length; i++)
                Padding(
                  padding: EdgeInsetsDirectional.only(start: i == 0 ? 0 : 10),
                  child: SizedBox(
                    width: 124,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Image.asset(
                            kare(g[i].routineId)!,
                            width: 124,
                            height: 168,
                            fit: BoxFit.cover,
                            cacheHeight: 440,
                            excludeFromSemantics: true,
                          ),
                        ),
                        const SizedBox(height: 9),
                        SiganYazi(
                          moveTitle(l, g[i].routineId),
                          yazi(15, k: 620, sat: 1.18),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          context.sayi(
                            doseLabel(l, g[i]).replaceAll(' x ', '×'),
                          ),
                          style: ince(13.5),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Günlük protein ihtiyacı ve bugünün öğünlerinin payları.
class ProProtein extends StatelessWidget {
  const ProProtein({super.key});
  @override
  Widget build(BuildContext context) {
    final p = context.watch<AppProvider>();
    if (p.profile == null) return const SizedBox.shrink();
    final hedef = hedefOku(p).proteinG;
    final menu = bugunMenu(context, p);
    return Kart(
      dis: const EdgeInsets.fromLTRB(Olcu.kenar, 26, Olcu.kenar, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _BuyukSayi('$hedef', context.m('g protein', 'g protein')),
          const SizedBox(height: 5),
          Text(
            context.m(
              'Kilona ve antrenmanına göre günlük ihtiyacın. Pro bunu ${menu.meals.length} öğüne böler.',
              'What your weight and training need each day. Pro splits it into {0} meals.',
              [menu.meals.length],
            ),
            style: ince(),
          ),
          const SizedBox(height: 18),
          ProteinCetveli(menu: menu, hedef: hedef),
        ],
      ),
    );
  }
}

/// Ölçümlerden çıkan hız; tek ölçümde nasıl çıkacağını söyler.
class ProHiz extends StatelessWidget {
  const ProHiz({super.key});
  @override
  Widget build(BuildContext context) {
    final p = context.watch<AppProvider>();
    if (p.profile == null || !buyumeCagi(p) || p.heightRecords.isEmpty) {
      return const SizedBox.shrink();
    }
    final h = Calculations.growthSpeed(p.heightRecords);
    final u = p.units;
    final ilk = DateTime.tryParse(p.heightRecords.first.date);
    if (h == null || ilk == null) {
      final t = ilk == null ? null : hizGunu(ilk);
      final boy = u.formatHeight(p.latestHeight);
      return Kart(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.m('Büyüme hızın', 'Your growth speed'),
              style: baslik(22),
            ),
            const SizedBox(height: 6),
            Text(
              t == null
                  ? context.m(
                      'İlk ölçümün $boy. Bir kez daha ölç, Pro yılda kaç santim uzadığını hesaplasın.',
                      'Your first reading is {0}. Measure again and Pro works out how much you grow in a year.',
                      [boy],
                    )
                  : context.m(
                      'İlk ölçümün $boy. Ayda bir ölç, Pro ${gunAy(context, t)} gününden itibaren yılda kaç santim uzadığını hesaplar.',
                      'Your first reading is {0}. Measure once a month and Pro works out how much you grow in a year, starting {1}.',
                      [boy, gunAy(context, t)],
                    ),
              style: ince(16),
            ),
          ],
        ),
      );
    }
    final deger = h.yaz(u);
    final bol = deger.lastIndexOf(RegExp(r'[\s\u00A0]'));
    final sayi = bol < 0 ? deger : deger.substring(0, bol);
    final birim = bol < 0 ? '' : deger.substring(bol + 1);
    return Kart(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _BuyukSayi(
            sayi,
            birim.isEmpty
                ? context.m('yılda', 'a year')
                : u.imperialHeight && birim == 'in'
                ? context.m('in yılda', 'inches a year')
                : context.m('$birim yılda', '{0} a year', [birim]),
          ),
          const SizedBox(height: 5),
          Text(
            context.m(
              '${aydanBeri(context, ilk)} ${p.heightRecords.length} ölçümünden çıkan büyüme hızın.',
              'Your growth speed from {0} readings {1}.',
              [p.heightRecords.length, kucukBas(aydanBeri(context, ilk))],
            ),
            style: ince(),
          ),
          const SizedBox(height: 16),
          Dolan(
            yap: (t) => CustomPaint(
              size: const Size(double.infinity, 112),
              painter: _HizBoya(
                p.heightRecords,
                t,
                (cm) => u.imperialHeight ? u.formatHeight(cm) : cm.fixedL(1),
                ayKisa(context, ilk),
                context.m('Bugün', 'Today'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BuyukSayi extends StatelessWidget {
  final String sayi, birim;
  const _BuyukSayi(this.sayi, this.birim);
  @override
  Widget build(BuildContext context) => Row(
    crossAxisAlignment: CrossAxisAlignment.baseline,
    textBaseline: TextBaseline.alphabetic,
    children: [
      Text(context.sayi(sayi), style: dar(58)),
      const SizedBox(width: 7),
      Flexible(
        child: Text(context.sayi(birim), style: yazi(19, k: 650, sat: 1.1)),
      ),
    ],
  );
}

/// Ölçümler gerçek tarih ve boy ekseninde; soldaki çentik 1 cm.
class _HizBoya extends CustomPainter {
  final List<HeightRecord> l;
  final double t;
  final String Function(double) yaz;
  final String basAd, sonAd;
  const _HizBoya(this.l, this.t, this.yaz, this.basAd, this.sonAd);

  @override
  void paint(Canvas c, Size s) {
    final g0 = DateTime.parse(l.first.date);
    final gun = math.max(1, DateTime.parse(l.last.date).difference(g0).inDays);
    final a = l.map((r) => r.height).reduce(math.min).floorToDouble();
    final b = math.max(
      a + 2,
      l.map((r) => r.height).reduce(math.max).ceilToDouble(),
    );
    const sol = 20.0, alt = 20.0, ust = 20.0;
    double x(String d) =>
        sol +
        DateTime.parse(d).difference(g0).inDays / gun * (s.width - sol - 8);
    double y(double h) =>
        s.height - alt - (h - a) / (b - a) * (s.height - alt - ust);
    final p = Paint()..color = Renk.kemik.withValues(alpha: .34);
    for (var h = a; h <= b + .01; h++) {
      c.drawRect(Rect.fromLTWH(0, y(h) - .75, 9, 1.5), p);
    }
    final yol = Path();
    for (var i = 0; i < l.length; i++) {
      final o = Offset(x(l[i].date), y(l[i].height));
      i == 0 ? yol.moveTo(o.dx, o.dy) : yol.lineTo(o.dx, o.dy);
    }
    for (final m in yol.computeMetrics()) {
      c.drawPath(
        m.extractPath(0, m.length * t),
        Paint()
          ..color = Renk.mavi
          ..style = PaintingStyle.stroke
          ..strokeWidth = 3
          ..strokeJoin = StrokeJoin.round
          ..strokeCap = StrokeCap.round,
      );
    }
    final ucX = sol + t * (s.width - sol - 8);
    for (var i = 0; i < l.length; i++) {
      final o = Offset(x(l[i].date), y(l[i].height));
      if (o.dx > ucX + 1) break;
      final son = i == l.length - 1;
      c.drawCircle(
        o,
        son ? 6.5 : 4.5,
        Paint()..color = const Color(0xFF1C222C),
      );
      c.drawCircle(
        o,
        son ? 5 : 3,
        Paint()..color = son ? Renk.lila : Renk.kemik,
      );
    }
    final kucuk = yazi(12.5, k: 560, renk: Renk.ikinci, sat: 1);
    yaziCiz(c, basAd, kucuk, Offset(sol, s.height - 12));
    yaziCiz(c, sonAd, kucuk, Offset(s.width, s.height - 12), yasla: 1);
    yaziCiz(
      c,
      yaz(l.first.height),
      yazi(13, k: 650, sat: 1),
      Offset(sol, y(l.first.height) - 22),
    );
    if (t > .92) {
      yaziCiz(
        c,
        yaz(l.last.height),
        yazi(13, k: 650, sat: 1),
        Offset(s.width, y(l.last.height) - 22),
        yasla: 1,
      );
    }
  }

  @override
  bool shouldRepaint(_HizBoya e) => e.t != t || e.l != l;
}

// ─────────────────────────────────────────────────────────────────────────
// Karşılaştırma
// ─────────────────────────────────────────────────────────────────────────

/// Ücretsiz ile Pro yan yana; Pro levhası öndedir.
class Karsilastirma extends StatelessWidget {
  const Karsilastirma({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.watch<AppProvider>();
    final bedava = [
      context.m('Ölçüm ve çizgilerin', 'Your readings and chart'),
      context.m('Yaşıtların arasındaki yerin', 'Your place among your age'),
      context.m('Tahminin', 'Your prediction'),
      context.m('Su ve uyku kaydın', 'Water and sleep log'),
      context.m(
        'İlk gün antrenman ve öğünler',
        'Workouts and meals on day one',
      ),
    ];
    return Padding(
      padding: const EdgeInsets.fromLTRB(Olcu.kenar, 34, Olcu.kenar, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              const Positioned.fill(
                child: CustomPaint(
                  painter: YuzeyBoya(
                    renkler: [Color(0xFF191E27), Color(0xFF161B23)],
                    duraklar: null,
                    isik: .06,
                    golge: 0,
                  ),
                ),
              ),
              IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(
                      flex: 100,
                      child: Padding(
                        padding: const EdgeInsetsDirectional.fromSTEB(
                          18,
                          18,
                          12,
                          18,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              context.m('Ücretsiz', 'Free'),
                              style: baslik(22),
                            ),
                            const SizedBox(height: 8),
                            for (final b in bedava)
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 6,
                                ),
                                child: Text(
                                  context.sayi(b),
                                  style: yazi(
                                    15,
                                    renk: const Color(0xFFC3C1BC),
                                    sat: 1.25,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 122,
                      child: Transform.translate(
                        offset: const Offset(0, -6),
                        child: CustomPaint(
                          painter: const _ProLevha(),
                          child: Padding(
                            padding: const EdgeInsetsDirectional.fromSTEB(
                              16,
                              18,
                              12,
                              14,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Pro', style: baslik(22)),
                                const SizedBox(height: 8),
                                for (final b in proListesi(context, p))
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 6,
                                    ),
                                    child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        const Simge(
                                          Cizim.tik,
                                          boy: 19,
                                          kalin: 2.7,
                                          renk: Renk.lila,
                                        ),
                                        const SizedBox(width: 8),
                                        Expanded(
                                          child: Text(
                                            context.sayi(b),
                                            style: yazi(15, k: 560, sat: 1.25),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            context.m(
              'Fotoğraflarını yan yana koymak, kendi hareketlerini eklemek, puanının ayrıntısı, kafein, stres ve günlük kaydı da Pro\'da.',
              'Side by side photos, your own moves, the details of your score, and caffeine, stress and journal logs come with Pro too.',
            ),
            style: ince(),
          ),
        ],
      ),
    );
  }
}

/// Pro levhası alt ve üstte 6 px taşar.
class _ProLevha extends CustomPainter {
  const _ProLevha();
  @override
  void paint(Canvas canvas, Size s) => const YuzeyBoya(
    renkler: [Color(0xFF303948), Color(0xFF242B37), Color(0xFF212834)],
    duraklar: [0, .5, 1],
    isik: .22,
    golge: .55,
  ).paint(canvas, Size(s.width, s.height + 12));
  @override
  bool shouldRepaint(_ProLevha e) => false;
}

// ─────────────────────────────────────────────────────────────────────────
// Paketler
// ─────────────────────────────────────────────────────────────────────────

String paketAdi(AppLocalizations l, Paket p) => switch (p) {
  Paket.haftalik => l.paywallWeekly,
  Paket.aylik => l.paywallMonthly,
  Paket.omur => l.paywallLifetime,
};

class Paketler extends StatelessWidget {
  final Satis satis;
  const Paketler(this.satis, {super.key});

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(Olcu.kenar, 16, Olcu.kenar, 0),
    child: IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final p in Paket.values) ...[
            if (p != Paket.haftalik) const SizedBox(width: 8),
            Expanded(
              child: _PaketTasi(
                satis.teklif(p),
                secili: satis.secili == p,
                dokun: () => satis.sec(p),
              ),
            ),
          ],
        ],
      ),
    ),
  );
}

class _PaketTasi extends StatelessWidget {
  final Teklif t;
  final bool secili;
  final VoidCallback dokun;
  const _PaketTasi(this.t, {required this.secili, required this.dokun});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final alt = t.deneme > 0
        ? context.m('${t.deneme} gün ücretsiz', '{0} days free', [t.deneme])
        : switch (t.paket) {
            Paket.haftalik => context.m('haftada bir', 'every week'),
            Paket.aylik => context.m('ayda bir', 'every month'),
            Paket.omur => context.m('tek ödeme', 'one payment'),
          };
    return Basilir(
      dokun: dokun,
      secili: secili,
      etiket: '${paketAdi(l, t.paket)}, ${t.fiyat ?? ''}, $alt',
      child: TweenAnimationBuilder<double>(
        tween: Tween(end: secili ? 1 : 0),
        duration: const Duration(milliseconds: 260),
        curve: Hareket.agir,
        builder: (context, v, _) {
          Color ar(Color a, Color b) => Color.lerp(a, b, v)!;
          final ana = ar(Renk.kemik, Renk.murekkep);
          return CustomPaint(
            painter: YuzeyBoya(
              renkler: [
                ar(const Color(0xFF222935), const Color(0xFFFBF6EC)),
                ar(const Color(0xFF1B212B), const Color(0xFFEAE1D0)),
                ar(const Color(0xFF191F28), const Color(0xFFDDD2BD)),
              ],
              duraklar: const [0, .6, 1],
              kose: 16,
              isik: .14 + .7 * v,
              golge: .5 * v,
              altKoyu: .2,
            ),
            child: Container(
              constraints: const BoxConstraints(minHeight: 108),
              padding: const EdgeInsetsDirectional.fromSTEB(12, 13, 8, 12),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _tek(paketAdi(l, t.paket), yazi(14.5, k: 600, renk: ana)),
                  const SizedBox(height: 6),
                  _tek(t.fiyat ?? '—', dar(27, k: 800, g: 66, renk: ana)),
                  const SizedBox(height: 6),
                  _tek(
                    alt,
                    yazi(
                      13,
                      k: 580,
                      renk: ar(Renk.ikinci, const Color(0xFF5A4A38)),
                      sat: 1.2,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  static Widget _tek(String s, TextStyle t) => FittedBox(
    fit: BoxFit.scaleDown,
    alignment: AlignmentDirectional.centerStart,
    child: Text(s, maxLines: 1, style: t),
  );
}

/// Bedava günler gün gün: solda bugün, sağda ilk ödeme, arada haber günü.
class DenemeCetveli extends StatelessWidget {
  final Teklif t;
  const DenemeCetveli(this.t, {super.key});
  @override
  Widget build(BuildContext context) {
    final son = DateTime.now().add(Duration(days: t.deneme));
    final haber = denemeHaberGunu(son, t.deneme);
    return Padding(
      padding: const EdgeInsets.fromLTRB(Olcu.kenar, 20, Olcu.kenar, 0),
      child: ListenableBuilder(
        listenable: Listenable.merge([Depo.i, bildirimRed]),
        builder: (context, _) => TweenAnimationBuilder<double>(
          tween: Tween(end: haber != null && denemeHaberiAcik ? 1 : 0),
          duration: MediaQuery.disableAnimationsOf(context)
              ? Duration.zero
              : Hareket.uzun,
          curve: Hareket.agir,
          builder: (context, v, _) => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              CustomPaint(
                size: const Size(double.infinity, 38),
                painter: _DenemeBoya(
                  t.deneme,
                  haber: t.deneme - denemeHaberOnce(t.deneme),
                  v: v,
                  ters: Directionality.of(context) == TextDirection.rtl,
                ),
              ),
              const SizedBox(height: 8),
              _uclar(context, son),
              if (haber != null) HaberSatiri(haber, v: v),
            ],
          ),
        ),
      ),
    );
  }

  Widget _uclar(BuildContext context, DateTime son) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Expanded(
        child: Text.rich(
          TextSpan(
            text: context.m('Bugün\n', 'Today\n'),
            style: yazi(15, k: 700, sat: 1.35),
            children: [
              TextSpan(
                text: context.m('Hepsi açılır', 'Everything opens'),
                style: ince(14),
              ),
            ],
          ),
        ),
      ),
      Expanded(
        child: Text.rich(
          TextSpan(
            text: '${gunAy(context, son)}\n',
            style: yazi(15, k: 700, sat: 1.35),
            children: [
              TextSpan(
                text: context.m('İlk ödeme, ${t.fiyat}', 'First payment, {0}', [
                  t.fiyat,
                ]),
                style: ince(14),
              ),
            ],
          ),
          textAlign: TextAlign.end,
        ),
      ),
    ],
  );
}

class _DenemeBoya extends CustomPainter {
  final int gun;

  /// Haber gününün sırası ve ne kadar belirdiği (0..1).
  final int haber;
  final double v;

  /// Sağdan yazılan dilde bugün sağda durur.
  final bool ters;
  const _DenemeBoya(
    this.gun, {
    required this.haber,
    required this.v,
    required this.ters,
  });
  @override
  void paint(Canvas c, Size s) {
    if (ters) {
      c
        ..translate(s.width, 0)
        ..scale(-1, 1);
    }
    final p = Paint();
    // Günler uzun, altı saatler kısa çentik.
    final n = gun * 4;
    for (var i = 0; i <= n; i++) {
      final uzun = i % 4 == 0;
      final uc = i == 0 || i == n;
      final sol = i * (s.width - 3) / n;
      if (i == haber * 4 && v > 0) {
        final h = 16 + 10 * v, en = 2 + v;
        p.color = Color.lerp(Renk.kemik.withValues(alpha: .6), Renk.lila, v)!;
        c.drawRect(Rect.fromLTWH(sol - (en - 2) / 2, s.height - h, en, h), p);
        haberUcu(c, Offset(sol + 1, s.height - h - 3), v);
        continue;
      }
      p.color = i == 0
          ? Renk.mor2
          : Renk.kemik.withValues(alpha: uc ? 1 : (uzun ? .6 : .24));
      final h = uc ? 26.0 : (uzun ? 16.0 : 9.0);
      c.drawRect(Rect.fromLTWH(sol, s.height - h, uc ? 3 : 2, h), p);
    }
  }

  @override
  bool shouldRepaint(_DenemeBoya e) =>
      e.gun != gun || e.haber != haber || e.v != v || e.ters != ters;
}
