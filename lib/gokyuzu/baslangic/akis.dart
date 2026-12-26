import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../l10n/app_localizations.dart';
import '../../providers/app_provider.dart';
import '../../utils/app_languages.dart';
import '../ekranlar/ayar_dil.dart' show dilYapragi;
import '../ekranlar/bildirim_saat.dart' show GunGogu;
import '../ekranlar/olc_direk.dart' show DirekResim;
import '../parcalar.dart';
import '../tema.dart';
import 'durum.dart';
import 'gok.dart';
import 'ortak.dart';
import 'sayfa_boy.dart';
import 'sayfa_boy_direk.dart' show BoyAleti;
import 'sayfa_giris.dart';
import 'sayfa_neden.dart';
import 'sayfa_ritim.dart';
import 'sonuc.dart';

/// Başlangıç soruları. Gök, geri düğmesi, cetvel, dil ve alt düğme yerinde
/// durur; yalnız sorunun kendisi kayar.
class BaslangicEkrani extends StatefulWidget {
  const BaslangicEkrani({super.key});
  @override
  State<BaslangicEkrani> createState() => _BaslangicEkraniState();
}

class _BaslangicEkraniState extends State<BaslangicEkrani> {
  late final _d = BaslangicDurum(context.read<AppProvider>());
  bool _hazir = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _d
      ..l = AppLocalizations.of(context)!
      ..hareketAz = MediaQuery.disableAnimationsOf(context);
    if (_hazir) return;
    _hazir = true;
    unawaited(DirekResim.yukle());
  }

  @override
  void dispose() {
    _d.dispose();
    super.dispose();
  }

  void _sonuca() {
    if (!mounted) return;
    _d.kaydet();
    Navigator.of(context).pushReplacement(
      PageRouteBuilder<void>(
        transitionDuration: const Duration(milliseconds: 600),
        pageBuilder: (_, _, _) => const SonucEkrani(),
        transitionsBuilder: (_, a, _, c) =>
            FadeTransition(opacity: a, child: c),
      ),
    );
  }

  /// Sıradaki sorunun görselleri bu soru dururken açılır; sayfa kayarken
  /// sonradan belirmesin.
  void _sonrakiniHazirla(BuildContext context, Soru s) {
    final durak = gokDuragi(Soru.values[s.index + 1]);
    if (durak != gokDuragi(s)) {
      unawaited(precacheImage(gokResmi(context, durak), context));
    }
    if (s == Soru.triedApps) unawaited(BoyAleti.hazirla());
    if (s == Soru.blockers) unawaited(GunGogu.yukle());
    if (s == Soru.dayPreview) {
      unawaited(
        precacheImage(
          const AssetImage('assets/gokyuzu/levha-boyum.webp'),
          context,
        ),
      );
    }
  }

  Widget _sayfa(BuildContext context, int i) {
    final s = Soru.values[i];
    if (s == Soru.analyzing) return const SizedBox.shrink();
    _sonrakiniHazirla(context, s);
    return ListenableBuilder(
      listenable: _d,
      builder: (_, _) => switch (s) {
        Soru.intro ||
        Soru.painHook ||
        Soru.budget ||
        Soru.gender ||
        Soru.name ||
        Soru.birthDate => girisSayfasi(s, _d),
        Soru.heightWeight ||
        Soru.parents ||
        Soru.ethnicity ||
        Soru.footSize ||
        Soru.pastHeights ||
        Soru.dreamHeight => boySayfasi(s, _d),
        Soru.goalDays ||
        Soru.workout ||
        Soru.sleep ||
        Soru.bedtime ||
        Soru.workoutTime ||
        Soru.meals ||
        Soru.protein ||
        Soru.calories => ritimSayfasi(s, _d),
        _ => nedenSayfasi(s, _d),
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final ust = MediaQuery.viewPaddingOf(context).top;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: Renk.zemin,
        body: ListenableBuilder(
          listenable: _d,
          // Sayfalar kendi dinleyicisiyle kurulur; bu dalda yeniden kurulmaz.
          child: PageView.builder(
            controller: _d.sayfa,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: Soru.values.length,
            itemBuilder: _sayfa,
          ),
          builder: (context, sayfalar) {
            final s = _d.soru;
            final hesap = s == Soru.analyzing;
            final soruda =
                s.index >= kIlkSoru.index && s.index <= kSonSoru.index;
            return PopScope(
              canPop: !soruda && !hesap,
              onPopInvokedWithResult: (gitti, _) {
                if (!gitti && soruda) _d.geri();
              },
              child: Stack(
                children: [
                  Positioned(
                    left: 0,
                    right: 0,
                    top: 0,
                    child: IgnorePointer(child: Gok(gokDuragi(s))),
                  ),
                  Positioned.fill(child: sayfalar!),
                  if (!hesap) ...[
                    _AltDugme(_d),
                    Positioned(
                      left: 12,
                      right: 12,
                      top: ust + 4,
                      height: 44,
                      child: Center(
                        child: ConstrainedBox(
                          // Tablette başlıkla aynı hizada.
                          constraints: const BoxConstraints(
                            maxWidth: Olcu.enGenis - 16,
                          ),
                          child: Row(
                            children: [
                              _Gorun(
                                soruda,
                                child: YuvarlakDugme(
                                  Cizim.geri,
                                  dokun: _d.geri,
                                  etiket: MaterialLocalizations.of(
                                    context,
                                  ).backButtonTooltip,
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: _Gorun(soruda, child: SoruCetveli(_d)),
                              ),
                              const SizedBox(width: 16),
                              const _DilDugmesi(),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ] else
                    Positioned.fill(child: analizSayfasi(_d, _sonuca)),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

/// Sönerek gelip giden parça; görünmezken dokunulmaz ve okunmaz.
class _Gorun extends StatelessWidget {
  final bool acik;
  final Widget child;
  const _Gorun(this.acik, {required this.child});
  @override
  Widget build(BuildContext context) => IgnorePointer(
    ignoring: !acik,
    child: ExcludeSemantics(
      excluding: !acik,
      child: AnimatedOpacity(
        opacity: acik ? 1 : 0,
        duration: MediaQuery.disableAnimationsOf(context)
            ? Duration.zero
            : const Duration(milliseconds: 260),
        child: child,
      ),
    ),
  );
}

/// Bütün sorularda aynı yerde duran düğme.
class _AltDugme extends StatelessWidget {
  final BaslangicDurum d;
  const _AltDugme(this.d);

  @override
  Widget build(BuildContext context) {
    final s = d.soru;
    // Bu üç sorunun kendi düğmeleri var.
    final var_ =
        s != Soru.pastHeights && s != Soru.rate && s != Soru.notifications;
    return Positioned(
      left: 0,
      right: 0,
      bottom: 0,
      child: _Gorun(
        var_,
        child: SoruDibi(
          child: AnaDugme(
            s == Soru.intro ? d.l.letsStart : d.l.continueBtn,
            key: const ValueKey('baslangic-devam'),
            dokun: d.devamEdilir ? d.ileri : null,
          ),
        ),
      ),
    );
  }
}

/// Dil: yuvarlak düğmede seçili dilin kısa adı.
class _DilDugmesi extends StatelessWidget {
  const _DilDugmesi();
  @override
  Widget build(BuildContext context) => Basilir(
    dokun: () => dilYapragi(context),
    etiket: AppLocalizations.of(context)!.selectLanguage,
    child: CustomPaint(
      painter: const YuzeyBoya(
        renkler: [Color(0x80101520), Color(0x80101520)],
        duraklar: null,
        kose: 22,
        isik: .24,
        golge: 0,
        altKoyu: 0,
      ),
      child: SizedBox(
        width: 44,
        height: 44,
        child: Center(
          child: Text(
            appLanguageFor(Localizations.localeOf(context))?.short ?? 'EN',
            textScaler: TextScaler.noScaling,
            style: dar(16, k: 750, g: 80),
          ),
        ),
      ),
    ),
  );
}

/// İlerleme: her çentik bu kişiye sorulan bir soru. Uzun çentikte gök
/// değişir. Mor işaret ağırca sıradaki soruya kayar.
class SoruCetveli extends StatelessWidget {
  final BaslangicDurum d;
  const SoruCetveli(this.d, {super.key});

  @override
  Widget build(BuildContext context) {
    final l = d.sorulanlar;
    var yer = l.lastIndexWhere((s) => s.index <= d.soru.index);
    if (yer < 0) yer = 0;
    return Semantics(
      value: '${yer + 1} / ${l.length}',
      child: TweenAnimationBuilder<double>(
        tween: Tween(end: yer.toDouble()),
        duration: MediaQuery.disableAnimationsOf(context)
            ? Duration.zero
            : const Duration(milliseconds: 700),
        curve: Hareket.agir,
        builder: (_, v, _) => CustomPaint(
          size: const Size(double.infinity, 44),
          painter: _CetvelBoya(v, [
            for (var i = 0; i < l.length; i++)
              i == 0 || gokDuragi(l[i]) != gokDuragi(l[i - 1]),
          ], Directionality.of(context) == TextDirection.rtl),
        ),
      ),
    );
  }
}

class _CetvelBoya extends CustomPainter {
  final double yer;
  final List<bool> uzun;
  final bool ters;
  const _CetvelBoya(this.yer, this.uzun, this.ters);

  @override
  void paint(Canvas c, Size z) {
    const pay = 3.0;
    final n = uzun.length;
    if (n < 2) return;
    final ara = (z.width - 2 * pay) / (n - 1);
    double x(double i) {
      final v = pay + i * ara;
      return ters ? z.width - v : v;
    }

    final alt = z.height / 2 + 9;
    final p = Paint();
    for (var i = 0; i < n; i++) {
      final g = (yer - i + .5).clamp(0.0, 1.0);
      final h = uzun[i] ? 15.0 : 9.0;
      p.color = Renk.kemik.withValues(alpha: .36 + .64 * g);
      c.drawRect(Rect.fromLTWH(x(i.toDouble()) - .9, alt - h, 1.8, h), p);
    }
    p.color = Renk.mor2;
    c.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(x(yer) - 2.25, alt - 21, 4.5, 24),
        const Radius.circular(2.25),
      ),
      p,
    );
  }

  @override
  bool shouldRepaint(_CetvelBoya e) =>
      e.yer != yer || e.ters != ters || e.uzun.length != uzun.length;
}
