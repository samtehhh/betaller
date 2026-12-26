import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../utils/daily_plan.dart';

/// Yeni arayüzün eklediği, ana veri katmanında yeri olmayan küçük bilgiler:
/// ölçümün saati, kardeşler, ücretsiz haftalık antrenman.
class Depo extends ChangeNotifier {
  Depo._();
  static final Depo i = Depo._();
  static const _anahtar = 'gokyuzu_depo';

  /// Ölçüm günü (yyyy-MM-dd) -> gece yarısından dakika.
  Map<String, int> _saat = {};

  /// {'ad', 'boy', 'yas'}
  List<Map<String, dynamic>> _kardes = [];

  /// Ücretsiz antrenmanın harcandığı hafta (pazartesi).
  String _hafta = '';

  /// İlk günün deneyi: 'gun' başladığı gün, 'aksam' ve 'sabah' cm, 'bitti'.
  Map<String, dynamic> _ilkGun = {};

  /// Pro sayfasındaki "deneme bitmeden haber ver" seçimi.
  bool _denemeHaberi = true;

  /// Süren bedava deneme: 'son' ilk ödeme günü (ISO), 'fiyat' mağazanın
  /// yazısı, 'paket' ölçüm adı, 'iptal' yenileme mağazadan kapatıldı.
  /// Bildirimler kapanıp açılınca haber buradan yeniden kurulur.
  Map<String, dynamic> _deneme = {};

  /// Bugün ekranının açılış süzülmesi bu açılışta oynadı mı (kaydedilmez).
  bool girisOynadi = false;

  Future<void> yukle() async {
    try {
      final p = await SharedPreferences.getInstance();
      final s = p.getString(_anahtar);
      if (s == null) return;
      final j = jsonDecode(s) as Map;
      _saat = {
        for (final e in (j['saat'] as Map? ?? const {}).entries)
          '${e.key}': (e.value as num).toInt(),
      };
      _kardes = [
        for (final e in (j['kardes'] as List? ?? const []))
          Map<String, dynamic>.from(e as Map),
      ];
      _hafta = j['hafta'] as String? ?? '';
      _ilkGun = Map<String, dynamic>.from(j['ilkGun'] as Map? ?? const {});
      _denemeHaberi = j['denemeHaberi'] as bool? ?? true;
      _deneme = Map<String, dynamic>.from(j['deneme'] as Map? ?? const {});
      notifyListeners();
    } catch (e) {
      debugPrint('Depo okunamadı: $e');
    }
  }

  Future<void> _yaz() async {
    notifyListeners();
    final p = await SharedPreferences.getInstance();
    await p.setString(
      _anahtar,
      jsonEncode({
        'saat': _saat,
        'kardes': _kardes,
        'hafta': _hafta,
        'ilkGun': _ilkGun,
        'denemeHaberi': _denemeHaberi,
        'deneme': _deneme,
      }),
    );
  }

  int? olcumSaati(String gun) => _saat[gun];
  void olcumSaatiYaz(String gun, int? dk) {
    if (dk == null) {
      _saat.remove(gun);
    } else {
      _saat[gun] = dk;
    }
    _yaz();
  }

  List<Map<String, dynamic>> get kardesler => List.unmodifiable(_kardes);
  void kardeslerYaz(List<Map<String, dynamic>> l) {
    _kardes = [for (final k in l) Map<String, dynamic>.from(k)];
    _yaz();
  }

  bool get haftalikAntrenmanDurur => _hafta != weekKey();
  void haftalikAntrenmaniHarca() {
    _hafta = weekKey();
    _yaz();
  }

  Map<String, dynamic> get ilkGun => Map.unmodifiable(_ilkGun);
  void ilkGunYaz(Map<String, dynamic> v) {
    _ilkGun = {...v};
    _yaz();
  }

  bool get denemeHaberi => _denemeHaberi;
  void denemeHaberiYaz(bool v) {
    _denemeHaberi = v;
    _yaz();
  }

  Map<String, dynamic> get deneme => Map.unmodifiable(_deneme);
  void denemeYaz(Map<String, dynamic> v) {
    _deneme = {...v};
    _yaz();
  }

  /// [denemeKalsin] süren bedava denemeyi ve haber seçimini korur: veri silinse de
  /// abonelik sürer, ilk ödemeden önceki haber kaybolmaz.
  Future<void> sifirla({
    bool denemeKalsin = false,
    Map<String, int> saat = const {},
    List<Map<String, dynamic>> kardes = const [],
  }) {
    _saat = {...saat};
    _kardes = [
      for (final k in kardes) {...k},
    ];
    _hafta = '';
    _ilkGun = {};
    if (!denemeKalsin) {
      _denemeHaberi = true;
      _deneme = {};
    }
    return _yaz();
  }
}
