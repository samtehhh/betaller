// Ekranda açık kalan uygulama gece yarısını geçince yeni güne döner.
import 'dart:convert';

import 'package:boyuzatma_app/gokyuzu/kabuk.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'cekim.dart';

void main() {
  setUpAll(cekimHazirla);
  tearDown(() => Kabuk.saat = DateTime.now);

  /// Saati verilen andan başlatır; testin sahte saatiyle birlikte ilerler.
  void saatiKur(WidgetTester t, DateTime an) {
    final bas = t.binding.clock.now();
    Kabuk.saat = () => an.add(t.binding.clock.now().difference(bas));
  }

  /// Kayıttaki adı değiştirir: uygulama yalnız baştan okursa görür.
  Future<void> kayittaAd(WidgetTester t, String ad) => t.runAsync(() async {
    final d = await SharedPreferences.getInstance();
    final m = jsonDecode(d.getString('glowup_app_data')!) as Map;
    void degistir(Map x) {
      for (final k in x.keys.toList()) {
        if (k == 'name') x[k] = ad;
        if (x[k] is Map) degistir(x[k] as Map);
      }
    }

    degistir(m);
    await d.setString('glowup_app_data', jsonEncode(m));
  });

  testWidgets(
    'açık kalan uygulama gece yarısı yeniden okur, gün içinde okumaz',
    (t) async {
      // Ayın ve yılın son günü: ertesi gün başka bir yıl.
      saatiKur(t, DateTime(2026, 12, 31, 23, 50));
      final c = await Cekim.kur(t);
      final eski = c.p.profile!.name;
      await kayittaAd(t, 'Gece');

      await t.pump(const Duration(minutes: 5));
      await c.bekle(kez: 2);
      expect(c.p.profile!.name, eski);

      await t.pump(const Duration(minutes: 6));
      await c.bekle(kez: 2);
      expect(c.p.profile!.name, 'Gece');

      // Sayaç bir sonraki geceye de kurulur.
      await kayittaAd(t, 'Gece 2');
      await t.pump(const Duration(hours: 23));
      await c.bekle(kez: 2);
      expect(c.p.profile!.name, 'Gece');
      await t.pump(const Duration(hours: 1));
      await c.bekle(kez: 2);
      expect(c.p.profile!.name, 'Gece 2');
      await c.bitir();
    },
  );
}
