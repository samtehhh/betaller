// 1.7.7 (30 Kasım 2026) iPad'de reddedildi: Devam'a sayfa kayarken ikinci kez
// dokunulunca sıra ilerliyor, ekran geride kalıyor ve düğme kilitleniyordu.
// Yeni akış baştan sona her Devam'a iki kez dokunularak yürünür; hiçbir soru
// atlanmamalı, hiçbir sayfada kalınmamalı.
import 'package:boyuzatma_app/gokyuzu/baslangic/akis.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_test/flutter_test.dart';

import 'baslangic_yurut.dart';
import 'cekim.dart';

void main() {
  setUpAll(() async {
    await cekimHazirla();
    AndroidFlutterLocalNotificationsPlugin.registerWith();
  });

  for (final (ad, olcu) in const [
    ('iPad Air 11', Size(820, 1180)),
    ('iPhone SE', Size(375, 667)),
  ]) {
    for (final ms in const [16, 60, 180, 320]) {
      testWidgets('$ad, ikinci dokunuş $ms ms sonra', (t) async {
        final c = await Cekim.kur(
          t,
          ilk: const BaslangicEkrani(),
          dolu: false,
          pro: false,
          cihaz: (olcu, const EdgeInsets.only(top: 24, bottom: 20)),
        );
        await Yurut(
          c,
          Kisi(ad: 'Sam', dogum: (DateTime.now().year - 16, 3)),
          true,
          ciftMs: ms,
        ).hepsi();
        await c.bitir();
      });
    }
  }
}
