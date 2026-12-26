import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../data/recipes.dart';
import '../../l10n/app_localizations.dart';
import '../../providers/app_provider.dart';
import '../../services/purchase_service.dart';
import '../../utils/calculations.dart';
import '../../utils/daily_targets.dart';
import '../../utils/dev_tools.dart';
import '../../utils/education_data.dart';
import '../eylem.dart';
import '../gun.dart';
import '../parcalar.dart';
import '../tema.dart';
import '../yollar.dart';
import 'boyum_hesap.dart';
import 'okuma_depo.dart';
import 'paywall_parca.dart';
import 'paywall_sahne.dart';

/// Satın alma bitti: aynı akşam, aynı sayı; Pro'nun açtıkları tek tek
/// işaretlenir ve bugünün işi söylenir.
class ProBasari extends StatefulWidget {
  final int deneme;
  final String? fiyat;

  /// Deneme bitmeden gidecek haberin günü; yalnız kurulduysa dolu gelir.
  final DateTime? haber;

  /// Haber istendi, telefon izin vermedi.
  final bool haberIzinsiz;
  final VoidCallback bitti;
  const ProBasari({
    super.key,
    this.deneme = 0,
    this.fiyat,
    this.haber,
    this.haberIzinsiz = false,
    required this.bitti,
  });
  @override
  State<ProBasari> createState() => _ProBasariState();
}

class _ProBasariState extends State<ProBasari> {
  final _y = ValueNotifier<double>(0);
  int _acilan = 0;
  Timer? _z;

  @override
  void initState() {
    super.initState();
    _z = Timer(const Duration(milliseconds: 750), _sonraki);
  }

  void _sonraki() {
    if (!mounted) return;
    setState(() => _acilan++);
    if (_acilan < 9) _z = Timer(const Duration(milliseconds: 130), _sonraki);
  }

  @override
  void dispose() {
    _z?.cancel();
    _y.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final p = context.watch<AppProvider>();
    final a = BugunAntrenman.oku(p);
    final liste = proListesi(context, p);
    final son = DateTime.now().add(Duration(days: widget.deneme));
    return Stack(
      children: [
        Positioned.fill(
          child: SingleChildScrollView(
            padding: EdgeInsets.only(
              bottom:
                  (widget.haberIzinsiz
                      ? 164
                      : widget.deneme > 0
                      ? 140
                      : 116) +
                  MediaQuery.viewPaddingOf(context).bottom,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AksamSahne(
                  sonuc: Sonuc.oku(context, p),
                  y: _y,
                  yerine: Text(
                    context.m('Pro açıldı', 'Pro is on'),
                    style: dar(50),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    Olcu.kenar,
                    8,
                    Olcu.kenar,
                    0,
                  ),
                  child: Text(
                    a.hareketler.isEmpty
                        ? context.m(
                            'Bugünden itibaren hepsi senin.',
                            'It is all yours from today.',
                          )
                        : context.m(
                            'Bugünün antrenmanı hazır: ${planKindLabel(l, a.gun.kind)}, ${a.dakika}\u00A0dk.',
                            'Today\'s workout is ready: {0}, {1}\u00A0min.',
                            [planKindLabel(l, a.gun.kind), a.dakika],
                          ),
                    style: yazi(18, k: 560, sat: 1.36),
                  ),
                ),
                const SizedBox(height: 16),
                for (final (i, s) in liste.indexed)
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: Olcu.kenar,
                      vertical: 7,
                    ),
                    child: Row(
                      children: [
                        Tik(acik: _acilan > i, boy: 24),
                        const SizedBox(width: 14),
                        Expanded(
                          child: AnimatedOpacity(
                            opacity: _acilan > i ? 1 : .45,
                            duration: Hareket.kisa,
                            child: Text(
                              context.sayi(s),
                              style: yazi(17, k: 580, sat: 1.25),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ),
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          child: DipAlan(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                AnaDugme(
                  context.m('Devam et', 'Continue'),
                  dokun: widget.bitti,
                ),
                if (widget.deneme > 0 && widget.fiyat != null) ...[
                  const SizedBox(height: 9),
                  // İki tarih yan yana tek cümle gibi okunur; hep alt alta.
                  Text(
                    context.m(
                      'İlk ödeme ${gunAy(context, son)}, ${widget.fiyat}',
                      'First payment {0}, {1}',
                      [gunAy(context, son), widget.fiyat],
                    ),
                    textAlign: TextAlign.center,
                    style: yazi(14, renk: const Color(0xFFD2CDC4), sat: 1.35),
                  ),
                  if (widget.haber case final h?)
                    Text(
                      context.m(
                        '${gundeYaz(l, h)} haber veririz',
                        'We\'ll let you know on {0}',
                        [gundeYaz(l, h)],
                      ),
                      textAlign: TextAlign.center,
                      style: yazi(14, k: 650, sat: 1.35),
                    )
                  else if (widget.haberIzinsiz)
                    Text(
                      context.m(
                        'Bildirimlerin kapalı. Ben sekmesinden açarsan deneme bitmeden haber gelir.',
                        'Notifications are off. Turn them on in the Me tab to hear from us before the trial ends.',
                      ),
                      textAlign: TextAlign.center,
                      style: yazi(14, k: 650, sat: 1.35),
                    ),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}

/// Zaten Pro olan için: planı ve açık bölümler, her biri kendi verisiyle.
class ProAcik extends StatefulWidget {
  final ValueNotifier<double> y;
  final ScrollController kaydir;

  /// Yalnız geliştirme derlemesinde: satış hâlini görmek için Pro'yu kapatır.
  final VoidCallback satisHali;
  const ProAcik({
    super.key,
    required this.y,
    required this.kaydir,
    required this.satisHali,
  });
  @override
  State<ProAcik> createState() => _ProAcikState();
}

class _ProAcikState extends State<ProAcik> {
  CustomerInfo? _musteri;

  @override
  void initState() {
    super.initState();
    unawaited(_oku());
  }

  Future<void> _oku() async {
    final m = await PurchaseService().customerInfo();
    if (mounted && m != null) setState(() => _musteri = m);
  }

  /// Planın adı ve yenilenme günü; mağaza söylemediyse null.
  String? _plan(BuildContext c, AppLocalizations l) {
    final m = _musteri;
    if (m == null) return null;
    final e = m.entitlements.all[PurchaseService.entitlementId];
    final kimlik = e?.productIdentifier ?? m.activeSubscriptions.firstOrNull;
    final ad = switch (kimlik?.split(':').first) {
      PurchaseService.weeklyProductId => l.paywallWeekly,
      PurchaseService.monthlyProductId => l.paywallMonthly,
      PurchaseService.lifetimeProductId => l.paywallLifetime,
      PurchaseService.yearlyProductId => c.m('Yıllık', 'Yearly'),
      _ => null,
    };
    // Ömür boyu hakkın bitişi yoktur; eski aboneliğin tarihi yazılmasın.
    final bitis = DateTime.tryParse(
      (e == null ? m.latestExpirationDate : e.expirationDate) ?? '',
    )?.toLocal();
    if (bitis == null) return ad;
    final g = gunAy(c, bitis);
    final ne = e?.willRenew == false
        ? c.m('Bitiş: $g', 'Ends {0}', [g])
        : c.m('Yenilenme: $g', 'Renews {0}', [g]);
    return ad == null ? ne : '$ad. $ne';
  }

  Future<void> _yonet() async {
    final adres = _musteri?.managementURL;
    if (adres == null) return;
    try {
      await launchUrl(Uri.parse(adres), mode: LaunchMode.externalApplication);
    } catch (e) {
      debugPrint('Abonelik sayfası açılmadı: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final p = context.watch<AppProvider>();
    final hiz = Calculations.growthSpeed(p.heightRecords)?.yaz(p.units);
    final durus = p.postureAnalyses.lastOrNull;
    final yazilar = getEducationArticles(context.dilKodu);
    final okunan = yazilar.where((y) => Okunan.i.bitti('${y['id']}')).length;
    final satirlar = <(String, String, VoidCallback)>[
      (
        context.m('Program', 'Program'),
        context.m('${p.currentProgramDay + 1}. gün', 'Day {0}', [
          p.currentProgramDay + 1,
        ]),
        () => sekmeyeGit(context, 2, plan: 1),
      ),
      (
        context.m('Yemek planı', 'Meal plan'),
        context.m(
          '${hedefOku(p).proteinG}\u00A0g protein',
          '{0}\u00A0g protein',
          [hedefOku(p).proteinG],
        ),
        () => beslenmeAc(context),
      ),
      (
        context.m('Tarifler', 'Recipes'),
        context.m('${kRecipes.length} tarif', '{0} recipes', [kRecipes.length]),
        () => tarifAc(context),
      ),
      if (buyumeCagi(p) && hiz != null)
        (
          context.m('Büyüme hızın', 'Growth speed'),
          context.m('yılda $hiz', '{0} a year', [hiz]),
          () => sekmeyeGit(context, 1),
        ),
      (
        context.m('Duruş kontrolü', 'Posture check'),
        durus == null
            ? context.m('İlkini yap', 'Do your first')
            : '${durus['totalScore']}',
        () => durusAc(context),
      ),
      (
        context.m('Puanın', 'Your score'),
        p.betallerScore?.total?.toString() ?? '',
        () => skorAc(context),
      ),
      (
        context.m('Haftalık rapor', 'Weekly report'),
        '',
        () => raporAc(context),
      ),
      (
        context.m('Yazılar', 'Articles'),
        context.m(
          '${yazilar.length} yazıdan $okunan okundu',
          '{0} of {1} read',
          [okunan, yazilar.length],
        ),
        () => okumaAc(context),
      ),
      (
        context.m('Kendi hareketlerin', 'Your own moves'),
        '',
        () => rutinKurAc(context),
      ),
      (
        context.m('Kafein, stres ve günlük', 'Caffeine, stress and journal'),
        '',
        () => saglikAc(context),
      ),
    ];
    return SingleChildScrollView(
      controller: widget.kaydir,
      padding: EdgeInsets.only(
        bottom: 28 + MediaQuery.viewPaddingOf(context).bottom,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AksamSahne(
            sonuc: Sonuc.oku(context, p),
            y: widget.y,
            yerine: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.m('Pro\'n açık', 'Your Pro is on'),
                  style: dar(46),
                ),
                const SizedBox(height: 5),
                Text(
                  _plan(context, l) ??
                      context.m(
                        'Bütün bölümler senin.',
                        'Every part is yours.',
                      ),
                  style: yazi(16, k: 540, sat: 1.3),
                ),
              ],
            ),
          ),
          const ProAntrenman(baslat: true),
          Kart(
            dis: const EdgeInsets.fromLTRB(Olcu.kenar, 24, Olcu.kenar, 0),
            ic: const EdgeInsets.symmetric(horizontal: Olcu.kartIci),
            child: Column(
              children: [
                for (final (i, s) in satirlar.indexed)
                  Satir(
                    ad: s.$1,
                    deger: s.$2.isEmpty ? null : s.$2,
                    ok: true,
                    cizgi: i > 0,
                    enAz: 56,
                    dokun: s.$3,
                  ),
              ],
            ),
          ),
          if (_musteri?.managementURL != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(Olcu.kenar, 16, Olcu.kenar, 0),
              child: IkinciDugme(
                context.m('Aboneliği yönet', 'Manage subscription'),
                genis: true,
                yuk: 52,
                punto: 16,
                kose: Olcu.dugmeKose,
                dokun: _yonet,
              ),
            ),
          if (kDevTools)
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: VazgecDugmesi(
                yazi_: context.m(
                  'Pro\'yu kapat, satış sayfasını göster',
                  'Turn Pro off, show the sales page',
                ),
                dokun: widget.satisHali,
              ),
            ),
        ],
      ),
    );
  }
}
