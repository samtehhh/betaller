// Birleşince ortaya çıkan işler: tek fotoğraflı hareket ve tarifler, geri
// tuşuyla biten tur.
import 'package:boyuzatma_app/gokyuzu/ekranlar/ayar.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/kitaplik.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/tarif.dart';
import 'package:boyuzatma_app/gokyuzu/ekranlar/tur.dart';
import 'package:boyuzatma_app/gokyuzu/kabuk.dart';
import 'package:boyuzatma_app/gokyuzu/yollar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'cekim.dart';

void main() {
  setUpAll(cekimHazirla);

  testWidgets('ayarlardan açılan tur geri tuşuyla biter', (t) async {
    final c = await Cekim.kur(t);
    final k = t.element(find.byType(Kabuk));
    sayfaAc(k, const AyarEkrani());
    await c.bekle();
    await t.scrollUntilVisible(find.text('Turu yeniden izle'), 200);
    await c.bas(find.text('Turu yeniden izle'));
    await c.bekle();
    expect(find.byType(TurKatmani), findsOneWidget);
    await t.binding.handlePopRoute();
    await c.bekle();
    expect(find.byType(TurKatmani), findsNothing);
    expect(find.byType(Kabuk), findsOneWidget);
    await c.bitir();
  });

  testWidgets('hareket fotoğrafları', (t) async {
    final c = await Cekim.kur(t);
    final k = t.element(find.byType(Kabuk));
    for (final id in ['bird_dog', 'puppy_pose', 'high_knees']) {
      final r = c.p.allRoutines.firstWhere((r) => r.id == id);
      hareketAc(k, r);
      await c.bekle();
      await c.cek('bir-$id');
      Navigator.of(k).pop();
      await c.bekle(kez: 3);
    }
    sayfaAc(k, const KitaplikEkrani());
    await c.bekle();
    for (var i = 1; i < 5; i++) {
      await c.cek('bir-kitaplik-$i');
      await c.kaydir(700);
    }
    await c.bitir();
  });

  testWidgets('tarif fotoğrafları', (t) async {
    final c = await Cekim.kur(t, ilk: const TarifEkrani());
    await c.cek('bir-tarif-1');
    await c.bas(find.text('Tarife bak'));
    await c.cek('bir-tarif-ayrinti');
    Navigator.of(t.element(find.byType(TarifEkrani, skipOffstage: false))).pop();
    await c.bekle(kez: 3);
    await c.kaydir(600);
    await c.cek('bir-tarif-2');
    await c.bitir();
  });

  testWidgets('sekmeler', (t) async {
    final c = await Cekim.kur(t);
    await c.cek('bir-bugun');
    for (final ad in ['Boyum', 'Plan', 'Ben']) {
      await c.bas(find.text(ad).last);
      await c.bekle();
      await c.cek('bir-${ad.toLowerCase()}');
    }
    await c.bas(find.text('Plan').last);
    await c.bas(find.text('Beslenme'));
    await c.kaydir(1500);
    await c.cek('bir-beslenme');
    await c.bitir();
  });
}
