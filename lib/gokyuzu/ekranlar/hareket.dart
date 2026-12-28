import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:provider/provider.dart';

import '../../l10n/app_localizations.dart';
import '../../models/routine.dart';
import '../../providers/app_provider.dart';
import '../../services/uyanik.dart';
import '../../utils/daily_targets.dart';
import '../../utils/exercise_guides.dart';
import '../../utils/localized_data.dart';
import '../../utils/move_catalog.dart';
import '../eylem.dart';
import '../kilit.dart';
import '../parcalar.dart';
import '../tema.dart';
import 'hareket_alet.dart';
import 'hareket_bolum.dart';
import 'hareket_medya.dart';
import 'hareket_ortak.dart';

/// Hareket ayrıntısı: tepede videosu ve set aleti, altında yapılışı.
class HareketEkrani extends StatefulWidget {
  final Routine hareket;
  final MoveDose? doz;
  const HareketEkrani({super.key, required this.hareket, this.doz});

  @override
  State<HareketEkrani> createState() => _HareketEkraniState();
}

class _HareketEkraniState extends State<HareketEkrani>
    with SingleTickerProviderStateMixin, WidgetsBindingObserver {
  final _k = ScrollController();
  final _y = ValueNotifier<double>(0);
  final _kare = ValueNotifier<int>(1);
  late final Ticker _t;
  Duration _son = Duration.zero;
  late final MoveDose? _doz;
  SetSayaci? _s;
  bool _kapaniyor = false;

  @override
  void initState() {
    super.initState();
    final p = context.read<AppProvider>();
    _doz =
        widget.doz ??
        moveDose(
          widget.hareket.id,
          level: currentProgramLevel(p.completedProgramDays),
        );
    final o = SetOlcusu.icin(widget.hareket, _doz);
    if (o != null) _s = SetSayaci(o)..addListener(_saat);
    _t = createTicker(_akit);
    _k.addListener(() => _y.value = _k.offset);
    WidgetsBinding.instance.addObserver(this);
  }

  /// Sayaç yürüyorsa kare saati açık, değilse kapalı.
  void _saat() {
    final cal = _s!.calisiyor;
    Uyanik.tut(cal);
    if (cal && !_t.isActive) {
      _son = Duration.zero;
      _t.start();
    } else if (!cal && _t.isActive) {
      _t.stop();
    }
  }

  void _akit(Duration g) {
    final sn = ((g - _son).inMicroseconds / 1e6).clamp(0.0, .25);
    _son = g;
    _s!.akit(sn);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState a) {
    if (a == AppLifecycleState.paused || a == AppLifecycleState.hidden) {
      _s?.durdur();
    }
    // Ücretsiz gün arkadayken bittiyse sayfa da kapanır.
    if (a == AppLifecycleState.resumed &&
        moveGroupOf(widget.hareket.id) != null &&
        !acikMi(context, Ozellik.antrenman, dinle: false)) {
      final yol = ModalRoute.of(context);
      if (yol != null && !yol.isFirst) {
        Navigator.of(context)
          ..popUntil((r) => r == yol)
          ..pop();
      }
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _t.dispose();
    Uyanik.tut(false);
    _s?.dispose();
    _k.dispose();
    _y.dispose();
    _kare.dispose();
    super.dispose();
  }

  /// İşaretleyince sayfa kapanır, geri alınca kalır.
  Future<void> _isaretle(Routine r, String ad) async {
    if (_kapaniyor) return;
    final vardi = r.completed;
    if (!isaretle(context, r.id) || vardi) return;
    _s?.durdur();
    haberVer(context, context.m('$ad bitti', '{0} done', [ad]));
    _kapaniyor = true;
    await Future<void>.delayed(const Duration(milliseconds: 650));
    if (!mounted) return;
    _kapaniyor = false;
    if (ModalRoute.of(context)?.isCurrent ?? false) {
      await Navigator.maybePop(context);
    }
  }

  Future<void> _sil(String id, String ad) async {
    final evet = await onayAl(
      context,
      soru: context.m('$ad silinsin mi?', 'Delete {0}?', [ad]),
      aciklama: context.m(
        'Plan\'dan kalkar, geri gelmez.',
        'It leaves your plan for good.',
      ),
      evet: context.m('Sil', 'Delete'),
      sil: true,
    );
    if (!evet || !mounted) return;
    final p = context.read<AppProvider>();
    haberVer(context, context.m('$ad silindi', '{0} deleted', [ad]));
    Navigator.pop(context);
    p.deleteCustomRoutine(id);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final p = context.watch<AppProvider>();
    // Verilen kopya eski olabilir; işareti hep canlı listeden oku.
    final canli = p.allRoutines
        .where((r) => r.id == widget.hareket.id)
        .firstOrNull;
    final r = canli ?? widget.hareket;
    final ad = hareketAdi(l, r);
    final anlat = hareketAnlati(l, r);
    final ekran = MediaQuery.sizeOf(context);
    final en = math.min(ekran.width, Olcu.enGenis);
    final ust = MediaQuery.viewPaddingOf(context).top;
    final tur = kapakTuru(r.id);
    final boy = switch (tur) {
      // Alet ilk bakışta düğmesiyle birlikte görünsün.
      KapakTuru.video =>
        (ekran.height - 452).clamp(330.0, en * 1.24).roundToDouble(),
      KapakTuru.ikiKare ||
      KapakTuru.foto => (en * .84 + ust * .4).roundToDouble(),
      KapakTuru.yok => math.min(en * .88, ekran.height * .42).roundToDouble(),
    };
    final guide = exerciseGuide(
      r.id,
      moveTextKey(Localizations.localeOf(context)),
    );
    final yerel = kendiHareketi(r.id)
        ? const <String, String>{}
        : localizedRoutine(l, r.id);
    final form = (yerel['form'] ?? '').isNotEmpty
        ? yerel['form']!
        : kendiHareketi(r.id)
        ? r.formDescription
        : '';
    final bilim = yerel['science'] ?? '';
    final s = _s;

    return Scaffold(
      backgroundColor: Renk.zemin,
      body: Stack(
        children: [
          Positioned.fill(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: Olcu.enGenis),
                child: ListView(
                  controller: _k,
                  padding: EdgeInsets.only(
                    bottom: 124 + MediaQuery.viewPaddingOf(context).bottom,
                  ),
                  children: [
                    SizedBox(
                      height: boy,
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          HareketMedya(hareket: r, y: _y, kare: _kare),
                          MedyaOrtusu(
                            sagKoyu: s != null && tur != KapakTuru.yok,
                          ),
                          if (tur == KapakTuru.ikiKare)
                            PositionedDirectional(
                              end: Olcu.kenar,
                              bottom: 44,
                              child: KareAdi(_kare),
                            ),
                          if (s != null)
                            PositionedDirectional(
                              end: tur == KapakTuru.yok ? 34 : 0,
                              top: ust + 58,
                              bottom: tur == KapakTuru.ikiKare ? 108 : 78,
                              width: 96,
                              child: IgnorePointer(child: DikCetvel(s)),
                            ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: Olcu.kenar,
                      ),
                      child: Transform.translate(
                        offset: const Offset(0, -34),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Text(
                              context.sayi(ad),
                              style: dar(ad.length > 20 ? 36 : 46, sat: 1),
                            ),
                            if (anlat.isNotEmpty) ...[
                              const SizedBox(height: 8),
                              Text(
                                context.sayi(anlat),
                                style: ince(16, const Color(0xFFDDD8CE)),
                              ),
                            ],
                            if (s != null) ...[
                              const SizedBox(height: 22),
                              SetAleti(s),
                            ],
                          ],
                        ),
                      ),
                    ),
                    Transform.translate(
                      offset: const Offset(0, -8),
                      child: Kunye(r: r, doz: _doz, olcu: s?.o),
                    ),
                    if (guide != null) ...[
                      BolumBasi(l.guideSteps),
                      Adimlar(guide.steps),
                      Hatalar(l.guideMistakes, guide.mistakes),
                      Ipucu(l.guideTip, guide.tip),
                    ] else if (form.isNotEmpty) ...[
                      BolumBasi(context.m('Nasıl yapılır', 'How to do it')),
                      Paragraf(form, boy: 18, renk: Renk.kemik),
                    ],
                    if (_doz != null) DozArtisi(r.id),
                    if (r.musclesTargeted.isNotEmpty) ...[
                      BolumBasi(context.m('Çalışan yerler', 'What it works')),
                      Kaslar([
                        for (final k in r.musclesTargeted)
                          localizedMuscle(l, k),
                      ]),
                    ],
                    if (bilim.isNotEmpty) ...[
                      BolumBasi(context.m('Neden işe yarar', 'Why it works')),
                      Paragraf(bilim),
                    ],
                  ],
                ),
              ),
            ),
          ),
          UstPerde(ad: ad, y: _y, bas: boy - ust - 40),
          Positioned(
            left: 12,
            right: 12,
            top: ust + 4,
            child: Row(
              children: [
                YuvarlakDugme(
                  Cizim.geri,
                  etiket: context.m('Geri', 'Back'),
                  dokun: () => Navigator.maybePop(context),
                ),
                const Spacer(),
                if (kendiHareketi(r.id) && canli != null)
                  YuvarlakDugme(
                    Cizim.cop,
                    etiket: context.m('Hareketi sil', 'Delete this move'),
                    dokun: () => _sil(r.id, ad),
                  ),
              ],
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: DipAlan(
              child: Row(
                children: [
                  if (s != null && !r.completed)
                    _DipSayac(s: s, y: _y, esik: boy, k: _k),
                  Expanded(
                    child: r.completed
                        ? IkinciDugme(
                            context.m('Bitti, geri al', 'Done, undo'),
                            simge: const Simge(Cizim.tik, boy: 20, kalin: 2.4),
                            genis: true,
                            yuk: 56,
                            punto: 17,
                            kose: Olcu.dugmeKose,
                            tamam: true,
                            dokun: () => _isaretle(r, ad),
                          )
                        : AnaDugme(
                            context.m('Tamamladım', 'I did it'),
                            dokun: canli == null
                                ? null
                                : () => _isaretle(r, ad),
                          ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Adımları okurken sayaç yürüyorsa, kalan süre dipte görünür; dokununca
/// alete dönülür.
class _DipSayac extends StatelessWidget {
  final SetSayaci s;
  final ValueNotifier<double> y;
  final double esik;
  final ScrollController k;
  const _DipSayac({
    required this.s,
    required this.y,
    required this.esik,
    required this.k,
  });

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: Listenable.merge([s, y]),
    builder: (context, _) {
      final gor = s.basladi && s.evre != Evre.bitti && y.value > esik * .7;
      return AnimatedSize(
        duration: Hareket.kisa,
        curve: Hareket.agir,
        alignment: AlignmentDirectional.centerStart,
        child: !gor
            ? const SizedBox(height: 56)
            : Padding(
                padding: const EdgeInsetsDirectional.only(end: 10),
                child: Basilir(
                  etiket: context.m('Sayaca dön', 'Back to the timer'),
                  dokun: () => k.animateTo(
                    0,
                    duration: Hareket.uzun,
                    curve: Hareket.agir,
                  ),
                  child: CustomPaint(
                    painter: const YuzeyBoya(kose: Olcu.dugmeKose, golge: 0),
                    child: Container(
                      height: 56,
                      width: 92,
                      alignment: Alignment.center,
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: FittedBox(
                        child: Text(
                          context.sayi(
                            s.sureli
                                ? sayacYaz(s.kal.value, s.toplam)
                                : '${s.set + 1}/${s.setler}',
                          ),
                          style: dar(32),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
      );
    },
  );
}
