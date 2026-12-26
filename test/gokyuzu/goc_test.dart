// Mağazadaki 1.7.7'den güncelleyen kullanıcı: verisi yerinde kalır, sorulara
// dönmez, yeni ekranları bir kez gezer.
import 'dart:convert';

import 'package:boyuzatma_app/gokyuzu/baslangic/akis.dart';
import 'package:boyuzatma_app/gokyuzu/kabuk.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/tur.dart';
import 'package:boyuzatma_app/gokyuzu/uygulama.dart';
import 'package:boyuzatma_app/gokyuzu/yollar.dart';
import 'package:boyuzatma_app/providers/app_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'cekim.dart';

String _gun(int once) => DateTime.now()
    .subtract(Duration(days: once))
    .toIso8601String()
    .substring(0, 10);

Map<String, dynamic> _eski({bool pro = false, int olcum = 3}) => {
  'schemaVersion': AppProvider.schemaVersion,
  'profile': {
    'name': 'Ece',
    'gender': 'female',
    'birthDate': '2010-04-02',
    'currentHeight': 158.0,
    'weight': 47.0,
    'fatherHeight': 180.0,
    'motherHeight': 165.0,
    'createdAt': '2026-10-01T10:00:00.000',
  },
  'heightRecords': [
    for (var i = olcum; i > 0; i--)
      {'date': _gun(i * 20), 'height': 160 - i * .5},
  ],
  'streak': 4,
  'bestStreak': 9,
  'isPremium': pro,
  'totalXP': 1240,
  'seenV3Tour': true,
  'journeyProgress': 3,
  'language': 'en',
  'waterByDate': {_gun(0): 600},
  'installDate': _gun(80),
};

void main() {
  setUpAll(cekimHazirla);

  Future<AppProvider> ac(WidgetTester t, Map<String, dynamic>? veri) async {
    const o = 2.0;
    t.view
      ..physicalSize = iphone.$1 * o
      ..devicePixelRatio = o
      ..padding = const FakeViewPadding(top: 59 * o, bottom: 34 * o);
    addTearDown(t.view.reset);
    if (veri != null) {
      SharedPreferences.setMockInitialValues({
        'glowup_app_data': jsonEncode(veri),
      });
    }
    final p = (await t.runAsync(hazirla))!;
    await t.pumpWidget(
      ChangeNotifierProvider.value(
        value: p,
        child: GokyuzuApp(key: UniqueKey()),
      ),
    );
    await bekle(t);
    return p;
  }

  for (final (ad, veri) in [
    ('ücretsiz', _eski()),
    ('Pro', _eski(pro: true)),
    ('hiç ölçümü yok', _eski(olcum: 0)),
  ]) {
    testWidgets('$ad kullanıcı güncelleyince verisiyle ana ekrana gelir', (
      t,
    ) async {
      final p = await ac(t, veri);
      expect(find.byType(BaslangicEkrani), findsNothing);
      expect(find.byType(Kabuk), findsOneWidget);
      expect(p.profile!.name, 'Ece');
      expect(p.totalXP, 1240);
      expect(p.bestStreak, 9);
      expect(find.byType(TurKatmani), findsOneWidget);

      for (var i = 0; i < 4; i++) {
        sekme.value = i;
        await bekle(t);
        expect(t.takeException(), isNull, reason: 'sekme $i');
      }

      p.markV3TourSeen();
      await t.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 50)),
      );
      await t.pumpWidget(const SizedBox());
      await t.pump(const Duration(seconds: 130));

      final q = await ac(t, null);
      expect(q.profile!.name, 'Ece');
      expect(find.byType(TurKatmani), findsNothing);
      await t.pumpWidget(const SizedBox());
      await t.pump(const Duration(seconds: 130));
    });
  }

  testWidgets('yeni kuran sorulardan başlar', (t) async {
    SharedPreferences.setMockInitialValues({});
    await ac(t, null);
    expect(find.byType(BaslangicEkrani), findsOneWidget);
    await t.pumpWidget(const SizedBox());
    await t.pump(const Duration(seconds: 130));
  });
}

Future<void> bekle(WidgetTester t) async {
  for (var i = 0; i < 6; i++) {
    await t.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 40)),
    );
    for (var k = 0; k < 10; k++) {
      await t.pump(const Duration(milliseconds: 50));
    }
  }
}
