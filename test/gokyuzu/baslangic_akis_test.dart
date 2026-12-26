// Yeni kullanıcının gördüğü bütün başlangıç soruları, sırayla: açılıştan
// uygulamanın içine. Her sayfanın ilk hali (`a`) ve cevaplanmış hali (`b`).
import 'package:boyuzatma_app/gokyuzu/baslangic/akis.dart';
import 'package:boyuzatma_app/gokyuzu/baslangic/durum.dart';
import 'package:boyuzatma_app/screens/onboarding_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_test/flutter_test.dart';

import 'baslangic_yurut.dart';
import 'cekim.dart';

const se = (Size(375, 667), EdgeInsets.only(top: 20));
const kucuk = (Size(360, 800), EdgeInsets.only(top: 24, bottom: 24));

/// `--dart-define=ESKI=true`: aynı kişi eski ekranda, yan yana koymak için.
const eskiyi = bool.fromEnvironment('ESKI');

final kerem = Kisi(
  ad: 'Kerem',
  dogum: (DateTime.now().year - 16, 3),
  nedenler: const ['sports', 'confidence'],
  engeller: const ['forget', 'meals', 'bedtime'],
  denenen: 'stopped',
  boy: 172,
  kilo: 61,
  baba: 178,
  anne: 164,
  ayak: 43,
  gecmis: const [167, 160, 153, -1, 141, 136],
  hayal: 185,
  uykuAdim: 1,
  yatis: const (23, 30),
  spor: const (17, 0),
  ogun: 4,
  protein: 95,
  kalori: 2400,
);

final ela = Kisi(
  cins: 'female',
  ad: 'Ela',
  dil: const Locale('en'),
  inc: true,
  dogum: (DateTime.now().year - 14, 6),
  nedenler: const ['clothes'],
  engeller: const ['time'],
  denenen: 'still',
  boy: 62,
  kilo: 104,
  babaYok: true,
  baba: 71,
  anne: 65,
  koken: 'asian',
  gecmis: const [150, 143, 0, 131],
  hayal: 68,
  hedef: '180',
  antrenman: '0-2',
  yatisYok: true,
  sporYok: true,
  ogunYok: true,
  proteinYok: true,
  kaloriYok: true,
  ilkIs: 'wardrobe',
);

void main() {
  setUpAll(() async {
    await cekimHazirla();
    AndroidFlutterLocalNotificationsPlugin.registerWith();
  });

  Future<void> gez(
    WidgetTester t,
    String on,
    Kisi k, {
    (Size, EdgeInsets) cihaz = iphone,
    bool yeni = true,
  }) async {
    final c = await Cekim.kur(
      t,
      ilk: yeni ? const BaslangicEkrani() : const OnboardingScreen(),
      dolu: false,
      pro: k.pro,
      cihaz: cihaz,
      dil: k.dil,
      hazirla: (p) async => p.setUseImperial(k.inc),
    );
    await Yurut(
      c,
      k,
      yeni,
      kare: (Soru s, bool sonra) async {
        await c.bekle(kez: 3);
        final no = '${s.index}'.padLeft(2, '0');
        await c.cek('$on-$no-${s.name}-${sonra ? 'b' : 'a'}');
      },
    ).hepsi();
    await c.cek('$on-99-uygulama');
    await c.bitir();
  }

  if (eskiyi) {
    testWidgets('eski', (t) => gez(t, 'eski-iphone', kerem, yeni: false));
    return;
  }
  testWidgets('iphone', (t) => gez(t, 'akis-iphone', kerem));
  testWidgets('a06', (t) => gez(t, 'akis-a06', kerem, cihaz: a06));
  testWidgets('kız, inç, İngilizce', (t) => gez(t, 'akis-ela', ela));
  testWidgets('küçük iPhone', (t) => gez(t, 'akis-se', kerem, cihaz: se));
  testWidgets(
    'Almanca',
    (t) => gez(
      t,
      'akis-de',
      const Kisi(
        dil: Locale('de'),
        ad: 'Maximilian',
        nedenler: ['impression', 'potential'],
        engeller: ['exercises', 'motivation'],
        denenen: 'stopped',
        gecmis: [0, 0, 0, 0, 0, 0, 0],
        ogun: 6,
        ilkIs: 'photos',
      ),
      cihaz: kucuk,
    ),
  );
}
