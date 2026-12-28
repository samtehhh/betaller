import 'package:flutter/material.dart';
import 'package:intl/intl.dart' show NumberFormat;
import 'package:provider/provider.dart';

import '../../l10n/app_localizations.dart';
import '../../models/user_profile.dart';
import '../../providers/app_provider.dart';
import '../../utils/daily_targets.dart';
import '../../utils/meal_plan.dart';
import '../../utils/saat.dart';
import '../../widgets/plan_widgets.dart'
    show amountLabel, foodLabel, mealSlotLabel;
import '../eylem.dart';
import '../kilit.dart';
import '../parcalar.dart';
import '../tema.dart';
import '../yollar.dart';
import 'plan_beslenme_alt.dart';
import 'plan_parca.dart';
import '../gun.dart';
import '../../utils/num_format.dart';

/// Plan > Beslenme bölümünün parçaları, yukarıdan aşağı.
List<Widget> planBeslenme(BuildContext context) => const [
  _Protein(),
  _Ogunler(),
  PlanListe(),
  PlanHedefin(),
  PlanHaftaMenusu(),
  PlanKapilar(),
];

int dakikaOku(String t) {
  final z = UserProfile.parseTime(t) ?? (12, 0);
  return z.$1 * 60 + z.$2;
}

/// Binlik ayraçlı sayı, telefonun değil uygulamanın dilinde.
String binlik(BuildContext context, num v) =>
    NumberFormat.decimalPattern(context.dilKodu).format(v.round());

/// "100 g yulaf, 200 ml süt"
String yiyecekler(BuildContext context, Meal m) {
  final l = AppLocalizations.of(context)!;
  // Bu dillerde ölçü yiyeceğin arkasından gelir.
  final arkada = const {
    'ja',
    'ko',
    'zh',
    'th',
    'ru',
    'hi',
    'de',
    'nl',
    'sv',
    'pl',
    'fr',
    'es',
    'it',
    'pt',
  }.contains(Localizations.localeOf(context).languageCode);
  return m.items
      .map((i) {
        final olcu = context.sayi(amountLabel(l, i).replaceAll(' ', '\u00A0'));
        final ad = foodLabel(l, i.food.id);
        return arkada ? '$ad $olcu' : '$olcu $ad';
      })
      .join(virgul(context));
}

// ── Protein cetveli ────────────────────────────────────────────────────

/// Günün proteini: yenen sayı büyük, altında öğün öğün bölünmüş cetvel.
class _Protein extends StatelessWidget {
  const _Protein();

  @override
  Widget build(BuildContext context) {
    final p = context.watch<AppProvider>();
    final m = bugunMenu(context, p);
    final hedef = hedefOku(p).proteinG;
    final yenen = yenenProtein(p, m);
    final kalan = hedef - yenen.round();
    final n = DateTime.now();
    final dk = n.hour * 60 + n.minute;
    final siradaki = [
      for (var i = 0; i < m.meals.length; i++)
        if (!ogunYendi(p, i)) m.meals[i],
    ].firstOrNull;
    final l = AppLocalizations.of(context)!;
    final cumle = siradaki == null || kalan <= 0
        ? context.m(
            'Bugünün proteini tamam',
            'You have all of today\'s protein',
          )
        : !acikMi(context, Ozellik.bugunOgun) &&
              (siradaki != m.meals.first || dakikaOku(siradaki.time) < dk)
        ? context.m('$kalan\u00A0g kaldı.', '{0}\u00A0g to go.', [kalan])
        : dakikaOku(siradaki.time) >= dk
        ? context.m(
            '$kalan\u00A0g kaldı. ${saatGosterMetin(siradaki.time)} ${mealSlotLabel(l, siradaki.slot).toLowerCase()} ${siradaki.protein.round()}\u00A0g getiriyor.',
            '{0}\u00A0g to go. {1} at {2} brings {3}\u00A0g.',
            [
              kalan,
              mealSlotLabel(l, siradaki.slot),
              saatGosterMetin(siradaki.time),
              siradaki.protein.round(),
            ],
          )
        : context.m(
            '$kalan\u00A0g kaldı. Yediğin öğünleri aşağıda işaretle.',
            '{0}\u00A0g to go. Tick the meals you ate below.',
            [kalan],
          );
    return Padding(
      padding: const EdgeInsets.fromLTRB(Olcu.kenar, 26, Olcu.kenar, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            context.m('Bugün yediğin protein', 'Protein you ate today'),
            style: yazi(16, k: 620, sat: 1.2),
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 108,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: AlignmentDirectional.centerStart,
              child: Row(
                textDirection: TextDirection.ltr,
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Transform.translate(
                    offset: const Offset(-4, 0),
                    child: SayanSayi(
                      yenen,
                      sure: Hareket.uzun,
                      bicim: (v) => '${v.round()}',
                      stil: yazi(144, k: 850, g: 64, sat: .74),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    context.sayi('/ $hedef\u00A0${birimL('g')}'),
                    style: dar(32, g: 72),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          TweenAnimationBuilder<double>(
            tween: Tween(end: yenen),
            duration: Hareket.uzun,
            curve: Hareket.agir,
            builder: (context, v, _) => CustomPaint(
              size: const Size(double.infinity, 58),
              painter: _ProteinBoya(
                v,
                hedef.toDouble(),
                MediaQuery.textScalerOf(context),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(context.sayi(cumle), style: yazi(16, k: 560, sat: 1.35)),
        ],
      ),
    );
  }
}

/// Gram cetveli: her çentik 5 g, uzunlar 20 g. Yenen kısım boyalı.
class _ProteinBoya extends CustomPainter {
  final double v, hedef;
  final TextScaler olcek;
  const _ProteinBoya(this.v, this.hedef, this.olcek);

  @override
  void paint(Canvas canvas, Size s) {
    final son = hedef;
    double x(double g) => s.width * (g / son).clamp(0.0, 1.0);
    final r = RRect.fromRectAndRadius(
      Rect.fromLTWH(0, 0, s.width, 24),
      const Radius.circular(4),
    );
    canvas.drawRRect(r, Paint()..color = const Color(0xB3222A36));
    canvas.save();
    canvas.clipRRect(r);
    canvas.drawRect(
      Rect.fromLTWH(0, 0, x(v), 24),
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFF0B98C), Renk.toprak, Color(0xFFB87343)],
          stops: [0, .4, 1],
        ).createShader(Rect.fromLTWH(0, 0, s.width, 24)),
    );
    canvas.restore();
    final c = Paint()..color = Renk.kemik.withValues(alpha: .85);
    final k = Paint()..color = Renk.kemik.withValues(alpha: .4);
    for (var g = 0; g <= son; g += 5) {
      final uzun = g % 20 == 0;
      canvas.drawRect(
        Rect.fromLTWH(
          (x(g.toDouble()) - .75).clamp(0, s.width - 1.5),
          28,
          1.5,
          uzun ? 11 : 6,
        ),
        uzun ? c : k,
      );
      if (!uzun) continue;
      final t = TextPainter(
        text: TextSpan(
          text: '$g',
          style: yazi(13, k: 560, sat: 1, renk: Renk.ikinci),
        ),
        textDirection: TextDirection.ltr,
        textScaler: olcek,
      )..layout();
      final sol = g == 0 ? 0.0 : x(g.toDouble()) - t.width / 2;
      // Sondaki sayı kenardan taşacaksa yazılmaz.
      if (sol + t.width <= s.width) t.paint(canvas, Offset(sol, 43));
    }
  }

  @override
  bool shouldRepaint(_ProteinBoya e) => e.v != v || e.hedef != hedef;
}

// ── Öğünler ────────────────────────────────────────────────────────────

/// Öğünler saat çizgisinde; aralarındaki boşluk aradaki saatle uzar.
class _Ogunler extends StatefulWidget {
  const _Ogunler();
  @override
  State<_Ogunler> createState() => _OgunlerState();
}

class _OgunlerState extends State<_Ogunler> {
  int? _acik;
  bool _elle = false;

  @override
  Widget build(BuildContext context) {
    final p = context.watch<AppProvider>();
    final m = bugunMenu(context, p);
    final n = DateTime.now();
    final dk = n.hour * 60 + n.minute;
    final ilkBos = [
      for (var i = 0; i < m.meals.length; i++)
        if (!ogunYendi(p, i)) i,
    ].firstOrNull;
    final acik = _elle ? _acik : ilkBos;
    // Ücretsiz gün bitince yalnız ilk öğünün içi görünür.
    final bugunAcik = acikMi(context, Ozellik.bugunOgun);
    final gunYazi = ucretsizGunYazi(context);
    // "Şimdi" çizgisi sıradaki öğünün üstünde.
    var simdi = m.meals.indexWhere((x) => dakikaOku(x.time) > dk);
    if (simdi < 0) simdi = m.meals.length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        BolumBasi(
          context.m('Bugünün öğünleri', 'Today\'s meals'),
          eylem: context.m('Saatler', 'Times'),
          dokun: () => profilDuzenleAc(context),
        ),
        const SizedBox(height: 14),
        for (var i = 0; i < m.meals.length; i++) ...[
          if (i == simdi) _Simdi(saatGoster(dk)),
          _Ogun(
            ogun: m.meals[i],
            yendi: ogunYendi(p, i),
            acik: acik == i,
            kilitli: !bugunAcik && i > 0,
            tikKilitli: !bugunAcik,
            ilk: i == 0 && simdi != 0,
            son: i == m.meals.length - 1 && simdi != m.meals.length,
            bosluk: i == m.meals.length - 1
                ? 0
                : ((dakikaOku(m.meals[i + 1].time) -
                              dakikaOku(m.meals[i].time)) /
                          60)
                      .clamp(0.0, 8.0),
            ac: () => !bugunAcik && i > 0
                ? kapidanGec(context, Ozellik.bugunOgun)
                : setState(() {
                    _elle = true;
                    _acik = acik == i ? null : i;
                  }),
            isaret: () {
              final once = ogunYendi(p, i);
              if (ogunIsaretle(context, i) && !once) {
                setState(() => _elle = false);
              }
            },
          ),
        ],
        if (simdi == m.meals.length) _Simdi(saatGoster(dk)),
        if (gunYazi != null)
          Padding(
            padding: const EdgeInsets.fromLTRB(Olcu.kenar, 14, Olcu.kenar, 0),
            child: Text(context.sayi(gunYazi), style: ince(15)),
          )
        else if (!bugunAcik)
          Padding(
            padding: const EdgeInsets.fromLTRB(Olcu.kenar, 8, Olcu.kenar, 0),
            child: ProSatiri(
              context.m(
                'Bütün öğünler ve gramları Pro\'da',
                'Every meal with its amounts is in Pro',
              ),
              dokun: () => kapidanGec(context, Ozellik.bugunOgun),
            ),
          ),
      ],
    );
  }
}

const _sol = 82.0;

class _Simdi extends StatelessWidget {
  final String saat;
  const _Simdi(this.saat);
  @override
  Widget build(BuildContext context) => SizedBox(
    height: 30,
    child: Stack(
      children: [
        const PositionedDirectional(
          start: _sol - 1,
          top: 0,
          bottom: 0,
          width: 2,
          child: ColoredBox(color: Color(0x4DF3ECE0)),
        ),
        PositionedDirectional(
          start: _sol - 10,
          top: 13,
          width: 22,
          height: 4,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: Renk.mor2,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        ),
        PositionedDirectional(
          start: _sol + 24,
          top: 0,
          bottom: 0,
          child: Center(
            child: Text(
              context.m('Şimdi $saat', 'Now {0}', [saat]),
              style: yazi(14, k: 680, renk: Renk.lila, sat: 1),
            ),
          ),
        ),
      ],
    ),
  );
}

class _Ogun extends StatelessWidget {
  final Meal ogun;
  final bool yendi, acik, kilitli, tikKilitli, ilk, son;

  /// Sonraki öğüne kalan saat; aşağıdaki çentikler bu kadardır.
  final double bosluk;
  final VoidCallback ac, isaret;
  const _Ogun({
    required this.ogun,
    required this.yendi,
    required this.acik,
    required this.kilitli,
    required this.tikKilitli,
    required this.ilk,
    required this.son,
    required this.bosluk,
    required this.ac,
    required this.isaret,
  });

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final ad = mealSlotLabel(l, ogun.slot);
    return Stack(
      children: [
        PositionedDirectional(
          start: 0,
          top: 0,
          bottom: 0,
          width: _sol + 24,
          child: Stack(
            children: [
              Positioned.fill(
                child: Ayna(
                  child: CustomPaint(
                    painter: _CizgiBoya(yendi, ilk, son, bosluk),
                  ),
                ),
              ),
              PositionedDirectional(
                start: Olcu.kenar,
                top: 12,
                // "7:30 PM" çizginin üstüne binmesin.
                width: _sol - 14 - Olcu.kenar,
                child: MediaQuery.withClampedTextScaling(
                  maxScaleFactor: 1.05,
                  child: TekSatir(
                    saatGosterMetin(ogun.time),
                    dar(21, g: 74, renk: yendi ? Renk.ikinci : Renk.kemik),
                  ),
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: EdgeInsetsDirectional.fromSTEB(
            _sol + 24,
            0,
            0,
            son ? 6 : 8 + bosluk * 5,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Basilir(
                  dokun: ac,
                  gomul: 1,
                  etiket: ad,
                  child: Container(
                    color: const Color(0x00000000),
                    constraints: const BoxConstraints(minHeight: 48),
                    padding: const EdgeInsets.only(top: 10, bottom: 6),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text.rich(
                          TextSpan(
                            text: ad,
                            children: [
                              if (!kilitli)
                                TextSpan(
                                  text:
                                      '  ${context.m('${ogun.protein.round()}\u00A0g protein', '{0}\u00A0g protein', [ogun.protein.round()])}',
                                  style: yazi(
                                    14.5,
                                    k: 560,
                                    sat: 1.2,
                                    renk: Renk.ikinci,
                                  ),
                                ),
                            ],
                          ),
                          style: yazi(
                            18,
                            k: 700,
                            sat: 1.25,
                            renk: yendi ? Renk.ikinci : Renk.kemik,
                          ),
                        ),
                        if (!kilitli) const SizedBox(height: 4),
                        if (!kilitli)
                          AnimatedSize(
                            duration: Hareket.orta,
                            curve: Hareket.agir,
                            alignment: AlignmentDirectional.topStart,
                            child: acik
                                ? _Yiyecekler(ogun)
                                : Text(
                                    context.sayi(yiyecekler(context, ogun)),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: ince(15),
                                  ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
              Basilir(
                dokun: isaret,
                titre: false,
                secili: yendi,
                etiket: yendi
                    ? context.m('$ad, işareti kaldır', '{0}, untick', [ad])
                    : context.m('$ad, yedim', '{0}, eaten', [ad]),
                child: SizedBox(
                  width: 44 + Olcu.kenar,
                  height: 48,
                  child: Center(
                    child: tikKilitli && !yendi
                        ? const Simge(Cizim.kilit, boy: 18, renk: Renk.sonuk)
                        : Tik(acik: yendi),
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

class _Yiyecekler extends StatelessWidget {
  final Meal ogun;
  const _Yiyecekler(this.ogun);
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final i in ogun.items)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    context.sayi(foodLabel(l, i.food.id)),
                    style: yazi(16, k: 520, sat: 1.25),
                  ),
                ),
                const SizedBox(width: 10),
                Text(
                  context.sayi(amountLabel(l, i).replaceAll(' ', '\u00A0')),
                  style: yazi(15.5, k: 620, renk: Renk.ikinci, sat: 1.25),
                ),
              ],
            ),
          ),
        const SizedBox(height: 4),
      ],
    );
  }
}

/// Gün çizgisi: öğünde uzun çentik, sonraki öğüne kadar her saate bir kısa.
class _CizgiBoya extends CustomPainter {
  final bool yendi, ilk, son;
  final double saat;
  const _CizgiBoya(this.yendi, this.ilk, this.son, this.saat);
  @override
  void paint(Canvas canvas, Size s) {
    const y0 = 23.0;
    final c = Paint()..color = Renk.kemik.withValues(alpha: .3);
    canvas.drawRect(
      Rect.fromLTRB(_sol - 1, ilk ? y0 : 0, _sol + 1, son ? y0 : s.height),
      c,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(_sol - 9, y0 - 1.75, 20, 3.5),
        const Radius.circular(1.5),
      ),
      Paint()..color = yendi ? Renk.toprak : Renk.kemik,
    );
    if (son) return;
    final n = saat.floor();
    for (var i = 1; i < n; i++) {
      canvas.drawRect(
        Rect.fromLTWH(_sol - 5, y0 + (s.height) * i / saat - .75, 10, 1.5),
        c,
      );
    }
  }

  @override
  bool shouldRepaint(_CizgiBoya e) =>
      e.yendi != yendi || e.ilk != ilk || e.son != son || e.saat != saat;
}

/// [t] gününün menüsü: tek ve çift haftalar farklı.
DayMenu gunMenusu(BuildContext context, AppProvider p, DateTime t) =>
    buildDayMenu(
      hedefOku(p),
      profilOku(p).mealTimes,
      variant: t.weekday - 1 + (WeeklyPlan.isWeekB(t) ? 7 : 0),
      turkish: context.turkce,
    );
