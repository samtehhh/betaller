import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../l10n/app_localizations.dart';
import '../../providers/app_provider.dart';
import '../../services/analytics.dart';
import '../../services/purchase_service.dart';
import '../../utils/daily_targets.dart';
import '../eylem.dart';
import '../olcek.dart';
import '../parcalar.dart';
import '../tema.dart';
import 'paywall_acik.dart';
import 'paywall_guven.dart';
import 'paywall_parca.dart';
import 'paywall_sahne.dart';
import 'paywall_satis.dart';

/// Pro sayfası. Sıra: kişinin sonucu, Pro'nun onun için hazırladıkları,
/// karşılaştırma, paketler, en altta yasal satırlar. Satın alma düğmesi hep
/// dipte durur. Alındıysa `true` ile kapanır.
class ProEkrani extends StatefulWidget {
  final String? neden;
  final Duration kapatGecikme;
  const ProEkrani({super.key, this.neden, this.kapatGecikme = Duration.zero});

  /// Çıkış sorusunun en son sorulduğu gün: günde en çok bir kez.
  @visibleForTesting
  static String? cikisSoruldu;

  @override
  State<ProEkrani> createState() => _ProEkraniState();
}

enum _Hal { satis, basari, acik }

class _ProEkraniState extends State<ProEkrani> with WidgetsBindingObserver {
  final _satis = Satis();
  final _k = ScrollController();
  final _y = ValueNotifier<double>(0);
  final _paketYeri = GlobalKey();
  final _paketGorunur = ValueNotifier<bool>(false);
  late final AppProvider _p = context.read<AppProvider>();
  late _Hal _hal;
  late bool _kapatVar = widget.kapatGecikme == Duration.zero;
  Timer? _kapatSayac;
  int _alinanDeneme = 0;
  String? _alinanFiyat;

  @override
  void initState() {
    super.initState();
    _hal = _p.isPremium ? _Hal.acik : _Hal.satis;
    _p.addListener(_proDegisti);
    WidgetsBinding.instance.addObserver(this);
    _k.addListener(_kayinca);
    if (_hal == _Hal.satis) {
      unawaited(_satis.yukle());
    } else {
      _kapatVar = true;
    }
    if (!_kapatVar) {
      _kapatSayac = Timer(widget.kapatGecikme, () {
        if (mounted) setState(() => _kapatVar = true);
      });
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _p.removeListener(_proDegisti);
    _kapatSayac?.cancel();
    _satis.dispose();
    _k.dispose();
    _y.dispose();
    _paketGorunur.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState s) {
    if (s == AppLifecycleState.resumed && _hal == _Hal.satis) _satis.tazele(_p);
  }

  /// Satın alma sürerken Pro'yu bu sayfa kendisi açar; onun dışında açıldıysa
  /// (kod, ebeveyn onayı) satış hâlinde kalmasın.
  void _proDegisti() {
    if (!mounted || _hal != _Hal.satis || _satis.suruyor || !_p.isPremium) {
      return;
    }
    final t = _satis.disaridan(_p, AppLocalizations.of(context)!);
    _basardi(deneme: t?.deneme ?? 0, fiyat: t?.fiyat);
  }

  void _kayinca() {
    _y.value = _k.offset;
    final b = _paketYeri.currentContext?.findRenderObject();
    if (b is RenderBox && b.attached) {
      final ust = ekranYeri(b).dy;
      _paketGorunur.value = ust < MediaQuery.sizeOf(context).height - 226;
    }
  }

  void _paketlereGit() {
    final c = _paketYeri.currentContext;
    if (c == null) return;
    unawaited(
      Scrollable.ensureVisible(
        c,
        duration: const Duration(milliseconds: 700),
        curve: Hareket.agir,
        alignment: .22,
      ),
    );
  }

  // ── Eylemler ──────────────────────────────────────────────────────────

  Future<void> _al() async {
    final l = AppLocalizations.of(context)!;
    if (_satis.seciliYok) {
      await _satis.yukle();
      if (mounted && _satis.seciliYok) _haber(l.paywallLoadError);
      return;
    }
    final t = _satis.teklif(_satis.secili);
    final sonuc = await _satis.al(context);
    if (!mounted) return;
    switch (sonuc) {
      case PurchaseOutcome.success:
        _basardi(deneme: t.deneme, fiyat: t.fiyat);
      case PurchaseOutcome.failed:
        _haber(l.purchaseUnavailable);
      case PurchaseOutcome.pending:
        _haber(
          context.m(
            'Onay bekleniyor. Onay gelince Pro kendiliğinden açılır.',
            'Waiting for approval. Pro opens on its own once it comes.',
          ),
        );
      // Mağaza penceresini kendi kapattı: söylenecek bir şey yok.
      case PurchaseOutcome.cancelled:
      case null:
        break;
    }
  }

  void _basardi({int deneme = 0, String? fiyat}) {
    if (_k.hasClients) _k.jumpTo(0);
    setState(() {
      _alinanDeneme = deneme;
      _alinanFiyat = fiyat;
      _hal = _Hal.basari;
    });
  }

  Future<void> _geriYukle() async {
    final l = AppLocalizations.of(context)!;
    final sonuc = await _satis.geriYukle(context);
    if (!mounted) return;
    switch (sonuc) {
      case RestoreOutcome.found:
        _basardi();
      case RestoreOutcome.none:
        _haber(l.paywallRestore);
      case RestoreOutcome.failed:
        _haber(context.m('Mağazaya ulaşılamadı', 'The store did not answer'));
      case RestoreOutcome.cancelled:
      case null:
        break;
    }
  }

  void _haber(String s) => haberVer(context, s, alt: 152);

  Future<void> _kapat() async {
    if (_satis.suruyor) return;
    final gun = gunAnahtari(DateTime.now());
    if (ProEkrani.cikisSoruldu == gun) {
      Navigator.pop(context, false);
      return;
    }
    ProEkrani.cikisSoruldu = gun;
    final l = AppLocalizations.of(context)!;
    final cik = await yaprakAc<bool>(
      context,
      baslikYazi: l.hkLeaveTitle,
      yap: (_) => const _CikisSorusu(),
    );
    Analytics.track('paywall_exit_prompt', {'left': cik == true});
    if (cik == true && mounted) Navigator.pop(context, false);
  }

  // ── Çizim ─────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final ust = MediaQuery.viewPaddingOf(context).top;
    return PopScope(
      canPop: _kapatVar && _hal != _Hal.basari,
      onPopInvokedWithResult: (oldu, _) {
        if (!oldu && _hal == _Hal.basari) Navigator.pop(context, true);
      },
      child: Scaffold(
        backgroundColor: Renk.zemin,
        body: Stack(
          children: [
            Positioned.fill(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: Olcu.enGenis),
                  child: AnimatedSwitcher(
                    duration: Hareket.orta,
                    switchInCurve: Curves.easeOut,
                    child: switch (_hal) {
                      _Hal.satis => _satisGovde(context),
                      _Hal.basari => ListenableBuilder(
                        key: const ValueKey('basari'),
                        listenable: _satis,
                        builder: (context, _) => ProBasari(
                          deneme: _alinanDeneme,
                          fiyat: _alinanFiyat,
                          haber: _satis.haberGunu,
                          haberIzinsiz: _satis.haberIzinsiz,
                          bitti: () => Navigator.pop(context, true),
                        ),
                      ),
                      _Hal.acik => ProAcik(
                        key: const ValueKey('acik'),
                        y: _y,
                        kaydir: _k,
                        satisHali: () {
                          context.read<AppProvider>().setPremium(false);
                          setState(() => _hal = _Hal.satis);
                          unawaited(_satis.yukle());
                        },
                      ),
                    },
                  ),
                ),
              ),
            ),
            if (_hal != _Hal.basari) ...[
              Positioned(left: 0, right: 0, top: 0, child: _Perde(_y, ust)),
              PositionedDirectional(
                start: 16,
                top: ust + 4,
                child: IgnorePointer(
                  ignoring: !_kapatVar,
                  child: AnimatedOpacity(
                    opacity: _kapatVar ? 1 : 0,
                    duration: Hareket.orta,
                    child: ExcludeSemantics(
                      excluding: !_kapatVar,
                      child: YuvarlakDugme(
                        Cizim.kapat,
                        etiket: context.m('Kapat', 'Close'),
                        dokun: _hal == _Hal.acik
                            ? () => Navigator.pop(context, false)
                            : _kapat,
                      ),
                    ),
                  ),
                ),
              ),
            ],
            if (_hal == _Hal.satis)
              Positioned(left: 0, right: 0, bottom: 0, child: _dip(context)),
          ],
        ),
      ),
    );
  }

  Widget _satisGovde(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final p = context.watch<AppProvider>();
    final sonuc = Sonuc.oku(context, p);
    return SingleChildScrollView(
      key: const ValueKey('satis'),
      controller: _k,
      padding: EdgeInsets.only(
        bottom: 182 + MediaQuery.viewPaddingOf(context).bottom,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AksamSahne(sonuc: sonuc, y: _y),
          if (sonuc.sayi.isNotEmpty)
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: AltiCizili(
                context.m('Annene ya da babana göster', 'Show your mom or dad'),
                dokun: () => sonucuGoster(context, sonuc),
              ),
            ),
          Padding(
            padding: const EdgeInsets.fromLTRB(Olcu.kenar, 8, Olcu.kenar, 0),
            child: Text(
              sonuc.sayi.isEmpty
                  ? context.m(
                      'Pro sana her gün ne yapacağını söyler, ölçtüğün her ay tahminini daraltır.',
                      'Pro tells you what to do each day and narrows your prediction with each month you measure.',
                    )
                  : context.m(
                      'Bu sonuç senin ve hep açık. Pro sana her gün ne yapacağını söyler, ölçtüğün her ay aralığı daraltır.',
                      'This result is yours and stays open. Pro tells you what to do each day and narrows the range with each month you measure.',
                    ),
              style: yazi(18, k: 560, sat: 1.36),
            ),
          ),
          const ProAntrenman(),
          const ProProtein(),
          const ProHiz(),
          const Karsilastirma(),
          const MagazaYorumlari(),
          Padding(
            key: _paketYeri,
            padding: const EdgeInsets.fromLTRB(Olcu.kenar, 36, Olcu.kenar, 0),
            child: Text(
              widget.neden ?? context.m('Paketini seç', 'Pick your plan'),
              style: widget.neden == null
                  ? baslik(24)
                  : yazi(20, k: 700, sat: 1.25),
            ),
          ),
          ListenableBuilder(
            listenable: _satis,
            builder: (context, _) {
              final t = _satis.teklif(_satis.secili);
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Paketler(_satis),
                  AnimatedSize(
                    duration: Hareket.orta,
                    curve: Hareket.agir,
                    alignment: Alignment.topCenter,
                    child: t.deneme > 0 && t.fiyat != null
                        ? DenemeCetveli(t)
                        : const SizedBox(width: double.infinity),
                  ),
                ],
              );
            },
          ),
          if ((p.profile?.age ?? 18) < 18) AnneBaba(sonuc),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: Olcu.kenar),
            child: Text(
              context.m(
                'Haftalık ve aylık paket, sen iptal edene kadar kendiliğinden yenilenir. $magazaAdi hesabından istediğin gün iptal edersin.',
                'Weekly and monthly plans renew on their own until you cancel. You can cancel any day from your {0} account.',
                [magazaAdi],
              ),
              style: yazi(13, renk: const Color(0xFF9A9DA3), sat: 1.45),
            ),
          ),
          const SizedBox(height: 4),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: Olcu.kenar - 6),
            child: Wrap(
              spacing: 8,
              children: [
                _Yasal(
                  context.m('Satın alımı geri yükle', 'Restore purchase'),
                  _geriYukle,
                ),
                if (Satis.kodVar) _Yasal(l.paywallPromoCode, _satis.kodKullan),
                _Yasal(
                  l.privacyPolicy,
                  () => _ac('https://samtehhh.github.io/betaller/privacy.html'),
                ),
                _Yasal(
                  l.termsOfService,
                  () => _ac(
                    'https://www.apple.com/legal/internet-services/itunes/dev/stdeula/',
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _ac(String adres) async {
    var oldu = false;
    try {
      oldu = await launchUrl(
        Uri.parse(adres),
        mode: LaunchMode.externalApplication,
      );
    } catch (_) {}
    if (!oldu && mounted) {
      _haber(context.m('Sayfa açılmadı', 'Could not open the page'));
    }
  }

  Widget _dip(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    return DipAlan(
      ust: 40,
      child: ListenableBuilder(
        listenable: _satis,
        builder: (context, _) {
          final t = _satis.teklif(_satis.secili);
          final f = t.fiyat;
          final yok = _satis.seciliYok;
          final alt = yok
              ? context.m('Mağazaya ulaşılamadı', 'The store did not answer')
              : f == null
              ? context.m('Fiyatlar geliyor', 'Getting prices')
              : switch (t.paket) {
                  Paket.haftalik =>
                    t.deneme > 0
                        ? context.m(
                            '${t.deneme} gün ücretsiz, sonra haftada $f',
                            '{0} days free, then {1} a week',
                            [t.deneme, f],
                          )
                        : context.m(
                            'Haftada $f, istediğin gün iptal edersin',
                            '{0} a week, cancel any day',
                            [f],
                          ),
                  Paket.aylik =>
                    t.deneme > 0
                        ? context.m(
                            '${t.deneme} gün ücretsiz, sonra ayda $f',
                            '{0} days free, then {1} a month',
                            [t.deneme, f],
                          )
                        : context.m(
                            'Ayda $f, istediğin gün iptal edersin',
                            '{0} a month, cancel any day',
                            [f],
                          ),
                  Paket.omur => context.m(
                    'Bir kez $f ödersin, abonelik yok',
                    'Pay {0} once, no subscription',
                    [f],
                  ),
                };
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Ödenecek tutar buradaki en büyük yazı; deneme düğmede ve
              // altındaki satırda ondan küçük kalır.
              if (f != null) ...[
                GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: _paketlereGit,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Expanded(
                        child: Text(
                          paketAdi(l, t.paket),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: yazi(16, k: 620),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(f, style: yazi(23, k: 760)),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
              ],
              AnaDugme(
                yok
                    ? context.m('Yeniden dene', 'Try again')
                    : t.deneme > 0
                    ? l.paywallStartTrial('${t.deneme}')
                    : switch (t.paket) {
                        Paket.haftalik => l.pwBuyWeekly,
                        Paket.aylik => l.pwBuyMonthly,
                        Paket.omur => l.pwBuyLifetime,
                      },
                punto: 16,
                bekle: _satis.suruyor || (_satis.yukleniyor && f == null),
                dokun: _al,
              ),
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: _paketlereGit,
                child: Padding(
                  padding: const EdgeInsets.only(top: 9, bottom: 2),
                  child: ValueListenableBuilder<bool>(
                    valueListenable: _paketGorunur,
                    builder: (context, gorunur, _) => Text.rich(
                      TextSpan(
                        text: alt,
                        style: yazi(
                          14,
                          renk: const Color(0xFFD2CDC4),
                          sat: 1.3,
                        ),
                        children: [
                          if (!gorunur && !yok)
                            TextSpan(
                              text: context.m('  Paketler', '  Plans'),
                              style: yazi(14, k: 650, renk: Renk.lila),
                            ),
                        ],
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

/// Yukarı kayınca saat yazısının ve kapat düğmesinin altına inen perde.
class _Perde extends StatelessWidget {
  final ValueNotifier<double> y;
  final double ust;
  const _Perde(this.y, this.ust);
  @override
  Widget build(BuildContext context) => IgnorePointer(
    child: ValueListenableBuilder<double>(
      valueListenable: y,
      builder: (_, v, _) {
        final a = yumusak(v, 210, 320);
        return SizedBox(
          height: ust + 64,
          width: double.infinity,
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Renk.zemin.withValues(alpha: a),
                  Renk.zemin.withValues(alpha: a),
                  Renk.zemin.withValues(alpha: 0),
                ],
                stops: const [0, .8, 1],
              ),
            ),
          ),
        );
      },
    ),
  );
}

class _Yasal extends StatelessWidget {
  final String ad;
  final VoidCallback dokun;
  const _Yasal(this.ad, this.dokun);
  @override
  Widget build(BuildContext context) => Basilir(
    dokun: dokun,
    etiket: ad,
    child: Container(
      constraints: const BoxConstraints(minHeight: 44),
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 13),
      child: Text(
        context.sayi(ad),
        style: yazi(13.5, k: 600, renk: const Color(0xFFC3C1BC), sat: 1.2),
      ),
    ),
  );
}

/// Günde bir kez: çıkmadan önce bugünün antrenmanını gösterir.
class _CikisSorusu extends StatelessWidget {
  const _CikisSorusu();
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final p = context.read<AppProvider>();
    final a = BugunAntrenman.proda(p);
    final kareler = [
      for (final h in a.hareketler) ?ProAntrenman.kare(h.routineId),
    ].take(4).toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (kareler.isNotEmpty) ...[
          Row(
            children: [
              for (final (i, k) in kareler.indexed) ...[
                if (i > 0) const SizedBox(width: 8),
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(
                      k,
                      height: 96,
                      fit: BoxFit.cover,
                      cacheWidth: 260,
                      excludeFromSemantics: true,
                    ),
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 12),
          Text(
            context.m(
              'Bugün ${planKindLabel(l, a.gun.kind)}: ${a.kac} hareket, ${a.dakika}\u00A0dk.',
              'Today is {0}: {1} moves, {2}\u00A0min.',
              [planKindLabel(l, a.gun.kind), a.kac, a.dakika],
            ),
            style: ince(16),
          ),
          const SizedBox(height: 18),
        ],
        AnaDugme(l.hkLeaveOpen, dokun: () => Navigator.pop(context, false)),
        const SizedBox(height: 6),
        VazgecDugmesi(
          yazi_: l.ftNotNow,
          dokun: () => Navigator.pop(context, true),
        ),
      ],
    );
  }
}
