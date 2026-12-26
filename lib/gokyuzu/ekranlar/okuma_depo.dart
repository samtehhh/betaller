import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Hangi yazının ne kadarı okundu. Sonuna gelen yazı "okundu" sayılır.
class Okunan extends ChangeNotifier {
  Okunan._();
  static final Okunan i = Okunan._();
  static const _anahtar = 'gokyuzu_okunan';

  /// Yazı kimliği -> 0..1
  Map<String, double> _oran = {};
  bool _yuklendi = false;

  Future<void> yukle() async {
    if (_yuklendi) return;
    _yuklendi = true;
    try {
      final p = await SharedPreferences.getInstance();
      final s = p.getString(_anahtar);
      if (s == null) return;
      _oran = {
        for (final e in (jsonDecode(s) as Map).entries)
          '${e.key}': (e.value as num).toDouble(),
      };
      notifyListeners();
    } catch (e) {
      debugPrint('Okunan yazılar okunamadı: $e');
    }
  }

  double oran(String id) => _oran[id] ?? 0;
  bool bitti(String id) => oran(id) >= 1;

  /// Geri kaydırmak okunanı azaltmaz.
  void yaz(String id, double v) {
    final y = v >= .95 ? 1.0 : v.clamp(0.0, 1.0);
    if (y <= oran(id)) return;
    _oran = {..._oran, id: y};
    notifyListeners();
    SharedPreferences.getInstance().then(
      (p) => p.setString(_anahtar, jsonEncode(_oran)),
    );
  }

  void sifirla([Map<String, double> v = const {}]) {
    _oran = {...v};
    _yuklendi = true;
    notifyListeners();
  }

  /// Hesap silinince okuma kaydı da gider.
  Future<void> sil() async {
    sifirla();
    await (await SharedPreferences.getInstance()).remove(_anahtar);
  }
}
