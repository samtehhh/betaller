import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../providers/app_provider.dart';
import '../../services/uyanik.dart';
import '../../utils/daily_targets.dart';
import '../../utils/exercise_guides.dart';
import '../../utils/haptics.dart';
import '../kilit.dart';
import '../parcalar.dart';
import '../tema.dart';
import 'antrenman_bitis.dart';
import 'antrenman_cetvel.dart';
import 'antrenman_gorsel.dart';
import 'antrenman_motor.dart';
import 'antrenman_yaprak.dart';
import 'plan_parca.dart';

/// Antrenman: video bütün ekran, sağda akan cetvel, altta dev sayaç.
/// [bitince] her hareketin son setinden sonra bir kez çağrılır.
class AntrenmanEkrani extends StatefulWidget {
  final List<MoveDose> hareketler;
  final String baslik;
  final Set<String> biten;

  /// Günün antrenmanı: ücretsiz gün bitince uzun aradan sonra kapanır.
  final bool kapili;
  final ValueChanged<String> bitince;
  const AntrenmanEkrani({
    super.key,
    required this.hareketler,
    required this.baslik,
    this.biten = const {},
    this.kapili = false,
    required this.bitince,
  });

  @override
  State<AntrenmanEkrani> createState() => AntrenmanEkraniState();
}

@visibleForTesting
class AntrenmanEkraniState extends State<AntrenmanEkrani>
    with SingleTickerProviderStateMixin, WidgetsBindingObserver {
  late final AntrenmanMotoru motor;
  late final Ticker _t;
  Duration _son = Duration.zero;
  late final int _seriBas;
  bool _bittiIslendi = false;
  DateTime? _gitti;

  @override
  void initState() {
    super.initState();
    _seriBas = context.read<AppProvider>().streak;
    motor = AntrenmanMotoru(
      hareketler: widget.hareketler,
      biten: widget.biten,
      bitince: widget.bitince,
      tik: _tik,
    )..addListener(_degisti);
    WidgetsBinding.instance.addObserver(this);
    _t = createTicker(_adim)..start();
    unawaited(AntrenmanSesi.oku());
    Uyanik.tut(!motor.duruyor);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _t.dispose();
    Uyanik.tut(false);
    motor
      ..removeListener(_degisti)
      ..dispose();
    super.dispose();
  }

  void _adim(Duration g) {
    final sn = (g - _son).inMicroseconds / 1e6;
    _son = g;
    // Takılan bir kare sayacı geri bırakmasın, ama uyuyan ekran da
    // seti bir anda bitirmesin.
    motor.ilerle(math.min(sn, 1));
  }

  void _tik(int kalan) {
    if (kalan > 0) {
      Haptics.select();
    } else {
      motor.evre == Evre.sure ? Haptics.success() : Haptics.impact();
    }
    if (AntrenmanSesi.acik.value) {
      unawaited(SystemSound.play(SystemSoundType.click).catchError((_) {}));
    }
  }

  void _degisti() {
    Uyanik.tut(motor.evre != Evre.bitti && !motor.duruyor);
    if (motor.evre != Evre.bitti || _bittiIslendi) return;
    _bittiIslendi = true;
    _t.stop();
    unawaited(Haptics.celebrate());
    final p = context.read<AppProvider>();
    if (motor.hepsiBitti) p.noteReviewMoment(ReviewMoment.workout);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed) {
      _gitti ??= DateTime.now();
      motor.duraklat(true);
      return;
    }
    // Ücretsiz gün sürerken başlayan antrenman biter; bırakılıp sonra
    // dönülürse kapanır.
    final ara = DateTime.now().difference(_gitti ?? DateTime.now());
    _gitti = null;
    if (!widget.kapili ||
        motor.evre == Evre.bitti ||
        ara < const Duration(minutes: 30) ||
        acikMi(context, Ozellik.antrenman, dinle: false)) {
      return;
    }
    final yol = ModalRoute.of(context);
    if (yol != null) {
      Navigator.of(context)
        ..popUntil((r) => r == yol)
        ..pop();
    }
  }

  /// Üstte bir yaprak varken sayaç bekler, kapanınca kaldığı yerden sürer.
  Future<T?> _dururken<T>(Future<T?> Function() ac) async {
    final akiyordu = !motor.duruyor;
    motor.duraklat(true);
    final r = await ac();
    if (mounted && akiyordu) motor.duraklat(false);
    return r;
  }

  Future<void> _cik() async {
    if (motor.evre == Evre.bitti) {
      Navigator.of(context).pop();
      return;
    }
    final akiyordu = !motor.duruyor;
    motor.duraklat(true);
    final s = await cikisYapragi(context, biten: motor.buOturum.length);
    if (!mounted) return;
    switch (s) {
      case Cikis.cik:
        Navigator.of(context).pop();
      case Cikis.bitir:
        motor.bitir();
      case null:
        if (akiyordu) motor.duraklat(false);
    }
  }

  Future<void> _liste() async {
    final i = await _dururken(() => hareketListesi(context, motor));
    if (i != null && mounted) motor.hareketeGit(i);
  }

  @override
  Widget build(BuildContext context) => PopScope(
    canPop: false,
    onPopInvokedWithResult: (cikti, _) {
      if (!cikti) unawaited(_cik());
    },
    child: AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light.copyWith(
        statusBarColor: Colors.transparent,
        systemNavigationBarColor: Renk.zemin,
      ),
      child: Scaffold(
        backgroundColor: Renk.zemin,
        body: ListenableBuilder(
          listenable: motor,
          builder: (context, _) => AnimatedSwitcher(
            duration: Hareket.orta,
            child: motor.evre == Evre.bitti
                ? AntrenmanBitis(
                    key: const ValueKey('bitis'),
                    baslik: widget.baslik,
                    motor: motor,
                    seriBas: _seriBas,
                    kapat: () => Navigator.of(context).pop(),
                  )
                : _sahne(context),
          ),
        ),
      ),
    ),
  );

  Widget _sahne(BuildContext context) {
    final z = MediaQuery.sizeOf(context);
    final ust = MediaQuery.viewPaddingOf(context).top;
    final altPay = math.max(MediaQuery.viewPaddingOf(context).bottom, 10.0);
    final panel = altPay + 292;
    final cetUst = ust + 66;
    return Stack(
      key: const ValueKey('sahne'),
      fit: StackFit.expand,
      children: [
        AntrenmanGorseli(
          id: motor.hareket.routineId,
          oynasin: !motor.duruyor,
          ust: ust + 62,
          alt: z.height - panel - 4,
        ),
        // Dinlenirken ve dururken görüntü geri çekilir.
        IgnorePointer(
          child: AnimatedOpacity(
            duration: Hareket.orta,
            opacity: motor.duruyor
                ? .42
                : motor.evre == Evre.dinlen || motor.evre == Evre.taraf
                ? .3
                : 0,
            child: const ColoredBox(color: Renk.zemin),
          ),
        ),
        _Ortu(ust: ust, panel: panel),
        PositionedDirectional(
          end: 0,
          top: cetUst,
          width: 100,
          height: math.min(400, z.height - panel - cetUst - 12),
          child: AntrenmanCetveli(motor),
        ),
        Positioned(
          left: 12,
          right: 12,
          top: ust + 4,
          child: _UstSira(motor: motor, cik: _cik, liste: _liste),
        ),
        Positioned(
          left: 0,
          right: 0,
          bottom: altPay + 12,
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: Olcu.enGenis),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: Olcu.kenar),
                child: _AltPanel(
                  motor: motor,
                  nasil: () =>
                      _dururken(() => nasilYapragi(context, motor.hareket)),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// Yazıların arkasındaki koyuluk: üstte, altta ve cetvelin altında.
class _Ortu extends StatelessWidget {
  final double ust, panel;
  const _Ortu({required this.ust, required this.panel});

  @override
  Widget build(BuildContext context) => IgnorePointer(
    child: Stack(
      children: [
        Positioned(
          left: 0,
          right: 0,
          top: 0,
          height: ust + 78,
          child: const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xE60F131A),
                  Color(0x9E0F131A),
                  Color(0x000F131A),
                ],
                stops: [0, .5, 1],
              ),
            ),
          ),
        ),
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          height: panel + 108,
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
                colors: const [
                  Renk.zemin,
                  Renk.zemin,
                  Color(0xDB0F131A),
                  Color(0x000F131A),
                ],
                stops: [0, 130 / (panel + 108), 250 / (panel + 108), 1],
              ),
            ),
          ),
        ),
        const PositionedDirectional(
          end: 0,
          top: 0,
          bottom: 0,
          width: 136,
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: AlignmentDirectional.centerEnd,
                end: AlignmentDirectional.centerStart,
                colors: [
                  Color(0xC70F131A),
                  Color(0x8C0F131A),
                  Color(0x000F131A),
                ],
                stops: [0, .45, 1],
              ),
            ),
          ),
        ),
      ],
    ),
  );
}

class _UstSira extends StatelessWidget {
  final AntrenmanMotoru motor;
  final VoidCallback cik, liste;
  const _UstSira({required this.motor, required this.cik, required this.liste});

  @override
  Widget build(BuildContext context) {
    final n = motor.hareketler.length;
    return Row(
      children: [
        YuvarlakDugme(
          Cizim.kapat,
          etiket: context.m('Kapat', 'Close'),
          dokun: cik,
        ),
        const Spacer(),
        YuvarlakDugme(
          Cizim.geri,
          etiket: context.m('Önceki hareket', 'Previous move'),
          dokun: motor.geri,
        ),
        Basilir(
          dokun: liste,
          etiket: context.m(
            'Hareket ${motor.sira + 1}, $n hareketten. Listeyi aç',
            'Move {0} of {1}. Open the list',
            [motor.sira + 1, n],
          ),
          child: SizedBox(
            width: 82,
            height: 44,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  context.sayi('${motor.sira + 1} / $n'),
                  style: dar(21, k: 750, g: 78, sat: 1.05),
                ),
                const SizedBox(height: 5),
                // Her hareket bir çentik: biten dolu, şimdiki mor.
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    for (var i = 0; i < n; i++)
                      Container(
                        width: math.min(9, 66 / n - 3),
                        height: 3,
                        margin: const EdgeInsets.symmetric(horizontal: 1.5),
                        color: i == motor.sira
                            ? Renk.mor2
                            : motor.biten.contains(
                                motor.hareketler[i].routineId,
                              )
                            ? Renk.kemik
                            : Renk.kemik.withValues(alpha: .32),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ),
        YuvarlakDugme(
          Cizim.ileri,
          etiket: context.m('Hareketi geç', 'Skip this move'),
          dokun: motor.hareketiGec,
        ),
      ],
    );
  }
}

class _AltPanel extends StatelessWidget {
  final AntrenmanMotoru motor;
  final VoidCallback nasil;
  const _AltPanel({required this.motor, required this.nasil});

  /// Hareketin adımlarından, dozu tekrar etmeyen kısa bir cümle. Her sette
  /// bir sonraki adım gelir.
  String _ipucu(BuildContext context) {
    final g = exerciseGuide(
      motor.hareket.routineId,
      moveTextKey(Localizations.localeOf(context)),
    );
    if (g == null) return '';
    final l = g.steps.where((s) => !s.contains(RegExp(r'\d'))).toList();
    if (l.isEmpty) return g.tip;
    final kisa = l.where((s) => s.length <= 74).toList();
    final h = kisa.isEmpty ? l : kisa;
    return h[(motor.set + motor.taraf) % h.length];
  }

  @override
  Widget build(BuildContext context) {
    final m = motor;
    final ad = hareketAdi(context, m.hareket.routineId);
    final (baslik_, alt) = switch (m.evre) {
      Evre.dinlen => (
        context.m('Dinlen', 'Rest'),
        m.set > 0
            ? context.m(
                'Sırada set ${m.set + 1}, ${setYaz(context, m.hareket)}',
                'Next: set {0}, {1}',
                [m.set + 1, setYaz(context, m.hareket)],
              )
            : context.m(
                'Sırada $ad, ${dozYaz(context, m.hareket)}',
                'Next: {0}, {1}',
                [ad, dozYaz(context, m.hareket)],
              ),
      ),
      Evre.taraf => (
        context.m('Taraf değiştir', 'Switch sides'),
        context.m(
          'Öbür tarafta da ${setYaz(context, m.hareket)}',
          'Same again: {0}',
          [setYaz(context, m.hareket)],
        ),
      ),
      _ => (ad, _ipucu(context)),
    };
    final hareketYazisi = m.evre != Evre.dinlen && m.evre != Evre.taraf;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        AnimatedSwitcher(
          duration: Hareket.kisa,
          layoutBuilder: (a, b) => Stack(
            alignment: AlignmentDirectional.bottomStart,
            children: [...b, ?a],
          ),
          child: Column(
            key: ValueKey('$baslik_|$alt'),
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsetsDirectional.only(end: 60),
                child: Text(
                  baslik_,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: dar(baslik_.length > 22 ? 28 : 34, k: 800, g: 68),
                ),
              ),
              Basilir(
                dokun: hareketYazisi ? nasil : null,
                gomul: 1,
                etiket: context.m('Nasıl yapılır', 'How to do it'),
                child: Padding(
                  padding: const EdgeInsetsDirectional.fromSTEB(0, 6, 40, 6),
                  child: Text.rich(
                    TextSpan(
                      text: alt,
                      children: [
                        if (hareketYazisi)
                          TextSpan(
                            text:
                                '  ${context.m('Nasıl\u00A0yapılır?', 'How\u00A0to')}',
                            style: yazi(15, k: 650, renk: Renk.lila),
                          ),
                      ],
                    ),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: yazi(16, renk: const Color(0xFFDDD8CE), sat: 1.3),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        SizedBox(
          height: 100,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(child: _Sayac(m)),
              const SizedBox(width: 12),
              _Setler(m),
            ],
          ),
        ),
        const SizedBox(height: 18),
        _dugmeler(context),
      ],
    );
  }

  Widget _dugmeler(BuildContext context) {
    final m = motor;
    final (
      (String, VoidCallback) a,
      (String, VoidCallback) b,
    ) = switch (m.evre) {
      Evre.hazir => (
        (context.m('Hemen başla', 'Start now'), m.hemenBasla),
        m.duruyor
            ? (context.m('Devam et', 'Resume'), () => m.duraklat())
            : (context.m('Bekle', 'Wait'), () => m.duraklat()),
      ),
      Evre.taraf => (
        (context.m('Hazırım', 'Ready'), m.hemenBasla),
        m.duruyor
            ? (context.m('Devam et', 'Resume'), () => m.duraklat())
            : (context.m('Bekle', 'Wait'), () => m.duraklat()),
      ),
      Evre.dinlen => (
        (context.m('Dinlenmeyi geç', 'Skip rest'), m.hemenBasla),
        (context.m('+15 sn', '+15 s'), () => m.dinlenmeUzat()),
      ),
      Evre.tekrar => (
        (
          m.ikiTaraf && m.taraf == 0
              ? context.m('Bu taraf tamam', 'This side done')
              : context.m('Yaptım', 'Done'),
          m.isiBitir,
        ),
        (
          m.duruyor
              ? context.m('Devam et', 'Resume')
              : context.m('Duraklat', 'Pause'),
          () => m.duraklat(),
        ),
      ),
      _ => (
        (
          m.duruyor
              ? context.m('Devam et', 'Resume')
              : context.m('Duraklat', 'Pause'),
          () => m.duraklat(),
        ),
        (
          m.ikiTaraf && m.taraf == 0
              ? context.m('Öbür taraf', 'Other side')
              : m.sonSet
              ? context.m('Bitir', 'Finish')
              : context.m('Sonraki set', 'Next set'),
          m.isiBitir,
        ),
      ),
    };
    return Row(
      children: [
        Expanded(flex: 3, child: AnaDugme(a.$1, dokun: a.$2)),
        const SizedBox(width: 10),
        Expanded(
          flex: 2,
          child: IkinciDugme(
            b.$1,
            dokun: b.$2,
            yuk: 56,
            punto: 16,
            kose: Olcu.dugmeKose,
            genis: true,
          ),
        ),
      ],
    );
  }
}

/// 136 puntoluk sayaç. Sürede kalan saniye, tekrarda hedef tekrar.
class _Sayac extends StatelessWidget {
  final AntrenmanMotoru m;
  const _Sayac(this.m);

  @override
  Widget build(BuildContext context) => FittedBox(
    fit: BoxFit.scaleDown,
    alignment: AlignmentDirectional.bottomStart,
    child: ValueListenableBuilder<double>(
      valueListenable: m.kalan,
      builder: (context, v, _) {
        final tekrar = m.evre == Evre.tekrar;
        final sn = v.ceil();
        final uzun = !tekrar && m.toplam >= 120;
        final sayi = tekrar
            ? '${m.hareket.amount}'
            : uzun
            ? '${sn ~/ 60}:${(sn % 60).toString().padLeft(2, '0')}'
            : '$sn';
        return SizedBox(
          height: 100,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Transform.translate(
                offset: const Offset(-4, 0),
                child: Text(
                  context.sayi(sayi),
                  maxLines: 1,
                  textScaler: TextScaler.noScaling,
                  style: yazi(136, k: 850, g: 64, sat: .735),
                  textHeightBehavior: const TextHeightBehavior(
                    leadingDistribution: TextLeadingDistribution.even,
                  ),
                ),
              ),
              const SizedBox(width: 4),
              if (!uzun)
                Text(
                  tekrar
                      ? context.m('tekrar', 'reps')
                      : m.evre == Evre.hazir
                      ? context.m('sn sonra', 's to go')
                      : context.m('sn', 's'),
                  style: yazi(20, k: 650, sat: 1),
                ),
            ],
          ),
        );
      },
    ),
  );
}

class _Setler extends StatelessWidget {
  final AntrenmanMotoru m;
  const _Setler(this.m);

  @override
  Widget build(BuildContext context) {
    final n = m.setSayisi;
    final evre = m.evre;
    if (m.hareket.kind == DoseKind.session) return const SizedBox.shrink();
    final taraf = m.ikiTaraf
        ? m.taraf == 0
              ? context.m('birinci taraf', 'first side')
              : context.m('öbür taraf', 'other side')
        : null;
    if (n > 4) {
      return Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            context.sayi(
              '${context.m('Set ${m.set + 1}', 'Set {0}', [m.set + 1])} / $n',
            ),
            style: yazi(15, k: 600, sat: 1.2),
          ),
          const SizedBox(height: 9),
          BirimDirek(dolu: m.set, hedef: n, en: math.min(120, n * 12), yuk: 13),
        ],
      );
    }
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        for (var i = 0; i < n; i++)
          Padding(
            padding: EdgeInsets.only(top: i == 0 ? 0 : 9),
            child: Text(
              i < m.set
                  ? context.m('Set ${i + 1}, bitti', 'Set {0}, done', [i + 1])
                  : i == m.set && taraf != null && evre != Evre.dinlen
                  ? context.sayi(
                      '${context.m('Set ${i + 1}', 'Set {0}', [i + 1])}, $taraf',
                    )
                  : context.sayi(
                      '${context.m('Set ${i + 1}', 'Set {0}', [i + 1])}, ${setYaz(context, m.hareket)}',
                    ),
              style: yazi(
                15,
                k: 600,
                sat: 1.2,
                renk: i < m.set
                    ? Renk.ikinci
                    : i == m.set
                    ? Renk.kemik
                    : Renk.sonuk,
              ),
            ),
          ),
      ],
    );
  }
}
