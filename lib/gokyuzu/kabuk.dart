import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:in_app_review/in_app_review.dart';
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';
import '../providers/app_provider.dart';
import '../services/notification_service.dart';
import '../services/push_service.dart';
import '../utils/dev_tools.dart';
import '../utils/haptics.dart';
import '../utils/localized_data.dart';
import 'ekranlar/ben.dart';
import 'ekranlar/boyum.dart';
import 'ekranlar/bugun.dart';
import 'ekranlar/ilk_gun.dart';
import 'ekranlar/kutlama.dart';
import 'ekranlar/plan.dart';
import 'ekranlar/tur.dart';
import 'depo.dart';
import 'eylem.dart';
import 'ilk_gun_veri.dart' show DeneyAdimi;
import 'parcalar.dart';
import 'tema.dart';
import 'yollar.dart';

/// Dört sekmeli ana kabuk. Görünmeyen işleri de taşır: ölçüm günü, Pro
/// teklifi, bildirimden açılış, geri dönüş bildirimleri, rozet kutlaması,
/// mağaza puanı isteği ve tur.
class Kabuk extends StatefulWidget {
  const Kabuk({super.key});

  /// Şu an. Gün dönümü ve ilk günün deneyi saati buradan okur; testte
  /// beklemeden ilerletilir.
  static DateTime Function() saat = DateTime.now;

  @override
  State<Kabuk> createState() => _KabukState();
}

class _KabukState extends State<Kabuk> with WidgetsBindingObserver {
  bool _tur = false;

  /// Tur kendiliğinden açıldıysa ardından Pro teklifi gelir; o bitene kadar
  /// rozet ve puan isteği bekler.
  bool _turIlk = false;
  bool _devir = false;
  bool _olcAcik = false;

  /// Bildirimden açılan Ölç'ün adımı ve ölçüm bildirimine son basış.
  DeneyAdimi? _olcAdimi;
  DateTime? _olcBasildi;
  DateTime? _gitti;
  String _gun = gunAnahtari(Kabuk.saat());
  Timer? _geceYarisi, _ucretsizGun;

  @override
  void initState() {
    super.initState();
    sekme.value = 0;
    WidgetsBinding.instance.addObserver(this);
    _geceYarisiKur();
    _ucretsizGunKur();
    NotificationService.tappedPayload.addListener(_bildirimden);
    Depo.i.addListener(_ilkGun);
    bildirimAcik.addListener(_ilkGun);
    WidgetsBinding.instance.addPostFrameCallback((_) => _acilis());
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _geceYarisi?.cancel();
    _ucretsizGun?.cancel();
    NotificationService.tappedPayload.removeListener(_bildirimden);
    Depo.i.removeListener(_ilkGun);
    bildirimAcik.removeListener(_ilkGun);
    super.dispose();
  }

  void _acilis() {
    if (!mounted) return;
    _geriDonusKur();
    unawaited(bildirimDurumuOku());
    _bildirimden();
    final p = context.read<AppProvider>();
    // Tur bittikten hemen sonra kapanan uygulama deneyi burada başlatır.
    if (!p.shouldShowWhatsNewTour) ilkGunBaslat(p);
    if (p.journeyProgress == 1 || p.shouldShowWhatsNewTour) {
      Future.delayed(const Duration(milliseconds: 1900), () {
        if (mounted) _turBasla(ilk: true);
      });
    } else if (_olcumGunuMu(p)) {
      _olcumGunu();
    } else {
      _teklif('launch');
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState s) {
    if (s == AppLifecycleState.paused) _gitti = DateTime.now();
    if (s != AppLifecycleState.resumed) return;
    _geriDonusKur();
    unawaited(bildirimDurumuOku());
    PushService.retry();
    final gitti = _gitti;
    _gitti = null;
    final p = context.read<AppProvider>();
    _gunuYenile();
    _ucretsizGunKur();
    p.checkFreeDay();
    _ilkGun();
    if (_olcumGunuMu(p)) {
      _olcumGunu();
    } else if (gitti != null &&
        DateTime.now().difference(gitti) >= const Duration(seconds: 30)) {
      _teklif('return');
    }
  }

  /// Gece yarısını bellekte ya da ekranda geçiren uygulama dünün tikleriyle
  /// kalmasın.
  void _gunuYenile() {
    _geceYarisiKur();
    final bugun = gunAnahtari(Kabuk.saat());
    if (bugun == _gun) return;
    _gun = bugun;
    unawaited(context.read<AppProvider>().loadData());
  }

  /// Ücretsiz gün uygulama açıkken biterse ekranlar o anda kapanır.
  void _ucretsizGunKur() {
    _ucretsizGun?.cancel();
    final kalan = context.read<AppProvider>().freeDayEnd?.difference(
      DateTime.now(),
    );
    if (kalan == null || kalan.isNegative) return;
    _ucretsizGun = Timer(kalan + const Duration(seconds: 1), () {
      if (mounted) context.read<AppProvider>().checkFreeDay();
    });
  }

  void _geceYarisiKur() {
    final n = Kabuk.saat();
    _geceYarisi?.cancel();
    _geceYarisi = Timer(
      DateTime(n.year, n.month, n.day + 1, 0, 0, 1).difference(n),
      () {
        if (mounted) _gunuYenile();
      },
    );
  }

  void _geriDonusKur() {
    if (!mounted) return;
    final p = context.read<AppProvider>();
    final c = p.reminderContext;
    if (c == null) return;
    p.noteAppOpened();
    unawaited(
      NotificationService()
          .scheduleWinBack(c, lookupAppLocalizations(p.effectiveLocale))
          .catchError((_) {}),
    );
  }

  // Haberler sırayla kurulur ki akşamınki sabahınkinin üstüne yazmasın.
  Future<void> _haberSira = Future.value();
  String? _haberImza;
  int _haberHata = 0;

  /// İlk günün deneyi: hareketi sayar, değişen saatlerin haberini kurar.
  void _ilkGun() {
    if (!mounted || Depo.i.ilkGun.isEmpty) return;
    final p = context.read<AppProvider>();
    ilkGunHareketIsle(p);
    final d = ilkGunOku(p);
    final (a, s) = d?.bildirimler(Kabuk.saat()) ?? (null, null);
    final imza =
        '${bildirimAcik.value} $a $s ${d?.aksam} '
        '${p.units.imperialHeight} ${Localizations.localeOf(context)}';
    if (imza == _haberImza) return;
    _haberImza = imza;
    if (!bildirimAcik.value) return;
    _haberSira = _haberSira.then((_) async {
      if (!mounted) return;
      try {
        await ilkGunHaberKur(context, d);
      } catch (e) {
        // Uygulama yeni açıldıysa bildirim servisi hazır olmayabilir.
        _haberImza = null;
        debugPrint('İlk günün haberi kurulamadı: $e');
        if (++_haberHata <= 3) {
          Future.delayed(const Duration(seconds: 3), _ilkGun).ignore();
        }
      }
    });
  }

  /// Haftalık ölçüm günü; ilk günün deneyi sürüyorsa ölçüm zaten yoldadır.
  bool _olcumGunuMu(AppProvider p) => p.measureGateDue && !ilkGunSuruyor(p);

  bool get _ustte => ModalRoute.of(context)?.isCurrent == true;

  /// Haftalık ölçüm günü geldiyse Ölç sahnesi kendiliğinden açılır.
  void _olcumGunu() {
    Future.delayed(const Duration(milliseconds: 900), () async {
      if (!mounted || _tur || _devir || _olcAcik || !_ustte) return;
      if (!_olcumGunuMu(context.read<AppProvider>())) return;
      _olcAcik = true;
      await olcAc(context, zorunlu: true);
      _olcAcik = false;
    });
  }

  /// Pro olmayana açılışta, uzun aradan sonra ve bildirimden gelince teklif.
  void _teklif(String kaynak) {
    Future.delayed(const Duration(milliseconds: 1200), () {
      if (!mounted || _tur || _devir || _olcAcik || !_ustte) return;
      // Ölçmeye gelene teklif açılmaz. Bildirim, açılıştan ya da dönüşten
      // sonra da düşebildiği için burada bakılır.
      final olc = _olcBasildi;
      if (olc != null &&
          DateTime.now().difference(olc) < const Duration(seconds: 10)) {
        return;
      }
      final p = context.read<AppProvider>();
      if (p.isPremium || _olcumGunuMu(p)) return;
      p.takeDailyPaywallSlot();
      proAc(context, kapatGecikme: const Duration(seconds: 2), kaynak: kaynak);
    });
  }

  /// İlk günün bildirimi: Ölç, deneyin o anki adımında açılır. Saati geçmiş
  /// haberde Bugün açılır, kart ne yapılacağını söyler. Teklif gelmez.
  Future<void> _olcBildirimi() async {
    _olcBasildi = DateTime.now();
    if (_tur) return;
    final adim = ilkGunAdimi(context.read<AppProvider>());
    // Akşamdan açık kalan ekran sabahın ölçümüne yerini bırakır.
    if (_olcAcik && (adim == null || adim == _olcAdimi)) return;
    sekmeyeGit(context, 0);
    if (adim == null) return;
    _olcAcik = true;
    _olcAdimi = adim;
    await olcAc(context, deney: adim);
    // Arada yenisi açıldıysa bayrak onundur.
    if (_olcAdimi != adim) return;
    _olcAcik = false;
    _olcAdimi = null;
  }

  /// Bildirim yükleri eski beş sekmenin numarasını taşır:
  /// 0 Bugün, 1 Plan, 2 Boyum, 3 puan, 4 Ben.
  void _bildirimden() {
    final yuk = NotificationService.tappedPayload.value;
    if (yuk == null || !mounted) return;
    NotificationService.tappedPayload.value = null;
    if (yuk == 'paywall') {
      final p = context.read<AppProvider>();
      if (!p.isPremium && !_tur) {
        p.takeDailyPaywallSlot();
        proAc(context, kaynak: 'push');
      }
      return;
    }
    if (yuk == 'measure') {
      unawaited(_olcBildirimi());
      return;
    }
    final n = int.tryParse(yuk.replaceFirst('tab:', ''));
    if (n != null && !_tur) {
      sekmeyeGit(context, switch (n) {
        1 => 2,
        2 || 3 => 1,
        4 => 3,
        _ => 0,
      });
      if (n == 3) skorAc(context);
    }
    _teklif('push');
  }

  void _turBasla({bool ilk = false}) {
    if (_tur || _devir || !_ustte) return;
    sekme.value = 0;
    setState(() {
      _tur = true;
      _turIlk = ilk;
    });
  }

  Future<void> _turBitti() async {
    if (!mounted) return;
    final p = context.read<AppProvider>();
    final ilk = _turIlk;
    setState(() {
      _tur = false;
      _devir = ilk;
    });
    sekme.value = 0;
    p.markV3TourSeen();
    p.completeTour();
    ilkGunBaslat(p);
    if (ilk && p.takeDailyPaywallSlot()) {
      await Future<void>.delayed(const Duration(milliseconds: 350));
      if (mounted) {
        await proAc(
          context,
          kapatGecikme: const Duration(seconds: 3),
          kaynak: 'tour',
        );
      }
    }
    if (mounted) setState(() => _devir = false);
  }

  Future<void> _puanIste() async {
    await Future<void>.delayed(const Duration(milliseconds: 2500));
    for (var i = 0; i < 120 && mounted && (_tur || _devir); i++) {
      await Future<void>.delayed(const Duration(seconds: 1));
    }
    if (!mounted || _tur || _devir || kDevTools) return;
    final p = context.read<AppProvider>();
    if (!p.canRequestReview()) return;
    final r = InAppReview.instance;
    if (!await r.isAvailable()) return;
    p.markReviewRequested();
    await r.requestReview();
  }

  void _rozetler(AppProvider p) {
    final yeni = p.pendingAchievementNotices;
    if (yeni.isEmpty || _tur || _devir) return;
    p.clearAchievementNotices();
    final l = AppLocalizations.of(context)!;
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      // Ölçümün ya da antrenmanın kendi sonucu önce okunur; levha, kişi
      // sekmelere dönünce iner.
      if (mounted && !_ustte) {
        while (mounted && !_ustte) {
          await Future<void>.delayed(const Duration(milliseconds: 250));
        }
        await Future<void>.delayed(const Duration(milliseconds: 500));
      }
      for (final a in yeni) {
        final id = a['id'] as String? ?? '';
        final m = localizedAchievement(l, id);
        if (!mounted) return;
        if (!_tur) {
          await rozetKutla(
            context,
            id: id,
            ad: m['title'] ?? '',
            aciklama: m['desc'] ?? m['description'] ?? '',
          );
          // Levhayı gören kişiye aynı haber bildirimle ikinci kez gitmez.
          continue;
        }
        await NotificationService()
            .sendAchievementNotification(
              l.achievementUnlockedTitle,
              m['title'] ?? '',
              l,
            )
            .catchError((_) {});
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final p = context.watch<AppProvider>();
    _rozetler(p);
    if (Depo.i.deneme.isNotEmpty && p.subscriptionRenews != null) {
      final l = AppLocalizations.of(context)!;
      WidgetsBinding.instance.addPostFrameCallback(
        (_) => unawaited(denemeYenilemeIsle(p.subscriptionRenews, l)),
      );
    }
    if (Depo.i.ilkGun.isNotEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _ilkGun());
    }
    if (p.shouldRequestReview) {
      p.clearReviewFlag();
      unawaited(_puanIste());
    }
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
        systemNavigationBarColor: Renk.zemin,
        systemNavigationBarIconBrightness: Brightness.light,
      ),
      child: ValueListenableBuilder<int>(
        valueListenable: sekme,
        builder: (context, i, _) => PopScope(
          canPop: i == 0 && !_tur,
          onPopInvokedWithResult: (cikti, _) {
            if (cikti) return;
            // Geri tuşu önce turu bitirir, sonra Bugün'e döner.
            if (_tur) {
              unawaited(_turBitti());
            } else {
              sekme.value = 0;
            }
          },
          child: Scaffold(
            backgroundColor: Renk.zemin,
            resizeToAvoidBottomInset: false,
            body: Stack(
              children: [
                Positioned.fill(
                  child: _Sekmeler(
                    secili: i,
                    sayfalar: [
                      BugunSayfa(turAc: _turBasla),
                      const BoyumSayfa(),
                      const PlanSayfa(),
                      const BenSayfa(),
                    ],
                  ),
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: IgnorePointer(
                    ignoring: _tur,
                    child: _SekmeCubugu(secili: i),
                  ),
                ),
                if (_tur) Positioned.fill(child: TurKatmani(bitti: _turBitti)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Sekme ilk açıldığında kurulur, sonra yerinde kalır; gelen sekme belirir.
class _Sekmeler extends StatefulWidget {
  final int secili;
  final List<Widget> sayfalar;
  const _Sekmeler({required this.secili, required this.sayfalar});
  @override
  State<_Sekmeler> createState() => _SekmelerState();
}

class _SekmelerState extends State<_Sekmeler>
    with SingleTickerProviderStateMixin {
  final _kurulan = <int>{};
  late final _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 260),
    value: 1,
  );

  @override
  void didUpdateWidget(_Sekmeler e) {
    super.didUpdateWidget(e);
    if (e.secili != widget.secili) _c.forward(from: 0);
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    _kurulan.add(widget.secili);
    return Stack(
      fit: StackFit.expand,
      children: [
        for (var i = 0; i < widget.sayfalar.length; i++)
          if (_kurulan.contains(i))
            Offstage(
              key: ValueKey(i),
              offstage: i != widget.secili,
              child: TickerMode(
                enabled: i == widget.secili,
                child: FadeTransition(
                  opacity: i == widget.secili
                      ? CurvedAnimation(parent: _c, curve: Curves.easeOut)
                      : const AlwaysStoppedAnimation(1),
                  child: widget.sayfalar[i],
                ),
              ),
            ),
      ],
    );
  }
}

class _SekmeCubugu extends StatelessWidget {
  final int secili;
  const _SekmeCubugu({required this.secili});

  @override
  Widget build(BuildContext context) {
    final alt = MediaQuery.viewPaddingOf(context).bottom;
    final adlar = [
      (Cizim.bugun, context.m('Bugün', 'Today')),
      (Cizim.boyum, context.m('Boyum', 'Height')),
      (Cizim.plan, context.m('Plan', 'Plan')),
      (Cizim.ben, context.m('Ben', 'Me')),
    ];
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0x000F131A), Color(0xF50F131A), Renk.zemin],
          stops: [0, .2, .34],
        ),
      ),
      child: Padding(
        padding: EdgeInsets.fromLTRB(10, 12, 10, alt > 0 ? alt - 4 : 8),
        child: Center(
          heightFactor: 1,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: Olcu.enGenis),
            child: SizedBox(
              height: Olcu.sekme - 8,
              child: Stack(
                children: [
                  // Cetvelin mor işareti sekmeden sekmeye ağırca kayar.
                  AnimatedAlign(
                    duration: const Duration(milliseconds: 380),
                    curve: Hareket.agir,
                    alignment: AlignmentDirectional(-1 + 2 * secili / 3, -1),
                    child: FractionallySizedBox(
                      widthFactor: 1 / 4,
                      child: Center(
                        heightFactor: 1,
                        child: Container(
                          width: 22,
                          height: 3,
                          decoration: BoxDecoration(
                            color: Renk.mor2,
                            borderRadius: BorderRadius.circular(1.5),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Row(
                    children: [
                      for (var i = 0; i < 4; i++)
                        Expanded(
                          child: _Sekme(
                            cizim: adlar[i].$1,
                            ad: adlar[i].$2,
                            secili: i == secili,
                            dokun: () {
                              if (i == secili) return;
                              Haptics.select();
                              sekme.value = i;
                            },
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Sekme extends StatelessWidget {
  final Cizim cizim;
  final String ad;
  final bool secili;
  final VoidCallback dokun;
  const _Sekme({
    required this.cizim,
    required this.ad,
    required this.secili,
    required this.dokun,
  });
  @override
  Widget build(BuildContext context) => Semantics(
    selected: secili,
    child: Basilir(
      dokun: dokun,
      etiket: ad,
      titre: false,
      child: TweenAnimationBuilder<Color?>(
        tween: ColorTween(end: secili ? Renk.kemik : Renk.sonuk),
        duration: Hareket.kisa,
        builder: (_, r, _) => Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 5),
            Simge(cizim, boy: 24, renk: r!),
            const SizedBox(height: 4),
            Text(
              context.sayi(ad),
              maxLines: 1,
              style: yazi(12.5, k: 580, renk: r, sat: 1.1),
            ),
          ],
        ),
      ),
    ),
  );
}
