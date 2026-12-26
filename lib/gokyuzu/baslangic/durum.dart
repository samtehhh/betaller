import 'dart:async';

import 'package:flutter/material.dart';
import 'package:in_app_review/in_app_review.dart';
import 'package:provider/provider.dart';

import '../../l10n/app_localizations.dart';
import '../../models/user_profile.dart';
import '../../providers/app_provider.dart';
import '../../screens/main_screen.dart';
import '../../services/analytics.dart';
import '../../services/notification_service.dart';
import '../../services/purchase_service.dart';
import '../../utils/calculations.dart';
import '../../utils/haptics.dart';
import '../../widgets/premium_paywall.dart'
    show freeTrialDays, showPremiumPaywall;
import '../baglanti.dart';
import '../gun.dart' show saatYaz;
import '../tema.dart';
import '../../utils/num_format.dart';

/// Sorular. Sıra sayfa sırasıdır; adlar ve sıra numaraları ölçümlemeye
/// (`onboarding_step`) aynen gittiği için değiştirilmez.
enum Soru {
  intro,
  painHook,
  budget,
  gender,
  name,
  birthDate,
  whyTaller,
  triedApps,
  heightWeight,
  parents,
  ethnicity,
  footSize,
  pastHeights,
  dreamHeight,
  goalDays,
  blockers,
  workout,
  sleep,
  bedtime,
  dayPreview,
  rate,
  workoutTime,
  meals,
  protein,
  calories,
  firstWhenTaller,
  builtForYou,
  notifications,
  analyzing,
}

/// Bütçe sayfası 28 Kasım 2026'dan beri gizli (en çok çıkılan sayfaydı).
/// true yapılınca eski yerine döner.
const kButceGoster = false;

/// Geri oku ve cetvelin göründüğü ilk ve son soru.
const kIlkSoru = Soru.gender;
const kSonSoru = Soru.notifications;

/// Doğum yılı çarkının sunduğu en küçük ve en büyük yaş.
const kEnKucukYas = 9, kEnBuyukYas = 45;

/// Alet sınırları (en az, en çok, adım). Eski çarkların sunduğu aralık.
const kBoyCm = (100, 220), kBoyInc = (39, 87);
const kKiloKg = (30, 150), kKiloLb = (66, 330);
const kEbeveynCm = (100, 220), kEbeveynInc = (48, 87);
const kHayalCm = (140, 220), kHayalInc = (55, 87);
const kGecmisCm = (100, 220);
const kUykuSaat = (4.0, 12.0, .5);
const kAyakEu = (36.0, 56.0, 1.0), kAyakUs = (5.0, 15.0, .5);
const kProtein = (40, 250, 5), kKalori = (1200, 4000, 50);

/// Kaç öğün seçilebildiği ve her sayının varsayılan saatleri.
const kOgunSaatleri = <int, List<String>>{
  2: ['10:00', '19:00'],
  3: ['08:00', '13:00', '19:00'],
  4: ['08:00', '12:00', '16:00', '20:00'],
  5: ['08:00', '11:00', '14:00', '17:00', '20:00'],
  6: ['07:30', '10:00', '13:00', '16:00', '19:00', '21:30'],
};

/// Başlangıç sorularının bütün cevapları, hesapları ve akışı.
///
/// Sayfalar alanları okur, `...Sec`/`...Yaz` ile değiştirir; her değişiklik
/// dinleyenleri uyarır ve açık sayfa yeniden kurulur. Titreşimi alet verir,
/// buradaki işlevler titretmez (izin, puan ve sonuç adımları dışında).
class BaslangicDurum extends ChangeNotifier {
  final AppProvider p;
  final sayfa = PageController();

  /// Ekran her kuruluşta yazar: metinler ve hareket azaltma ayarı.
  late AppLocalizations l;
  bool hareketAz = false;

  bool _bitti = false;

  BaslangicDurum(this.p) {
    Analytics.track('onboarding_start');
    // Uygulama hangi birimle açılıyorsa sorular da onunla başlar.
    inc = p.useImperial;
    hayalInc = p.useImperial;
    boyInc = cmdenInc(boy);
    kiloLb = kgdanLb(kilo);
    babaInc = cmdenInc(baba);
    anneInc = cmdenInc(anne);
    hayalBoyInc = cmdenInc(hayalBoy);
    if (kButceGoster) unawaited(_fiyatOku());
  }

  @override
  void dispose() {
    _bitti = true;
    _yasKilidi?.cancel();
    sayfa.dispose();
    adDenetci.dispose();
    super.dispose();
  }

  void _degis(VoidCallback f) {
    if (_bitti) return;
    f();
    notifyListeners();
  }

  // ── Birimler ───────────────────────────────────────────────────────────

  static int cmdenInc(num cm) => (cm / 2.54).round();
  static int incdenCm(int toplam) => (toplam * 2.54).round();
  static int kgdanLb(int kg) => (kg * 2.20462).round();
  static int lbdenKg(int lb) => (lb * 0.453592).round();

  /// 5'9"
  static String incYaz(int toplam) => "${toplam ~/ 12}'${toplam % 12}\"";

  /// "170 cm" ya da 5'7", [inc] seçimine göre.
  String boyYaz(num cm, {bool? inc}) => (inc ?? this.inc)
      ? incYaz(cmdenInc(cm))
      : '${cm.round()}\u00A0${birimL('cm')}';

  // ── Akış ───────────────────────────────────────────────────────────────

  int _sira = 0;
  int get sira => _sira;
  Soru get soru => Soru.values[_sira];

  /// Sayfa kayarken yeni dokunuş sayılmaz: kayma sırasında gelen ikinci
  /// basış, düğmenin ekrandakinden başka bir soruyu denetlemesine yol
  /// açıyordu (1.7.7 bu yüzden geri çevrildi).
  bool _kayiyor = false;

  /// Bu kişiye gerçekten sorulan sorular; cetvelin çentikleri bunlardır.
  List<Soru> get sorulanlar => [
    for (final s in Soru.values)
      if (s.index >= kIlkSoru.index &&
          s.index <= kSonSoru.index &&
          !(s == Soru.pastHeights && yas - 1 < 10))
        s,
  ];

  /// Seçim isteyen sorularda seçim yapılmadan devam düğmesi açılmaz.
  bool get devamEdilir => switch (soru) {
    Soru.workout => antrenman.isNotEmpty,
    Soru.ethnicity => koken.isNotEmpty,
    Soru.goalDays => hedefGun.isNotEmpty,
    Soru.whyTaller => nedenler.isNotEmpty,
    Soru.triedApps => denenen.isNotEmpty,
    Soru.blockers => engeller.isNotEmpty,
    Soru.firstWhenTaller => ilkIs.isNotEmpty,
    _ => true,
  };

  void ileri() {
    if (_kayiyor || _bitti) return;
    FocusManager.instance.primaryFocus?.unfocus();
    final s = soru;
    if (s == kSonSoru) {
      _olc(Soru.analyzing.index);
      _degis(() => _sira = Soru.analyzing.index);
      sayfa.jumpToPage(_sira);
      return;
    }
    var n = s.index + 1;
    if (Soru.values[n] == Soru.budget && !kButceGoster) n++;
    if (Soru.values[n] == Soru.pastHeights) {
      _yaslariKur();
      // 10 yaşından küçüğün geçmiş boyu yok, sayfa atlanır.
      if (yaslar.isEmpty) n++;
    }
    _git(n);
  }

  void geri() {
    if (_kayiyor || _bitti) return;
    FocusManager.instance.primaryFocus?.unfocus();
    if (_sira < kIlkSoru.index || _sira > kSonSoru.index) return;
    var n = _sira - 1;
    if (Soru.values[n] == Soru.budget && !kButceGoster) n--;
    if (Soru.values[n] == Soru.pastHeights) {
      _yaslariKur();
      if (yaslar.isEmpty) n--;
    }
    _git(n);
  }

  void _git(int n) {
    _olc(n);
    _degis(() => _sira = n);
    if (soru == Soru.rate) unawaited(_kendiligindenPuan());
    if (hareketAz) {
      sayfa.jumpToPage(n);
      return;
    }
    _kayiyor = true;
    sayfa
        .animateToPage(
          n,
          duration: const Duration(milliseconds: 440),
          curve: Hareket.agir,
        )
        .whenComplete(() {
          _kayiyor = false;
          // Kaymayı ne keserse kessin ekrandaki sayfa düğmenin sayfasıdır.
          if (!_bitti && sayfa.hasClients && sayfa.page?.round() != _sira) {
            sayfa.jumpToPage(_sira);
          }
        });
  }

  void _olc(int n) => Analytics.track('onboarding_step', {
    'step': Soru.values[n].name,
    'index': n,
    'back': n < _sira,
  });

  // ── Sen ────────────────────────────────────────────────────────────────

  /// 'male', 'female', 'other'
  String cins = 'male';
  void cinsSec(String v) => _degis(() => cins = v);

  final adDenetci = TextEditingController();
  String get ad => adDenetci.text.trim();
  void adDegisti() => _degis(() {});

  /// Yalnız ay ve yıl sorulur; gün olarak ayın ortası tutulur.
  DateTime dogum = DateTime(DateTime.now().year - 17, 1, 1);
  void dogumSec(int yil, int ay) => _degis(() => dogum = DateTime(yil, ay, 15));

  int get yas {
    final n = DateTime.now();
    var a = n.year - dogum.year;
    if (n.month < dogum.month ||
        (n.month == dogum.month && n.day < dogum.day)) {
      a--;
    }
    return a;
  }

  // ── Nedenler ve engeller (kimlikler OnboardingIds'ten) ─────────────────

  /// Listeler dokunulma sırasını korur: ilk seçilen asıl nedendir.
  final nedenler = <String>[];
  final engeller = <String>[];

  /// BeTaller'ın karşılık verdiği cevap: son dokunulan; kaldırıldıysa
  /// seçili kalanların sonuncusu.
  String? sonNeden, sonEngel;

  void nedenSec(String id) => _degis(() => sonNeden = _cevir(nedenler, id));
  void engelSec(String id) => _degis(() => sonEngel = _cevir(engeller, id));

  static String? _cevir(List<String> l, String id) {
    if (l.remove(id)) return l.isEmpty ? null : l.last;
    l.add(id);
    return id;
  }

  String denenen = '';
  void denenenSec(String id) => _degis(() => denenen = id);

  String ilkIs = '';
  void ilkIsSec(String id) => _degis(() => ilkIs = id);

  /// '90', '120', '180', '365' ya da 'open'
  String hedefGun = '';
  void hedefGunSec(String id) => _degis(() => hedefGun = id);

  // ── Boy ve kilo ────────────────────────────────────────────────────────

  /// Boy, kilo ve anne baba sayfalarının ortak birimi (true: ft/in ve lb).
  /// Kaydedince uygulamanın birimi de bu olur.
  bool inc = false;
  void incSec(bool v) => _degis(() => inc = v);

  /// Saklanan değerler hep cm ve kg; [boyInc] ve [kiloLb] onların görünen
  /// karşılığı (toplam inç, libre). Hangisi değişirse öteki ona uyar.
  int boy = 170, boyInc = 67;
  int kilo = 65, kiloLb = 143;

  void boySec(int cm) => _degis(() {
    boy = cm.clamp(kBoyCm.$1, kBoyCm.$2);
    boyInc = cmdenInc(boy);
  });
  void boyIncSec(int toplam) => _degis(() {
    boyInc = toplam.clamp(kBoyInc.$1, kBoyInc.$2);
    boy = incdenCm(boyInc).clamp(kBoyCm.$1, kBoyCm.$2);
  });
  void kiloSec(int kg) => _degis(() {
    kilo = kg.clamp(kKiloKg.$1, kKiloKg.$2);
    kiloLb = kgdanLb(kilo);
  });
  void kiloLbSec(int lb) => _degis(() {
    kiloLb = lb.clamp(kKiloLb.$1, kKiloLb.$2);
    kilo = lbdenKg(kiloLb);
  });

  // ── Anne baba ──────────────────────────────────────────────────────────

  int baba = 175, babaInc = 69;
  int anne = 162, anneInc = 64;

  /// "Bilmiyorum": yerine kökene göre ortalama boy geçer.
  bool babaBilinmiyor = false, anneBilinmiyor = false;

  void ebeveynSec({required bool baba, required int cm}) => _degis(() {
    final v = cm.clamp(kEbeveynCm.$1, kEbeveynCm.$2);
    if (baba) {
      this.baba = v;
      babaInc = cmdenInc(v);
      babaBilinmiyor = false;
    } else {
      anne = v;
      anneInc = cmdenInc(v);
      anneBilinmiyor = false;
    }
  });
  void ebeveynIncSec({required bool baba, required int toplam}) => _degis(() {
    final v = toplam.clamp(kEbeveynInc.$1, kEbeveynInc.$2);
    if (baba) {
      babaInc = v;
      this.baba = incdenCm(v);
      babaBilinmiyor = false;
    } else {
      anneInc = v;
      anne = incdenCm(v);
      anneBilinmiyor = false;
    }
  });
  void ebeveynBilinmiyor({required bool baba, required bool v}) =>
      _degis(() => baba ? babaBilinmiyor = v : anneBilinmiyor = v);
  bool get ebeveynEksik => babaBilinmiyor || anneBilinmiyor;

  // ── Köken ──────────────────────────────────────────────────────────────

  /// 'white', 'black', 'hispanic', 'asian', 'middle_eastern', 'no_answer'
  String koken = '';
  void kokenSec(String v) => _degis(() => koken = v);

  /// Kökenin ve cinsiyetin yetişkin ortalamasıyla verilen karşılık.
  String? get kokenKarsiligi {
    if (koken.isEmpty) return null;
    if (koken == 'no_answer') return l.obEthReplyNoAnswer;
    final o = Calculations.averageParentHeight(
      father: cins != 'female',
      ethnicity: koken,
    );
    final ort = boyYaz(o), sen = boyYaz(boy);
    final fark = boy - o;
    if (fark > 2) return l.obEthAbove(ort, sen);
    if (fark >= -2) return l.obEthNear(ort, sen);
    return yas < 18 ? l.obEthBelowYoung(ort, sen) : l.obEthBelowAdult(ort, sen);
  }

  // ── Ayakkabı ───────────────────────────────────────────────────────────

  /// US numarası saklanır; EU = US + 32,5.
  double ayakUs = 8.5;
  bool ayakEu = true;
  double get ayakEuNo => ayakUs + 32.5;
  void ayakBirimSec(bool eu) => _degis(() => ayakEu = eu);

  /// Görünen birimdeki numara.
  double get ayakNo => ayakEu ? ayakEuNo : ayakUs;
  void ayakSec(double no) => _degis(() => ayakUs = ayakEu ? no - 32.5 : no);

  /// Numaranın karşılık geldiği ayak uzunluğu, cm.
  double get ayakCm => ayakEuNo / 1.5 - 1.5;

  // ── Geçmiş boylar ──────────────────────────────────────────────────────

  /// Sorulan yaşlar, yakından uzağa: 14, 13, 12, 11, 10.
  List<int> yaslar = [];
  int yasSirasi = 0;

  /// Yaş → cm. null: "atla" denmiş.
  final gecmis = <int, double?>{};

  int get gecmisYas => yaslar[yasSirasi];

  void _yaslariKur() {
    final son = yas - 1;
    yaslar = son >= 10 ? [for (var a = son; a >= 10; a--) a] : [];
    yasSirasi = 0;
  }

  /// Girilmemiş yaş için aletin açıldığı yer: geçen yıl bugünden 5 cm kısa,
  /// öncekiler 10 yaşındaki 120 cm'ye doğru eşit iner.
  double gecmisVarsayilan(int a) {
    if (a == yas - 1) {
      return (boy - 5).clamp(kGecmisCm.$1, kGecmisCm.$2).toDouble();
    }
    final oran = ((a - 10) / (yas - 10).clamp(1, 100)).clamp(0.0, 1.0);
    return (120 + (boy - 120) * oran).roundToDouble().clamp(
      kGecmisCm.$1.toDouble(),
      kGecmisCm.$2.toDouble(),
    );
  }

  /// Seçili yaşta aletin gösterdiği boy, cm.
  double get gecmisBoy => gecmis[gecmisYas] ?? gecmisVarsayilan(gecmisYas);
  void gecmisSec(double cm) => _degis(
    () => gecmis[gecmisYas] = cm.roundToDouble().clamp(
      kGecmisCm.$1.toDouble(),
      kGecmisCm.$2.toDouble(),
    ),
  );

  void yasaGit(int i) => _degis(() {
    if (yaslar.isNotEmpty) yasSirasi = i.clamp(0, yaslar.length - 1);
  });
  void oncekiYas() => yasaGit(yasSirasi - 1);

  bool get sonYas => yasSirasi >= yaslar.length - 1;

  /// Gösterilen boyu o yaşa yazar, sıradaki yaşa (sonuncuysa soruya) geçer.
  void yasiOnayla() => _yasiGec(gecmisBoy);
  void yasiAtla() => _yasiGec(null);

  Timer? _yasKilidi;

  /// Hızlı ikinci dokunuş sıradaki yaşa hiç bakılmadan boy yazmasın.
  void _yasiGec(double? cm) {
    if (_kayiyor || yaslar.isEmpty || (_yasKilidi?.isActive ?? false)) return;
    _yasKilidi = Timer(const Duration(milliseconds: 300), () {});
    gecmis[gecmisYas] = cm;
    sonYas ? ileri() : yasaGit(yasSirasi + 1);
  }

  void yaslariAtla() {
    if (_kayiyor) return;
    yaslar.forEach(gecmis.remove);
    ileri();
  }

  // ── Hayalindeki boy ────────────────────────────────────────────────────

  bool hayalInc = false;
  void hayalIncSec(bool v) => _degis(() => hayalInc = v);
  int hayalBoy = 183, hayalBoyInc = 72;
  void hayalSec(int cm) => _degis(() {
    hayalBoy = cm.clamp(kHayalCm.$1, kHayalCm.$2);
    hayalBoyInc = cmdenInc(hayalBoy);
  });
  void hayalBoyIncSec(int toplam) => _degis(() {
    hayalBoyInc = toplam.clamp(kHayalInc.$1, kHayalInc.$2);
    hayalBoy = incdenCm(hayalBoyInc).clamp(kHayalCm.$1, kHayalCm.$2);
  });

  /// "15 cm" ya da "6 in"; hayal bugünkü boydan uzun değilse null.
  String? get hayalFarki => hayalBoy <= boy
      ? null
      : hayalInc
      ? '${((hayalBoy - boy) / 2.54).round()}\u00A0in'
      : '${hayalBoy - boy}\u00A0${birimL('cm')}';

  // ── Gün ────────────────────────────────────────────────────────────────

  /// '0-2', '3-5', '6+'
  String antrenman = '';
  void antrenmanSec(String v) => _degis(() => antrenman = v);

  double uyku = 7.5;
  void uykuSec(double saat) => _degis(
    () => uyku = ((saat * 2).round() / 2).clamp(kUykuSaat.$1, kUykuSaat.$2),
  );

  /// Saatler gece yarısından dakika. Seçilen saat 5 dakikaya yuvarlanır;
  /// "bilmiyorum" açıkken saat seçmek cevabı kişiye geri verir.
  int yatisDk = 23 * 60, antrenmanDk = 18 * 60;
  bool yatisBilinmiyor = false, antrenmanSaatiBilinmiyor = false;
  static const _antrenmanOnerisi = 18 * 60;

  static int _bes(int dk) => ((dk / 5).round() * 5) % 1440;
  void yatisSec(int dk) => _degis(() {
    yatisDk = _bes(dk);
    yatisBilinmiyor = false;
  });
  void yatisBilinmiyorSec(bool v) => _degis(() => yatisBilinmiyor = v);
  void antrenmanSaatiSec(int dk) => _degis(() {
    antrenmanDk = _bes(dk);
    antrenmanSaatiBilinmiyor = false;
  });
  void antrenmanSaatiBilinmiyorSec(bool v) =>
      _degis(() => antrenmanSaatiBilinmiyor = v);

  /// Bu yaşın ihtiyacı kadar uyutup 07:00'de kaldıran yatış.
  int get onerilenYatis {
    final gerek = (Calculations.dailySleepNeed(yas) * 60).round();
    return ((7 * 60 - gerek) / 15).round() * 15 % 1440;
  }

  /// Profile yazılacak saatler ("22:30"). Kullanırken okunur: geri dönüp
  /// doğum tarihi değişirse öneri de değişir.
  String get yatis => saatYaz(yatisBilinmiyor ? onerilenYatis : yatisDk);
  String get antrenmanSaati =>
      saatYaz(antrenmanSaatiBilinmiyor ? _antrenmanOnerisi : antrenmanDk);

  // ── Öğünler ────────────────────────────────────────────────────────────

  List<String> ogunler = List.of(kOgunSaatleri[3]!);

  /// "Saatlerim belli değil": saatler yatış ve uykudan planlanır, ekranda
  /// gösterilmez.
  bool ogunBilinmiyor = false;

  void ogunSayisiSec(int n) => _degis(
    () => ogunler = ogunBilinmiyor
        ? _planliOgunler(n)
        : List.of(kOgunSaatleri[n]!),
  );
  void ogunBilinmiyorSec(bool v) => _degis(() {
    ogunBilinmiyor = v;
    final n = ogunler.length;
    ogunler = v ? _planliOgunler(n) : List.of(kOgunSaatleri[n]!);
  });

  /// [i]. öğünün saatini değiştirir; liste hep saat sırasında kalır.
  void ogunSec(int i, int dk) => _degis(() {
    ogunler = [...ogunler]
      ..[i] = saatYaz(dk % 1440)
      ..sort();
  });
  int ogunDk(int i) {
    final (s, d) = UserProfile.parseTime(ogunler[i]) ?? (8, 0);
    return s * 60 + d;
  }

  /// İlk öğün kalkıştan bir saat sonra, sonuncusu yatıştan üç saat önce,
  /// aradakiler eşit; hepsi yarım saate oturur.
  List<String> _planliOgunler(int n) {
    final y = UserProfile.parseTime(yatis) ?? (23, 0);
    final yat = y.$1 * 60 + y.$2 + (y.$1 < 12 ? 1440 : 0);
    final ilk = yat + (uyku * 60).round() - 1440 + 60;
    final son = yat - 180;
    if (n < 2 || son - ilk < (n - 1) * 120) {
      return List.of(kOgunSaatleri[n.clamp(2, 6)]!);
    }
    return [
      for (var i = 0; i < n; i++)
        saatYaz(
          ((ilk + ((son - ilk) * i / (n - 1)).round()) / 30).round() *
              30 %
              1440,
        ),
    ]..sort();
  }

  // ── Protein ve kalori ──────────────────────────────────────────────────

  /// 0: kişi elle söylemedi, plan kendi hesabını kullanır. Alet o zaman
  /// [proteinGorunen] ve [kaloriGorunen] üstünde açılır.
  int protein = 0, kalori = 0;
  bool proteinBilinmiyor = false, kaloriBilinmiyor = false;
  int get proteinGorunen => protein == 0 ? 90 : protein;
  int get kaloriGorunen => kalori == 0 ? 2200 : kalori;
  void proteinSec(int g) =>
      _degis(() => protein = g.clamp(kProtein.$1, kProtein.$2));
  void proteinBilinmiyorSec(bool v) => _degis(() => proteinBilinmiyor = v);
  void kaloriSec(int k) =>
      _degis(() => kalori = k.clamp(kKalori.$1, kKalori.$2));
  void kaloriBilinmiyorSec(bool v) => _degis(() => kaloriBilinmiyor = v);

  // ── Bütçe (gizli) ──────────────────────────────────────────────────────

  String? haftalikFiyat;
  int? denemeGunu;
  Future<void> _fiyatOku() async {
    final s = PurchaseService();
    String? f;
    int? g;
    for (final u in await s.getProducts()) {
      if (u.identifier == PurchaseService.weeklyProductId) f = u.priceString;
      if (u.identifier == PurchaseService.monthlyProductId) {
        g = freeTrialDays(u);
      }
    }
    if (g != null) {
      final uygun = await s.trialEligibility(const [
        PurchaseService.monthlyProductId,
      ]);
      if (uygun[PurchaseService.monthlyProductId] == false) g = null;
    }
    _degis(() {
      haftalikFiyat = f;
      denemeGunu = g;
    });
  }

  // ── Puan ───────────────────────────────────────────────────────────────

  bool _puanSoruldu = false;

  /// Sistemin puan penceresi gidene (ya da hiç gelmeyene) kadar false:
  /// sayfanın iki düğmesi o zaman belirir.
  bool puanDugmeleri = false;

  void _puanAc() {
    if (!puanDugmeleri) _degis(() => puanDugmeleri = true);
  }

  /// Sayfa oturduktan kısa süre sonra sistemin penceresini açar. Sistem
  /// pencereyi gösterip göstermediğini söylemez; uygulama öne dönünce ya da
  /// en geç birkaç saniye içinde düğmeler gelir, kimse yolsuz kalmaz.
  Future<void> _kendiligindenPuan() async {
    if (_puanSoruldu) return;
    _puanSoruldu = true;
    await Future<void>.delayed(const Duration(milliseconds: 900));
    if (_bitti) return;
    if (soru != Soru.rate) return _puanAc();
    Analytics.track('rating_ask', {'action': 'auto'});
    AppLifecycleListener? donus;
    Timer(const Duration(milliseconds: 3200), () {
      donus?.dispose();
      _puanAc();
    });
    try {
      final r = InAppReview.instance;
      if (!await r.isAvailable()) return _puanAc();
      if (_bitti) return;
      p.markReviewRequested();
      var gitti = false;
      donus = AppLifecycleListener(
        onInactive: () => gitti = true,
        onResume: () {
          if (gitti) _puanAc();
        },
      );
      await r.requestReview();
    } catch (_) {
      _puanAc();
    }
  }

  /// "Puan ver": pencereyi açar, sonra sıradaki soruya geçer. Kaç yıldız
  /// verildiğine bakılmaz.
  Future<void> puanVer() async {
    Analytics.track('rating_ask', {'action': 'rate'});
    try {
      final r = InAppReview.instance;
      if (await r.isAvailable()) {
        p.markReviewRequested();
        await r.requestReview();
      }
    } catch (_) {}
    await Future<void>.delayed(const Duration(milliseconds: 1200));
    if (!_bitti && soru == Soru.rate) ileri();
  }

  void puanSonra() {
    Analytics.track('rating_ask', {'action': 'later'});
    ileri();
  }

  // ── Bildirim izni ──────────────────────────────────────────────────────

  /// Sistemin izin penceresi açıkken true; ikinci basış iki kez sormaz.
  bool izinSoruluyor = false;

  Future<void> bildirimIzniAl() async {
    if (izinSoruluyor) return;
    _degis(() => izinSoruluyor = true);
    final s = NotificationService();
    var oldu = false;
    try {
      oldu = await s.requestPermission();
    } catch (_) {}
    try {
      // Sistem göstermeyecekse Ayarlar'da da açık görünmesin.
      await s.setEnabled(oldu, l, askPermission: false);
    } catch (_) {}
    if (_bitti) return;
    _degis(() => izinSoruluyor = false);
    if (oldu) Haptics.success();
    ileri();
  }

  void bildirimiGec() {
    if (!izinSoruluyor) ileri();
  }

  // ── Profil ─────────────────────────────────────────────────────────────

  /// Şu ana kadarki cevaplarla profil. "Bugünden bir gün", "Senin için
  /// kuruldu" ve bildirim sayfaları gerçek sayıları buradan alır.
  UserProfile taslakProfil() => UserProfile(
    name: ad.isEmpty ? 'User' : ad,
    gender: cins,
    birthDate: dogum.toIso8601String().substring(0, 10),
    currentHeight: boy.toDouble(),
    weight: kilo.toDouble(),
    fatherHeight: babaBilinmiyor
        ? Calculations.averageParentHeight(father: true, ethnicity: koken)
        : baba.toDouble(),
    motherHeight: anneBilinmiyor
        ? Calculations.averageParentHeight(father: false, ethnicity: koken)
        : anne.toDouble(),
    fatherHeightUnknown: babaBilinmiyor,
    motherHeightUnknown: anneBilinmiyor,
    ethnicity: koken,
    bedtime: yatis,
    workoutTime: antrenmanSaati,
    mealTimes: ogunler,
    dailyProtein: proteinBilinmiyor ? 0 : protein,
    dailyCalories: kaloriBilinmiyor ? 0 : kalori,
  );

  bool _kaydedildi = false;

  /// Hesaplama bitince bir kez çağrılır.
  void kaydet() {
    if (_kaydedildi) return;
    _kaydedildi = true;
    // Boyun girildiği birim uygulamanın birimi olur; değişmediyse kilo ve su
    // birimi de yerinde kalır.
    if (inc != p.useImperial) p.setUseImperial(inc);
    p.savePastHeights({
      for (final MapEntry(:key, :value) in gecmis.entries)
        if (value != null && key <= yas && value > 50 && value < 250)
          key: value,
    });
    p.setOnboardingAnswers({
      'dreamHeight': hayalBoy,
      'weeklyWorkout': antrenman,
      'sleepHours': uyku,
      'footSize': ayakUs,
      'whyTaller': List<String>.of(nedenler),
      'triedApps': denenen,
      'blockers': List<String>.of(engeller),
      'firstWhenTaller': ilkIs,
      'goalDays': hedefGun,
      'mealTimesUnknown': ogunBilinmiyor,
      'bedtimeUnknown': yatisBilinmiyor,
      'workoutTimeUnknown': antrenmanSaatiBilinmiyor,
    });
    p.setProfile(taslakProfil());

    // setProfile hatırlatıcıları kişinin saatlerine çekti; kurulumları dil
    // istediği için burada. Kişi izin vermediyse hiçbir şey kurulmaz.
    final hatirlatici = p.reminders, bag = p.reminderContext, dil = l;
    unawaited(() async {
      try {
        await NotificationService().startFirstWeek();
        await NotificationService().scheduleReminders(
          hatirlatici,
          dil,
          context: bag,
        );
      } catch (e) {
        debugPrint('Hatırlatıcı kurulamadı: $e');
      }
    }());
  }
}

/// Sonuç ekranından uygulamaya geçiş. Sonuç yeni görüldü; Pro sayfası bu
/// yüzden burada açılır (kapatma düğmesi 3 saniye sonra gelir), arkasından
/// uygulama. Pro alınırsa [gec] true döner ve sonuç ekranı açık kalır:
/// kişi parasını verdiği sayıyı görür, düğme sonra uygulamaya götürür.
class SonucGecisi {
  bool _suruyor = false;

  /// [kal]: Pro alınınca sonuç ekranında kalınır (kilitli sayı açılsın diye)
  /// ve true döner.
  Future<bool> gec(BuildContext context, {bool kal = true}) async {
    if (_suruyor) return false;
    _suruyor = true;
    Haptics.success();
    Analytics.track('onboarding_complete');
    final p = context.read<AppProvider>();
    if (!p.isPremium) {
      p.takeDailyPaywallSlot();
      await showPremiumPaywall(
        context,
        closeDelay: const Duration(seconds: 3),
        source: 'onboarding',
      );
      if (!context.mounted) return false;
      if (p.isPremium) {
        unawaited(Haptics.celebrate());
        if (kal) {
          _suruyor = false;
          return true;
        }
      }
    }
    unawaited(
      Navigator.of(context).pushReplacement(
        PageRouteBuilder<void>(
          transitionDuration: const Duration(milliseconds: 500),
          pageBuilder: (_, _, _) =>
              YeniArayuz.kabuk?.call() ?? const MainScreen(),
          transitionsBuilder: (_, a, _, c) =>
              FadeTransition(opacity: a, child: c),
        ),
      ),
    );
    return false;
  }
}
