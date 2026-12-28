// Eski ve yeni başlangıç soruları aynı cevaplarla yürütülür; telefona yazılan
// her şey, kurulan bildirimler ve ölçümleme olayları karşılaştırılır.
import 'dart:convert';

import 'package:boyuzatma_app/gokyuzu/baslangic/akis.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/paywall.dart';
import 'package:boyuzatma_app/providers/app_provider.dart';
import 'package:boyuzatma_app/screens/onboarding_screen.dart';
import 'package:boyuzatma_app/services/analytics.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timezone/data/latest.dart' as tzd;
import 'package:timezone/timezone.dart' as tz;

import 'baslangic_yurut.dart';
import 'cekim.dart';

/// Akışın bıraktığı her şey.
typedef Iz = ({
  List<String> olaylar,
  Map<String, Object?> kayit,
  List<String> bildirimler,
  List<String> sorular,
});

/// Bir akışı baştan sona yürütüp bıraktıklarını toplar.
Future<Iz> yurut(WidgetTester t, Kisi k, {required bool yeni}) async {
  final olaylar = <String>[];
  // Pro sayfasının günde bir kez gelen çıkış sorusu iki akışta da sorulsun.
  ProEkrani.cikisSoruldu = null;
  Analytics.onTrack = (ad, a) => olaylar.add('$ad ${a ?? {}}');
  final bildirimler = <String>[];
  AndroidFlutterLocalNotificationsPlugin.registerWith();
  TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
      .setMockMethodCallHandler(
        const MethodChannel('dexterous.com/flutter/local_notifications'),
        (m) async {
          final a = m.arguments;
          bildirimler.add(
            a is Map
                ? '${m.method} ${a['id']} ${a['title']} ${a['body']} '
                      '${a['scheduledDateTime'] ?? ''}'
                : '${m.method} $a',
          );
          return switch (m.method) {
            'pendingNotificationRequests' ||
            'getActiveNotifications' => <Object?>[],
            'initialize' ||
            'requestNotificationsPermission' ||
            'requestExactAlarmsPermission' ||
            'areNotificationsEnabled' => true,
            _ => null,
          };
        },
      );
  final c = await Cekim.kur(
    t,
    ilk: yeni ? const BaslangicEkrani() : const OnboardingScreen(),
    dolu: false,
    pro: k.pro,
    dil: k.dil,
    hazirla: (AppProvider p) async => p.setUseImperial(k.inc),
  );
  final y = Yurut(c, k, yeni);
  await y.hepsi();
  final kayit = <String, Object?>{};
  await t.runAsync(() async {
    final s = await SharedPreferences.getInstance();
    for (final a in s.getKeys().toList()..sort()) {
      final v = s.get(a);
      if (a == 'glowup_app_data') {
        final hepsi = jsonDecode(v! as String) as Map<String, dynamic>;
        // Ücretsiz gün hesabın açıldığı anda başlar; an her koşuda başkadır.
        expect(
          DateTime.parse(hepsi.remove('freeDayStart') as String),
          DateTime.parse(
            (hepsi['profile'] as Map<String, dynamic>)['createdAt'] as String,
          ).toUtc(),
        );
        for (final MapEntry(:key, :value) in hepsi.entries) {
          // Kaydın yapıldığı an her koşuda başkadır.
          // Günün görevleri de her kurulumda rastgele seçilir.
          if (key == 'activeChallenges') continue;
          if (value is Map) value.remove('createdAt');
          // Ölçümün saati de öyle: iki koşu arasında dakika dönebilir.
          kayit['$a.$key'] = jsonEncode(
            value,
          ).replaceAll(RegExp(r'"time":"\d\d:\d\d"'), '"time":""');
        }
      } else {
        kayit[a] = v;
      }
    }
  });
  await c.bitir();
  Analytics.onTrack = null;
  return (
    olaylar: olaylar,
    kayit: kayit,
    bildirimler: bildirimler,
    sorular: y.sorular,
  );
}

void main() {
  setUpAll(() async {
    await cekimHazirla();
    tzd.initializeTimeZones();
    tz.setLocalLocation(tz.getLocation('Europe/Istanbul'));
  });

  final kisiler = <String, Kisi>{
    // Kız, santim, her alete dokunur, çok seçmelilerde sıra karışık.
    'her şeyi cevaplayan kız': Kisi(
      cins: 'female',
      ad: '  Elif ',
      dogum: (DateTime.now().year - 15, 3),
      nedenler: const ['photos', 'confidence', 'clothes'],
      engeller: const ['meals', 'forget', 'bedtime'],
      denenen: 'stopped',
      koken: 'middle_eastern',
      hedef: '180',
      antrenman: '6+',
      ilkIs: 'wardrobe',
      boy: 158,
      kilo: 49,
      baba: 181,
      anne: 166,
      hayal: 172,
      ayak: 38,
      gecmis: const [155, -1, 146, 0, 131],
      uykuAdim: 3,
      yatis: const (22, 35),
      spor: const (7, 15),
      ogun: 4,
      ogunSaati: const (1, 21, 0),
      protein: 75,
      kalori: 1850,
      geriDon: true,
    ),
    // İnç, bütün "bilmiyorum"lar, izin verir, puan verir, Pro.
    'inçle ölçen, bilmiyorum diyen': Kisi(
      dil: const Locale('en'),
      inc: true,
      pro: true,
      ad: 'Sam',
      dogum: (DateTime.now().year - 13, 11),
      nedenler: const ['potential'],
      denenen: 'still',
      koken: 'asian',
      hedef: 'open',
      antrenman: '0-2',
      ilkIs: 'feelGood',
      boy: 61,
      kilo: 108,
      babaYok: true,
      anneYok: true,
      hayal: 74,
      uykuAdim: -2,
      yatisYok: true,
      sporYok: true,
      ogunYok: true,
      ogun: 5,
      proteinYok: true,
      kaloriYok: true,
      puanVer: true,
      izin: true,
    ),
    // Yalnız zorunlu seçimler; aletlere hiç dokunmaz, yaşları olduğu gibi
    // onaylar.
    'hiçbir alete dokunmayan': const Kisi(
      cins: 'other',
      koken: 'no_answer',
      gecmis: [0, 0, 0, 0, 0, 0, 0],
      hedef: '90',
    ),
    // Dokuz yaşında: geçmiş boy sorulmaz. Birimi boy sayfasında çevirir.
    'geçmiş boyu olmayan küçük': Kisi(
      dil: const Locale('de'),
      birimCevir: true,
      dogum: (DateTime.now().year - 10, 1),
      boy: 54,
      kilo: 70,
      baba: 70,
      anne: 65,
      hayal: 190,
      hedef: '120',
      geriDon: true,
      izin: true,
    ),
  };

  for (final MapEntry(key: ad, value: k) in kisiler.entries) {
    testWidgets('eski ve yeni aynı: $ad', (t) async {
      final eski = await yurut(t, k, yeni: false);
      final yeni = await yurut(t, k, yeni: true);
      expect(yeni.sorular, eski.sorular);
      expect(eski.olaylar.first, startsWith('onboarding_start'));
      expect(eski.olaylar.join(), contains('onboarding_complete'));
      expect(yeni.olaylar, eski.olaylar);
      expect(eski.kayit['glowup_app_data.profile'], isNot('null'));
      expect(yeni.kayit, eski.kayit);
      expect(yeni.bildirimler, eski.bildirimler);
      if (k.izin) {
        expect(eski.bildirimler.join(), contains('zonedSchedule'));
      }
    });
  }
}
