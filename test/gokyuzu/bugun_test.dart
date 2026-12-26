import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'cekim.dart';

void main() {
  setUpAll(cekimHazirla);

  testWidgets('bugün', (t) async {
    final c = await Cekim.kur(t);
    await c.cek('bugun-1');
    // günü geceye sürükle
    final g = await t.startGesture(const Offset(330, 250));
    for (var i = 0; i < 12; i++) {
      await g.moveBy(const Offset(-14, 0));
      await t.pump(const Duration(milliseconds: 16));
    }
    for (var i = 0; i < 30; i++) {
      await t.pump(const Duration(milliseconds: 16));
    }
    await c.cek('bugun-surukle');
    await g.up();
    await c.bekle();
    await c.kaydir(420);
    await c.cek('bugun-2');
    await c.bitir();
  });

  testWidgets('bugün inç', (t) async {
    final c = await Cekim.kur(t, dil: const Locale('en'), hazirla: (p) async => p.setUseImperial(true));
    await c.cek('bugun-inc');
    await c.bitir();
  });

  testWidgets('bugün a06', (t) async {
    final c = await Cekim.kur(t, cihaz: a06);
    await c.cek('bugun-a06');
    await c.bitir();
  });
}
