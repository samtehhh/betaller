import 'package:flutter/foundation.dart';

import '../../utils/daily_targets.dart';
import '../../utils/haptics.dart';

/// Antrenmanın o anki evresi.
enum Evre {
  /// Yeni harekete geçerken 5 saniye.
  hazir,

  /// Süreli iş (tutuş, koşu, seans).
  sure,

  /// Tekrarlı iş: ritim akar, bitişi kişi söyler.
  tekrar,

  /// İki taraf arasında 5 saniye.
  taraf,

  dinlen,
  bitti,
}

/// Antrenmanın akışı. Saati ekran verir ([ilerle]); burada yalnız sıra,
/// süre ve sayım vardır.
class AntrenmanMotoru extends ChangeNotifier {
  final List<MoveDose> hareketler;
  final ValueChanged<String> bitince;

  /// Son üç saniyenin her biri; 0 ise süre doldu.
  final void Function(int kalan) tik;

  AntrenmanMotoru({
    required this.hareketler,
    required Set<String> biten,
    required this.bitince,
    required this.tik,
  }) : biten = hareketler.every((m) => biten.contains(m.routineId))
           ? <String>{}
           : {...biten} {
    _i = hareketler.indexWhere((m) => !this.biten.contains(m.routineId));
    if (_i < 0) _i = 0;
    _evreyeGec(Evre.hazir, hazirSn);
  }

  static const hazirSn = 5.0;

  final Set<String> biten;

  int _i = 0;
  int _set = 0;
  int _taraf = 0;
  Evre _evre = Evre.hazir;
  bool _duruyor = false;

  /// Evrenin bütün süresi, sn. Tekrarda ritmin tamamı.
  double toplam = hazirSn;

  /// Evreden kalan, sn. Çizim bunu dinler; ekran her karede kurulmaz.
  final kalan = ValueNotifier<double>(hazirSn);

  /// Durmadan geçen süre, sn.
  double gecen = 0;
  int yapilanSet = 0;
  final buOturum = <String>{};

  int get sira => _i;
  int get set => _set;
  int get taraf => _taraf;
  Evre get evre => _evre;
  bool get duruyor => _duruyor;
  MoveDose get hareket => hareketler[_i];
  bool get sonSet => _set >= _setSayisi - 1;
  int get _setSayisi => hareket.kind == DoseKind.session ? 1 : hareket.sets;
  int get setSayisi => _setSayisi;
  bool get ikiTaraf => hareket.perSide && hareket.kind != DoseKind.session;
  bool get hepsiBitti => biten.length >= hareketler.length;

  bool get hareketTekrarli => hareket.kind == DoseKind.reps;

  /// Bir setin (bir tarafın) süresi, sn.
  double get isSuresi => switch (hareket.kind) {
    DoseKind.reps => (hareket.amount * hareket.secondsPerRep).toDouble(),
    DoseKind.hold || DoseKind.timed => hareket.amount.toDouble(),
    DoseKind.session => hareket.amount * 60.0,
  };

  /// Ritmin o anki tekrarı, 0..amount arası sürekli.
  double get ritim => hareket.kind == DoseKind.reps && _evre == Evre.tekrar
      ? (toplam - kalan.value) / hareket.secondsPerRep
      : 0;

  /// Bundan sonra gelecek, bitmemiş hareket; yoksa null.
  MoveDose? get siradaki {
    final n = _sonraki();
    return n == null ? null : hareketler[n];
  }

  void _evreyeGec(Evre e, double sn) {
    _evre = e;
    toplam = sn;
    kalan.value = sn;
  }

  /// Saati [sn] kadar yürütür.
  void ilerle(double sn) {
    if (_duruyor || _evre == Evre.bitti || sn <= 0) return;
    gecen += sn;
    final once = kalan.value;
    if (once <= 0) return; // ritim doldu, "Yaptım" bekleniyor
    final yeni = once - sn;
    if (_evre == Evre.tekrar) {
      final adim = hareket.secondsPerRep;
      final a = ((toplam - once) / adim).floor();
      kalan.value = yeni < 0 ? 0 : yeni;
      if (((toplam - kalan.value) / adim).floor() != a) Haptics.select();
      return;
    }
    for (var k = 3; k >= 1; k--) {
      if (once > k && yeni <= k) tik(k);
    }
    kalan.value = yeni < 0 ? 0 : yeni;
    if (yeni > 0) return;
    tik(0);
    switch (_evre) {
      case Evre.hazir || Evre.taraf || Evre.dinlen:
        _calis();
      case Evre.sure:
        _isBitti();
      case Evre.tekrar || Evre.bitti:
        break;
    }
    notifyListeners();
  }

  void _calis() {
    _evreyeGec(
      hareket.kind == DoseKind.reps ? Evre.tekrar : Evre.sure,
      isSuresi,
    );
  }

  /// Bir tarafın işi bitti.
  void _isBitti() {
    if (ikiTaraf && _taraf == 0) {
      _taraf = 1;
      _evreyeGec(Evre.taraf, hazirSn);
      return;
    }
    yapilanSet++;
    _taraf = 0;
    if (!sonSet) {
      _set++;
      _evreyeGec(Evre.dinlen, hareket.restSeconds.toDouble());
      return;
    }
    final m = hareket;
    final id = m.routineId;
    if (biten.add(id)) {
      buOturum.add(id);
      bitince(id);
    }
    final n = _sonraki();
    if (n == null) {
      bitir(bildir: false);
      return;
    }
    _i = n;
    _set = 0;
    _evreyeGec(Evre.dinlen, m.restSeconds.clamp(15, 60).toDouble());
  }

  int? _sonraki() {
    bool acik(int i) => !biten.contains(hareketler[i].routineId);
    for (var i = _i + 1; i < hareketler.length; i++) {
      if (acik(i)) return i;
    }
    for (var i = 0; i < _i; i++) {
      if (acik(i)) return i;
    }
    return null;
  }

  // ── Kişinin eylemleri ───────────────────────────────────────────────

  /// Hazırlığı, taraf arasını ya da dinlenmeyi geçip işe başlar.
  void hemenBasla() {
    if (_evre != Evre.hazir && _evre != Evre.taraf && _evre != Evre.dinlen) {
      return;
    }
    _duruyor = false;
    _calis();
    notifyListeners();
  }

  /// "Yaptım" ya da "Sonraki set": süreyi beklemeden işi bitirir.
  void isiBitir() {
    if (_evre != Evre.sure && _evre != Evre.tekrar) return;
    _duruyor = false;
    Haptics.success();
    _isBitti();
    notifyListeners();
  }

  void dinlenmeUzat([int sn = 15]) {
    if (_evre != Evre.dinlen) return;
    kalan.value += sn;
    if (kalan.value > toplam) toplam = kalan.value;
    notifyListeners();
  }

  void duraklat([bool? dur]) {
    if (_evre == Evre.bitti) return;
    final v = dur ?? !_duruyor;
    if (v == _duruyor) return;
    _duruyor = v;
    notifyListeners();
  }

  /// Listeden ya da oklarla bir harekete geçer; set başa döner.
  void hareketeGit(int i) {
    if (_evre == Evre.bitti || i < 0 || i >= hareketler.length) return;
    _i = i;
    _set = 0;
    _taraf = 0;
    _duruyor = false;
    _evreyeGec(Evre.hazir, hazirSn);
    notifyListeners();
  }

  /// Hareketi yapılmamış bırakıp ilerler; geride kalan yoksa bitirir.
  void hareketiGec() {
    final n = _sonraki();
    n == null ? bitir() : hareketeGit(n);
  }

  /// Hareket başladıysa başa sarar, yeni açıldıysa bir öncekine döner.
  void geri() {
    final basta = _set == 0 && (_evre == Evre.hazir || _evre == Evre.dinlen);
    hareketeGit(basta && _i > 0 ? _i - 1 : _i);
  }

  void bitir({bool bildir = true}) {
    _evreyeGec(Evre.bitti, 0);
    _duruyor = false;
    if (bildir) notifyListeners();
  }

  @override
  void dispose() {
    kalan.dispose();
    super.dispose();
  }
}
