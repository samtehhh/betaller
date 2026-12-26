import 'dart:async';
import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:purchases_flutter/purchases_flutter.dart';

import '../../l10n/app_localizations.dart';
import '../../providers/app_provider.dart';
import '../../services/analytics.dart';
import '../../services/notification_service.dart';
import '../../services/purchase_service.dart';
import '../../utils/dev_tools.dart';
import '../../utils/haptics.dart';
import '../../widgets/premium_paywall.dart' show freeTrialDays;
import '../depo.dart';
import '../eylem.dart';

/// Ekrandaki sırasıyla paketler.
enum Paket {
  haftalik(PurchaseService.weeklyProductId, 'weekly'),
  aylik(PurchaseService.monthlyProductId, 'monthly'),
  omur(PurchaseService.lifetimeProductId, 'lifetime');

  final String kimlik;
  final String olcum;
  const Paket(this.kimlik, this.olcum);
}

/// Mağazanın bir paket için söylediği: fiyat yazısı ve bedava gün sayısı.
class Teklif {
  final Paket paket;

  /// Mağazanın kendi fiyat yazısı. Gelmediyse null; yerine rakam uydurulmaz.
  final String? fiyat;
  final int deneme;
  final Package? kutu;
  final StoreProduct? urun;
  const Teklif(this.paket, {this.fiyat, this.deneme = 0, this.kutu, this.urun});

  bool get alinir => kutu != null || urun != null;
}

/// Satın almanın bütün işi: teklifleri okur, alır, geri yükler, kod açar.
/// Ekran yalnız dinler ve sonucu gösterir.
class Satis extends ChangeNotifier {
  Offerings? _teklifler;
  List<StoreProduct> _urunler = const [];
  Map<String, bool> _denemeHakki = const {};

  bool yukleniyor = true;
  bool suruyor = false;
  Paket secili = Paket.aylik;

  /// Deneme bitmeden gidecek haberin günü; gerçekten kurulunca dolar.
  DateTime? haberGunu;

  /// Haber istendi ama telefon izin vermedi; başarı ekranı bunu söyler.
  bool haberIzinsiz = false;

  /// Anne ya da babanın onayını bekleyen paket.
  Teklif? _bekleyen;
  bool _elleSecti = false;
  bool _bitti = false;

  /// İlk anlardaki dokunuş, önceki ekranda "devam"a basan parmağın devamıdır.
  final _acilis = DateTime.now();

  /// Testler satın almanın başka türlü bitmesini buradan dener.
  @visibleForTesting
  static PurchaseOutcome taklitSonuc = PurchaseOutcome.success;

  /// Geri yüklemenin nasıl biteceği; mağazasız denemede kullanılır.
  @visibleForTesting
  static RestoreOutcome? taklitGeri;

  /// Mağazasız denemede aylık paketin bedava günü.
  @visibleForTesting
  static int taklitDeneme = 3;

  /// Promo kodu yalnız App Store'da var.
  @visibleForTesting
  static bool? iosSay;
  static bool get kodVar => iosSay ?? Platform.isIOS;

  /// Mağazaya bağlanmayan deneme sürümü: fiyatlar ve satın alma taklit.
  bool get taklit => kDevTools && !PurchaseService().isInitialized;

  bool get magazaYok =>
      !yukleniyor && !taklit && !Paket.values.any((p) => teklif(p).alinir);

  /// Mağaza cevap verdi ama seçili paket gelmedi: yeniden denenir.
  bool get seciliYok => !yukleniyor && !taklit && !teklif(secili).alinir;

  Future<void> yukle() async {
    yukleniyor = true;
    _haber();
    unawaited(bildirimDurumuOku());
    final s = PurchaseService();
    final t = await s.getOfferings();
    final u = await s.getProducts();
    final h = await s.trialEligibility(const [
      PurchaseService.monthlyProductId,
      PurchaseService.weeklyProductId,
    ]);
    if (_bitti) return;
    // Boş cevap (anlık bağlantı kopması) eldeki fiyatları silmez.
    if (t != null && (t.current != null || _teklifler == null)) _teklifler = t;
    if (u.isNotEmpty) _urunler = u;
    _denemeHakki = {..._denemeHakki, ...h};
    yukleniyor = false;
    if (!_elleSecti && !suruyor) secili = _ilkSecim();
    _haber();
  }

  /// Önce bedava günü olan paket (aylık, sonra haftalık), yoksa en küçük
  /// taahhüt, o da yoksa ömür boyu.
  Paket _ilkSecim() {
    if (teklif(Paket.aylik).deneme > 0) return Paket.aylik;
    if (teklif(Paket.haftalik).deneme > 0) return Paket.haftalik;
    if (teklif(Paket.haftalik).alinir) return Paket.haftalik;
    if (teklif(Paket.aylik).alinir) return Paket.aylik;
    return Paket.omur;
  }

  Teklif teklif(Paket p) {
    final simdi = _teklifler?.current;
    var kutu = switch (p) {
      Paket.haftalik => simdi?.weekly,
      Paket.aylik => simdi?.monthly,
      Paket.omur => simdi?.lifetime,
    };
    kutu ??= simdi?.availablePackages
        .where((k) => k.storeProduct.identifier == p.kimlik)
        .firstOrNull;
    final urun =
        kutu?.storeProduct ??
        _urunler.where((u) => u.identifier == p.kimlik).firstOrNull;
    if (urun == null) {
      if (yukleniyor || !taklit) return Teklif(p);
      return Teklif(
        p,
        fiyat: _denemeFiyati(p),
        deneme: p == Paket.aylik ? taklitDeneme : 0,
      );
    }
    // Hak kesin bilinmiyorsa iOS'ta bedava gün yazılmaz: ücret o an çekilebilir.
    final hak =
        p != Paket.omur && (_denemeHakki[urun.identifier] ?? !Platform.isIOS);
    return Teklif(
      p,
      fiyat: urun.priceString,
      deneme: hak ? freeTrialDays(urun) ?? 0 : 0,
      kutu: kutu,
      urun: urun,
    );
  }

  /// Yalnız geliştirme derlemesinde: mağaza bağlanmadan ekran denensin diye.
  static String _denemeFiyati(Paket p) {
    final tr = (Intl.defaultLocale ?? 'en').startsWith('tr');
    final tutar = switch (p) {
      Paket.haftalik => tr ? 109.99 : 2.99,
      Paket.aylik => tr ? 279.99 : 4.99,
      Paket.omur => tr ? 999.99 : 11.99,
    };
    return NumberFormat.currency(
      locale: tr ? 'tr' : 'en',
      symbol: tr ? '₺' : r'$',
      customPattern: '\u00A4#,##0.00',
    ).format(tutar);
  }

  void sec(Paket p) {
    if (suruyor) return;
    // Zaten seçili olana dokunmak da seçimdir: fiyatlar gelince yer değiştirmez.
    _elleSecti = true;
    if (p == secili) return;
    Analytics.track('paywall_plan', {'plan': p.olcum});
    secili = p;
    _haber();
  }

  /// Seçili paketi alır. Dokunuş yok sayıldıysa null döner.
  Future<PurchaseOutcome?> al(BuildContext context) async {
    // Yenilenirken eldeki paket alınabiliyorsa düğme çalışmaya devam eder.
    if (suruyor || (yukleniyor && !teklif(secili).alinir)) return null;
    if (DateTime.now().difference(_acilis) <
        const Duration(milliseconds: 1200)) {
      return null;
    }
    final p = context.read<AppProvider>();
    final l = AppLocalizations.of(context)!;
    final t = teklif(secili);
    suruyor = true;
    _haber();
    var sonuc = PurchaseOutcome.failed;
    if (t.kutu != null) {
      sonuc = await PurchaseService().purchasePackage(t.kutu!);
    } else if (t.urun != null) {
      sonuc = await PurchaseService().purchaseProduct(t.urun!);
    } else if (taklit) {
      await Future<void>.delayed(const Duration(milliseconds: 1100));
      sonuc = taklitSonuc;
    }
    if (sonuc == PurchaseOutcome.success) _ac(p, l, alinan: t);
    if (sonuc == PurchaseOutcome.pending) _bekleyen = t;
    suruyor = false;
    _haber();
    return sonuc;
  }

  /// Dokunuş yok sayıldıysa null döner.
  Future<RestoreOutcome?> geriYukle(BuildContext context) async {
    if (suruyor) return null;
    final p = context.read<AppProvider>();
    final l = AppLocalizations.of(context)!;
    suruyor = true;
    _haber();
    final sonuc = taklitGeri ?? await PurchaseService().restore();
    if (sonuc == RestoreOutcome.found) _ac(p, l);
    suruyor = false;
    _haber();
    return sonuc;
  }

  bool _kodAcildi = false;

  /// Kod penceresini açar. Pencere hemen döner, kod sonra girilir; Pro açılınca
  /// sayfa bunu [disaridan] ile öğrenir.
  Future<void> kodKullan() async {
    if (!kodVar || taklit) return;
    try {
      _kodAcildi = true;
      await Purchases.presentCodeRedemptionSheet();
    } catch (e) {
      debugPrint('Kod penceresi açılmadı: $e');
    }
  }

  /// Uygulama öne dönünce: kod ya da onay arada gelmiş olabilir.
  void tazele(AppProvider p) {
    if (suruyor) return;
    final taze = _kodAcildi || _bekleyen != null;
    unawaited(p.syncPremiumStatus(fresh: taze));
  }

  /// Pro sayfa açıkken başka yoldan geldi: kod, ebeveyn onayı, geç yanıt.
  /// Onayı beklenen paketi döner.
  Teklif? disaridan(AppProvider p, AppLocalizations l) {
    final t = _bekleyen;
    _bekleyen = null;
    // Pro'yu açmak sayfayı yeniden haberdar eder; aynı iş ikinci kez başlamasın.
    suruyor = true;
    _ac(p, l, alinan: t);
    suruyor = false;
    return t;
  }

  /// Pro'yu açar; hatırlatmalar kişinin kendi sayılarıyla yeniden kurulur.
  /// [alinan] bedava günle geldiyse bitmeden haber de kurulur. Hepsi arkada
  /// döner: başarı ekranı izin penceresini beklemez.
  void _ac(AppProvider p, AppLocalizations l, {Teklif? alinan}) {
    Haptics.celebrate();
    p.setPremium(true);
    final basi = DateTime.now();
    final gun = alinan?.deneme ?? 0;
    if (gun > 0) {
      final son = basi.add(Duration(days: gun));
      Depo.i.denemeYaz({
        'son': son.toIso8601String(),
        'fiyat': alinan!.fiyat,
        'paket': alinan.paket.olcum,
        'haber': denemeHaberGunu(son, gun)?.toIso8601String(),
      });
    }
    unawaited(() async {
      final n = NotificationService();
      final istendi = gun > 1 && denemeHaberiAcik;
      final haber = istendi && await denemeHaberiIzni(p, l);
      if (istendi && !haber) {
        haberIzinsiz = true;
        _haber();
      }
      try {
        await n.scheduleReminders(p.reminders, l, context: p.reminderContext);
        if (gun > 0) {
          await n.scheduleTrialNotices(
            started: basi,
            l: l,
            context: p.reminderContext,
          );
        }
      } catch (e) {
        debugPrint('Pro sonrası hatırlatıcı kurulamadı: $e');
      }
      // Yukarıdaki iş eski deneme haberini siler, bu yüzden en son.
      if (!haber) return;
      haberGunu = await denemeHaberiKur(l, izinli: true);
      _haber();
    }());
  }

  void _haber() {
    if (!_bitti) notifyListeners();
  }

  @override
  void dispose() {
    _bitti = true;
    super.dispose();
  }
}
