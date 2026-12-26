import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../l10n/app_localizations.dart';
import '../../providers/app_provider.dart';
import '../../utils/calculations.dart';
import '../../utils/daily_targets.dart';
import '../../utils/haptics.dart';
import '../../utils/num_format.dart';
import '../../widgets/height_silhouette.dart';
import '../ekranlar/paywall_sahne.dart' show Sonuc;
import '../ekranlar/rutin_kur_simge.dart';
import '../kilit.dart';
import '../parcalar.dart';
import '../tema.dart';
import 'durum.dart';
import 'ortak.dart';
import 'sonuc_direk.dart';
import 'sonuc_sahne.dart';

export 'sonuc_analiz.dart' show analizSayfasi;

/// Soruların karşılığı. Profil bu ekrandan önce kaydedilmiştir. Sayı, tahminin
/// uygulamadaki kuralına uyar ([Ozellik.tahmin]): ücretsizse burada da açıktır.
/// Pro değilse düğme önce Pro sayfasını, o kapanınca uygulamayı açar.
class SonucEkrani extends StatefulWidget {
  const SonucEkrani({super.key});

  /// true ise Pro olmayanda sayıların yerinde buğu durur (eski sürümdeki gibi).
  static bool? kilitle;

  @override
  State<SonucEkrani> createState() => _SonucEkraniState();
}

class _SonucEkraniState extends State<SonucEkrani> {
  final _gecis = SonucGecisi();
  final _k = ScrollController();
  final _y = ValueNotifier<double>(0);
  Timer? _titre;

  @override
  void initState() {
    super.initState();
    _k.addListener(() => _y.value = _k.offset);
    _titre = Timer(const Duration(milliseconds: 1500), Haptics.impact);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) context.read<AppProvider>().completeJourneyStep(0);
    });
  }

  @override
  void dispose() {
    _titre?.cancel();
    _k.dispose();
    _y.dispose();
    super.dispose();
  }

  bool get _kilitli =>
      !context.read<AppProvider>().isPremium &&
      (SonucEkrani.kilitle ?? !acikMi(context, Ozellik.tahmin, dinle: false));

  Future<void> _gec() async {
    final alindi = await _gecis.gec(context, kal: _kilitli);
    // Pro alındı: sayı açılıyor, kişi onu görsün.
    if (alindi && mounted && _k.hasClients) {
      await _k.animateTo(0, duration: Hareket.uzun, curve: Hareket.agir);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final p = context.watch<AppProvider>();
    final pr = p.profile, t = p.prediction;
    final kilitli = _kilitli;
    if (pr == null || t == null) return const Scaffold();
    final u = p.units, inc = u.imperialHeight;
    final boy = p.latestHeight, son = p.potentialHeight;
    final sonuc = Sonuc.oku(context, p);
    final dip = MediaQuery.paddingOf(context).bottom + 8;
    String bol(String s) => s.replaceAll(' ', '\u00A0');
    final eksik = Calculations.unknownParents(pr);
    final hayal = p.dreamHeight;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: Renk.zemin,
        body: Stack(
          children: [
            Positioned.fill(
              child: SingleChildScrollView(
                controller: _k,
                child: Column(
                  children: [
                    SonucSahnesi(
                      baslik_: l.journeyDataDoneTitle,
                      alt: kilitli
                          ? l.rsLockedSubtitle
                          : l.journeyDataDoneSubtitle,
                      sonuc: sonuc,
                      kilitli: kilitli,
                      inc: inc,
                      aralik: (
                        bol(u.formatHeightCompact(t.minHeight)),
                        bol(u.formatHeightCompact(math.max(t.maxHeight, son))),
                      ),
                      bas: boy,
                      son: son,
                      yaz: u.formatHeightAxis,
                      dokun: kilitli ? _gec : null,
                    ),
                    Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(
                          maxWidth: Olcu.enGenis,
                        ),
                        child: Padding(
                          padding: EdgeInsets.fromLTRB(
                            Olcu.kenar,
                            22,
                            Olcu.kenar,
                            math.max(16, dip) + 56 + 30 + 28,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              BoyDiregi(
                                key: ValueKey(kilitli),
                                simdi: DirekIzi(
                                  cm: boy,
                                  ad: cumle(context, l.silNow),
                                  deger: bol(u.formatHeightCompact(boy)),
                                ),
                                // Kilitliyken çizimden de sayı okunmaz: üst
                                // çizgi herkeste aynı yerde.
                                ust: DirekIzi(
                                  cm: kilitli ? boy + 7 : son,
                                  ad: cumle(context, l.silPotential),
                                  deger: kilitli
                                      ? kCensored
                                      : inc
                                      ? sonuc.sayi
                                      : '${sonuc.sayi}\u00A0${birimL('cm')}',
                                ),
                                yan: kilitli || hayal == null || hayal <= boy
                                    ? null
                                    : DirekIzi(
                                        cm: hayal,
                                        ad: l.obBuiltGoal,
                                        deger: bol(
                                          u.formatHeightCompact(hayal),
                                        ),
                                      ),
                                fark: kilitli
                                    ? '+$kCensored'
                                    : son - boy < .5
                                    ? null
                                    : bol(p.formatHeightDelta(son - boy)),
                                inc: inc,
                                yuk: 268,
                                punto: 46,
                              ),
                              const SizedBox(height: 14),
                              _Yasit(
                                metin: l.resultPercentile(
                                  kilitli ? kCensored : '${p.peerPercentile}',
                                ),
                                yer: kilitli ? null : p.peerPercentile,
                                kalan: kilitli || son - boy >= .5
                                    ? l.resultGrowthLeft(
                                        kilitli
                                            ? kCensored
                                            : bol(
                                                p.formatHeightDelta(son - boy),
                                              ),
                                      )
                                    : null,
                              ),
                              const SizedBox(height: 32),
                              _Plan(p, kilitli: kilitli),
                              const SizedBox(height: 28),
                              _Adimlar(p.journeyProgress),
                              if (eksik > 0) ...[
                                const SizedBox(height: 18),
                                Text(
                                  context.sayi(
                                    eksik == 2
                                        ? l.resultNoParentsNote
                                        : l.resultNoParentNote,
                                  ),
                                  key: const ValueKey('result-no-parents-note'),
                                  style: ince(14.5),
                                ),
                              ],
                              const SizedBox(height: 14),
                              Text(
                                context.sayi(
                                  eksik > 0
                                      ? l.resultFootnoteEstimated
                                      : l.resultFootnote,
                                ),
                                style: yazi(
                                  13,
                                  renk: const Color(0xFF9A9DA3),
                                  sat: 1.45,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            _Perde(_y),
            // Alt yazının arkasından içerik geçmesin.
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              height: math.max(16, dip) + 56 + 72,
              child: const IgnorePointer(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Color(0x000F131A),
                        Color(0xF00F131A),
                        Renk.zemin,
                      ],
                      stops: [0, .2, .3],
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: SoruDibi(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _Siradaki(l.journeyStep2Title),
                    const SizedBox(height: 10),
                    AnaDugme(
                      kilitli ? l.rsUnlock : l.journeyContinue,
                      dokun: _gec,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Kaydırınca durum çubuğunun altını kapatır.
class _Perde extends StatelessWidget {
  final ValueNotifier<double> y;
  const _Perde(this.y);
  @override
  Widget build(BuildContext context) {
    final yuk = MediaQuery.viewPaddingOf(context).top;
    return Positioned(
      left: 0,
      right: 0,
      top: 0,
      height: yuk + 18,
      child: IgnorePointer(
        child: ValueListenableBuilder<double>(
          valueListenable: y,
          builder: (_, v, _) {
            final g = yumusak(v, 4, 60);
            if (g == 0) return const SizedBox.shrink();
            return DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Renk.zemin.withValues(alpha: g),
                    Renk.zemin.withValues(alpha: g * .94),
                    Renk.zemin.withValues(alpha: 0),
                  ],
                  stops: const [0, .7, 1],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

/// Düğmenin götürdüğü adım.
class _Siradaki extends StatelessWidget {
  final String ad;
  const _Siradaki(this.ad);
  @override
  Widget build(BuildContext context) => Row(
    mainAxisAlignment: MainAxisAlignment.center,
    crossAxisAlignment: CrossAxisAlignment.baseline,
    textBaseline: TextBaseline.alphabetic,
    children: [
      Text('2', style: dar(20, renk: Renk.lila)),
      const SizedBox(width: 8),
      Flexible(
        child: Text(
          context.sayi(ad),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: yazi(15, k: 620, sat: 1.1),
        ),
      ),
    ],
  );
}

/// Yaşıtların arasındaki yer: 100 kişilik sıra, mor çizgi sensin.
class _Yasit extends StatelessWidget {
  final String metin;
  final int? yer;
  final String? kalan;
  const _Yasit({required this.metin, required this.yer, required this.kalan});

  @override
  Widget build(BuildContext context) => Kart(
    dis: EdgeInsets.zero,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CensoredText(metin, style: yazi(17, k: 680, sat: 1.3)),
        const SizedBox(height: 16),
        ExcludeSemantics(
          child: TweenAnimationBuilder<double>(
            tween: Tween(
              begin: MediaQuery.disableAnimationsOf(context)
                  ? (yer ?? 0).toDouble()
                  : 0,
              end: (yer ?? 0).toDouble(),
            ),
            duration: const Duration(milliseconds: 1400),
            curve: Hareket.agir,
            builder: (_, v, _) => CustomPaint(
              size: const Size(double.infinity, 48),
              painter: _YasitBoya(yer == null ? null : v),
            ),
          ),
        ),
        if (kalan != null) ...[
          const SizedBox(height: 14),
          const SizedBox(
            height: 1,
            width: double.infinity,
            child: ColoredBox(color: Color(0x1FF1EADD)),
          ),
          const SizedBox(height: 14),
          CensoredText(kalan!, style: yazi(17, k: 680, sat: 1.3)),
        ],
      ],
    ),
  );
}

class _YasitBoya extends CustomPainter {
  final double? yer;
  const _YasitBoya(this.yer);

  @override
  void paint(Canvas c, Size z) {
    const pay = 2.0;
    double x(double v) => pay + v / 100 * (z.width - 2 * pay);
    final p = Paint();
    for (var i = 0; i <= 100; i += 2) {
      final uzun = i % 50 == 0, orta = i % 10 == 0;
      final gecti = yer != null && i <= yer!;
      p.color = Renk.kemik.withValues(
        alpha: gecti
            ? 1
            : uzun
            ? .7
            : .3,
      );
      final h = uzun
          ? 24.0
          : orta
          ? 17.0
          : 10.0;
      c.drawRect(Rect.fromLTWH(x(i.toDouble()) - .8, 26 - h, 1.6, h), p);
    }
    for (final i in const [0, 50, 100]) {
      final t = TextPainter(
        text: TextSpan(
          text: '$i',
          style: yazi(13, k: 580, renk: Renk.ikinci, sat: 1),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      t.paint(
        c,
        Offset(
          (x(i.toDouble()) - t.width / 2).clamp(0.0, z.width - t.width),
          33,
        ),
      );
      t.dispose();
    }
    if (yer case final y?) {
      c.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(x(y) - 2.25, 0, 4.5, 29),
          const Radius.circular(2.25),
        ),
        p..color = Renk.mor2,
      );
    }
  }

  @override
  bool shouldRepaint(_YasitBoya e) => e.yer != yer;
}

/// Cevaplardan çıkan üç söz: antrenman, protein, uyku.
class _Plan extends StatelessWidget {
  final AppProvider p;
  final bool kilitli;
  const _Plan(this.p, {required this.kilitli});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final pr = p.profile!, c = p.onboardingAnswers;
    final is_ = c['weeklyWorkout'] as String? ?? '';
    final t = DailyTargets.forProfile(
      pr,
      weeklyWorkout: is_,
      meals: pr.mealTimes.length,
    );
    final plan = WeeklyPlan.forAnswers(
      weeklyWorkout: is_,
      age: pr.age,
      trainPlace: c['trainPlace'] == 'gym' ? 'gym' : 'home',
    );
    final uyku = t.sleepH.fixedL(t.sleepH % 1 == 0 ? 0 : 1);
    final satir = <(Widget, String)>[
      (
        const RutinSimge('💪', boy: 23, renk: Color(0xFFC9C5BC), kalin: 1.9),
        l.planPreviewTraining(plan.trainingDays),
      ),
      (
        const Simge(Cizim.tabak, boy: 23, renk: Color(0xFFC9C5BC)),
        l.planPreviewProtein(t.proteinG),
      ),
      (
        const Simge(Cizim.uyku, boy: 23, renk: Color(0xFFC9C5BC)),
        l.planPreviewSleep(uyku),
      ),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(context.sayi(l.planPreviewTitle), style: baslik(24)),
        const SizedBox(height: 6),
        for (final (i, (simge, metin)) in satir.indexed) ...[
          if (i > 0)
            const SizedBox(
              height: 1,
              width: double.infinity,
              child: ColoredBox(color: Color(0x1FF1EADD)),
            ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 13),
            child: Row(
              children: [
                simge,
                const SizedBox(width: 16),
                Expanded(
                  child: CensoredText(
                    kilitli ? censorDigits(metin) : metin,
                    style: yazi(16, k: 600, sat: 1.3),
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

/// Açılışta söylenen üç adım; ilki burada işaretlenir.
class _Adimlar extends StatelessWidget {
  final int biten;
  const _Adimlar(this.biten);

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final adimlar = [
      (l.journeyStep1Title, l.journeyStep1Desc),
      (l.journeyStep2Title, l.journeyStep2Desc),
      (l.journeyStep3Title, l.journeyStep3Desc),
    ];
    return Column(
      children: [
        for (final (i, (ad, metin)) in adimlar.indexed) ...[
          const SizedBox(
            height: 1,
            width: double.infinity,
            child: ColoredBox(color: Color(0x1FF1EADD)),
          ),
          MergeSemantics(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 42,
                    height: 44,
                    child: Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: i < biten || i == 0
                          ? Tik(acik: i < biten, boy: 28)
                          : Text(
                              context.sayi('${i + 1}'),
                              textScaler: TextScaler.noScaling,
                              style: dar(
                                44,
                                renk: i == biten
                                    ? Renk.kemik
                                    : const Color(0xFF6A7280),
                                sat: .95,
                              ),
                            ),
                    ),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                context.sayi(ad),
                                style: yazi(17, k: 700, sat: 1.25),
                              ),
                            ),
                            if (i <= biten) ...[
                              const SizedBox(width: 10),
                              Text(
                                cumle(
                                  context,
                                  i < biten ? l.journeyDone : l.journeyNow,
                                ),
                                style: yazi(
                                  15,
                                  k: 650,
                                  renk: i < biten ? Renk.ikinci : Renk.lila,
                                  sat: 1.25,
                                ),
                              ),
                            ],
                          ],
                        ),
                        const SizedBox(height: 1),
                        Text(context.sayi(metin), style: ince(14.5)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }
}
