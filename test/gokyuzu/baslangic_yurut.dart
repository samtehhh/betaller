// Başlangıç sorularını bir kişinin cevaplarıyla baştan sona yürüten sürücü.
// Eski (`OnboardingScreen`) ve yeni (`BaslangicEkrani`) akışta aynı işi yapar.
//
// İki akış da gerçek düğme ve seçeneklerine dokunularak ilerler. Yalnız sayı
// aletleri dokunmadan ayarlanır: eskide çark `jumpToItem` ile çevrilir
// (gerçek `onSelectedItemChanged` çalışır), yenide aletin çağırdığı durum
// işlevi çağrılır; aletlerin parmakla çalıştığı kendi testlerindedir.
import 'package:boyuzatma_app/gokyuzu/baslangic/akis.dart';
import 'package:boyuzatma_app/gokyuzu/baslangic/durum.dart';
import 'package:boyuzatma_app/gokyuzu/baslangic/ortak_alet.dart' show Cark;
import 'package:boyuzatma_app/gokyuzu/kabuk.dart';
import 'package:boyuzatma_app/gokyuzu/parcalar.dart';
import 'package:boyuzatma_app/l10n/app_localizations.dart';
import 'package:flutter/cupertino.dart' show CupertinoIcons, CupertinoPicker;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'cekim.dart';

/// Bir kişinin cevapları. null: alete dokunmadan geçer.
class Kisi {
  final Locale dil;
  final bool inc, pro;
  final String cins, ad;
  final (int yil, int ay)? dogum;
  final List<String> nedenler, engeller;
  final String denenen, koken, hedef, antrenman, ilkIs;
  final int? boy, kilo, baba, anne, hayal;

  /// Boy sayfasında birimi çevirir (cevaplar ondan sonra o birimdedir).
  final bool birimCevir;
  final bool babaYok, anneYok;
  final double? ayak;

  /// Yakından uzağa; -1 atla, 0 dokunmadan onayla. null: tümünü atla.
  final List<int>? gecmis;
  final int uykuAdim;
  final (int, int)? yatis, spor;
  final bool yatisYok, sporYok, ogunYok, proteinYok, kaloriYok;
  final int? ogun, protein, kalori;

  /// Yalnız saat: eski yaprakta dakika çarkı saati, saat çarkı dakikayı ilk
  /// haline döndürüyor (12:00 → 21:40 yazılamıyor); yenide ikisi de kalır.
  final (int sira, int saat, int dakika)? ogunSaati;
  final bool puanVer, izin;

  /// Hedef sayfasından üç soru geri gidip aynı yolu yeniden yürür.
  final bool geriDon;

  const Kisi({
    this.dil = const Locale('tr'),
    this.inc = false,
    this.pro = false,
    this.cins = 'male',
    this.ad = '',
    this.dogum,
    this.nedenler = const ['sports'],
    this.engeller = const ['forget'],
    this.denenen = 'first',
    this.koken = 'white',
    this.hedef = '365',
    this.antrenman = '3-5',
    this.ilkIs = 'team',
    this.boy,
    this.kilo,
    this.baba,
    this.anne,
    this.hayal,
    this.birimCevir = false,
    this.babaYok = false,
    this.anneYok = false,
    this.ayak,
    this.gecmis,
    this.uykuAdim = 0,
    this.yatis,
    this.spor,
    this.yatisYok = false,
    this.sporYok = false,
    this.ogunYok = false,
    this.proteinYok = false,
    this.kaloriYok = false,
    this.ogun,
    this.protein,
    this.kalori,
    this.ogunSaati,
    this.puanVer = false,
    this.izin = false,
    this.geriDon = false,
  });
}

class Yurut {
  final Cekim c;
  final Kisi k;
  final bool yeni;
  final sorular = <String>[];

  /// Her soruya varınca (`sonra: false`) ve oradan ayrılmadan hemen önce
  /// (`sonra: true`) çağrılır; kare almak için.
  final Future<void> Function(Soru s, bool sonra)? kare;

  /// Sayfa kayarken ikinci dokunuşun gecikmesi; null: tek dokunuş.
  final int? ciftMs;
  Yurut(this.c, this.k, this.yeni, {this.kare, this.ciftMs});

  WidgetTester get t => c.t;
  AppLocalizations get l => lookupAppLocalizations(k.dil);
  BaslangicDurum get d => t.widget<SoruCetveli>(find.byType(SoruCetveli)).d;
  bool _inc = false;

  Soru get soru =>
      Soru.values[t
          .widget<PageView>(find.byType(PageView).first)
          .controller!
          .page!
          .round()];

  Future<void> _dur() async {
    for (var i = 0; i < 6; i++) {
      await t.pump(const Duration(milliseconds: 150));
    }
  }

  Future<void> bas(Finder f, {bool cift = false}) async {
    final yer = t.getCenter(f);
    await t.tap(f);
    if (cift && ciftMs != null) {
      await t.pump(Duration(milliseconds: ciftMs!));
      await t.tapAt(yer);
    }
    await _dur();
  }

  Future<void> yazi(String s) async {
    // Korece ve Japoncada harfler arasında görünmez "bölme" imi durur.
    String duz(String? x) => (x ?? '').replaceAll('\u2060', '');
    final f = find
        .byWidgetPredicate((w) => w is Text && duz(w.data) == duz(s))
        .last;
    if (find
        .ancestor(of: f, matching: find.byType(SingleChildScrollView))
        .evaluate()
        .isNotEmpty) {
      await t.ensureVisible(f);
      await t.pump();
    }
    await bas(f);
  }

  /// Eski ekranda [i]. çarkı [n]. satıra çevirir.
  Future<void> cark(int i, int n) async {
    final f = find.byType(CupertinoPicker).at(i);
    t.widget<CupertinoPicker>(f).scrollController!.jumpToItem(n);
    await _dur();
  }

  Future<void> bekle(Soru s) async {
    expect(soru, s, reason: yeni ? 'yeni akış' : 'eski akış');
    sorular.add(s.name);
    await kare?.call(s, false);
  }

  Future<void> devam() async {
    await kare?.call(soru, true);
    yeni
        ? await bas(find.byKey(const ValueKey('baslangic-devam')), cift: true)
        : await yazi(l.continueBtn);
  }

  Future<void> geri() => bas(
    yeni
        ? find.byWidgetPredicate((w) => w is YuvarlakDugme).first
        : find.byIcon(CupertinoIcons.chevron_left),
  );

  Future<void> tarti(int i, int deger, void Function() yeniyi, int eski) async {
    if (yeni) {
      yeniyi();
      await _dur();
    } else {
      await cark(i, eski);
    }
  }

  /// Boy çarkı: santimde tek, inçte iki çark.
  Future<void> boyla(
    int ilkCark,
    int deger, {
    required bool inc,
    required int enAzCm,
    required int enAzFt,
    required void Function() yeniyi,
  }) async {
    if (yeni) {
      yeniyi();
      await _dur();
    } else if (inc) {
      await cark(ilkCark, deger ~/ 12 - enAzFt);
      await cark(ilkCark + 1, deger % 12);
    } else {
      await cark(ilkCark, deger - enAzCm);
    }
  }

  Future<void> saat((int, int) s, void Function(int) yeniyi) async {
    if (yeni) {
      yeniyi(s.$1 * 60 + s.$2);
      await _dur();
    } else {
      await cark(0, s.$1);
      await cark(1, s.$2 ~/ 5);
    }
  }

  static const _neden = {
    'confidence': 0,
    'impression': 1,
    'sports': 2,
    'clothes': 3,
    'photos': 4,
    'potential': 5,
  };
  String nedenAdi(String id) => [
    l.obWhyConfidence,
    l.obWhyImpression,
    l.obWhySports,
    l.obWhyClothes,
    l.obWhyPhotos,
    l.obWhyPotential,
  ][_neden[id]!];
  String engelAdi(String id) => switch (id) {
    'forget' => l.obBlockForget,
    'time' => l.obBlockTime,
    'exercises' => l.obBlockExercises,
    'motivation' => l.obBlockMotivation,
    'bedtime' => l.obBlockBedtime,
    _ => l.obBlockMeals,
  };

  Future<void> gecmisSayfasi() async {
    final g = k.gecmis;
    if (g == null) return yazi(l.obSkipAll);
    for (final (i, v) in g.indexed) {
      if (v > 0) {
        if (yeni) {
          d.gecmisSec(v.toDouble());
          await _dur();
        } else {
          await cark(0, v - 100);
        }
      }
      if (v == -1) {
        await yazi(l.obSkip);
      } else if (yeni) {
        await bas(find.byKey(const ValueKey('gecmis-ileri')));
      } else {
        await yazi(i == g.length - 1 ? l.continueBtn : l.obNext);
      }
    }
  }

  Future<void> hepsi() async {
    _inc = k.inc;
    await bekle(Soru.intro);
    await yazi(l.letsStart);
    await bekle(Soru.painHook);
    await devam();

    await bekle(Soru.gender);
    if (k.cins != 'male') {
      await yazi(k.cins == 'female' ? l.female : l.other);
    }
    await devam();

    await bekle(Soru.name);
    if (k.ad.isNotEmpty) {
      await t.enterText(find.byType(TextField), k.ad);
      await _dur();
    }
    await devam();

    await bekle(Soru.birthDate);
    if (k.dogum case (final yil, final ay)) {
      if (yeni) {
        void cevir(String ad, int n) =>
            t.widget<Cark>(find.byKey(ValueKey(ad))).denetci.jumpToItem(n);
        cevir('dogum-yil', yil - (DateTime.now().year - kEnBuyukYas));
        await _dur();
        cevir('dogum-ay', ay - 1);
        await _dur();
      } else {
        await cark(0, ay - 1);
        await cark(1, DateTime.now().year - kEnKucukYas - yil);
      }
    }
    await devam();

    await bekle(Soru.whyTaller);
    for (final n in k.nedenler) {
      await yazi(nedenAdi(n));
    }
    await devam();
    await bekle(Soru.triedApps);
    await yazi(switch (k.denenen) {
      'stopped' => l.obTriedStopped,
      'still' => l.obTriedStill,
      _ => l.obTriedFirst,
    });
    await devam();

    await bekle(Soru.heightWeight);
    if (k.birimCevir) {
      await yazi(_inc ? l.metricShort : l.imperialShort);
      _inc = !_inc;
    }
    if (k.boy case final v?) {
      await boyla(
        0,
        v,
        inc: _inc,
        enAzCm: 100,
        enAzFt: 3,
        yeniyi: () => _inc ? d.boyIncSec(v) : d.boySec(v),
      );
    }
    if (k.kilo case final v?) {
      await tarti(
        _inc ? 2 : 1,
        v,
        () => _inc ? d.kiloLbSec(v) : d.kiloSec(v),
        v - (_inc ? 66 : 30),
      );
    }
    await devam();

    await bekle(Soru.parents);
    for (final (baba, v) in [(true, k.baba), (false, k.anne)]) {
      if (v == null) continue;
      await boyla(
        baba ? 0 : (_inc ? 2 : 1),
        v,
        inc: _inc,
        enAzCm: 100,
        enAzFt: 4,
        yeniyi: () => _inc
            ? d.ebeveynIncSec(baba: baba, toplam: v)
            : d.ebeveynSec(baba: baba, cm: v),
      );
    }
    for (final (yok, eski, yeniAd) in [
      (k.babaYok, 'father', 'baba'),
      (k.anneYok, 'mother', 'anne'),
    ]) {
      if (!yok) continue;
      await bas(
        find.byKey(
          ValueKey(
            yeni ? 'ebeveyn-bilinmiyor-$yeniAd' : 'parent-unknown-$eski',
          ),
        ),
      );
    }
    await devam();

    await bekle(Soru.ethnicity);
    await yazi(switch (k.koken) {
      'white' => l.whiteCaucasian,
      'black' => l.blackAfricanAmerican,
      'hispanic' => l.hispanicLatino,
      'asian' => l.asian,
      'middle_eastern' => l.middleEasternIndigenous,
      _ => l.dontWantToAnswer,
    });
    await devam();

    await bekle(Soru.footSize);
    if (k.ayak case final v?) {
      if (yeni) {
        d.ayakSec(v);
        await _dur();
      } else {
        await cark(0, (v - 36).round());
      }
    }
    await devam();

    final gecmisVar = soru == Soru.pastHeights;
    if (gecmisVar) {
      await bekle(Soru.pastHeights);
      await gecmisSayfasi();
    }

    await bekle(Soru.dreamHeight);
    if (k.hayal case final v?) {
      await boyla(
        0,
        v,
        inc: k.inc,
        enAzCm: 140,
        enAzFt: 3,
        yeniyi: () => k.inc ? d.hayalBoyIncSec(v) : d.hayalSec(v),
      );
    }
    await devam();

    await bekle(Soru.goalDays);
    if (k.geriDon) {
      await geri();
      await bekle(Soru.dreamHeight);
      await geri();
      if (gecmisVar) {
        await bekle(Soru.pastHeights);
        await geri();
      }
      await bekle(Soru.footSize);
      await devam();
      if (gecmisVar) {
        await bekle(Soru.pastHeights);
        await gecmisSayfasi();
      }
      await bekle(Soru.dreamHeight);
      await devam();
      await bekle(Soru.goalDays);
    }
    await yazi(switch (k.hedef) {
      'open' => l.obGoalOpen,
      '365' => l.obGoalYear,
      _ => l.obGoalDaysN(int.parse(k.hedef)),
    });
    await devam();
    await bekle(Soru.blockers);
    for (final n in k.engeller) {
      await yazi(engelAdi(n));
    }
    await devam();
    await bekle(Soru.workout);
    await yazi(k.antrenman);
    await devam();

    await bekle(Soru.sleep);
    for (var i = 0; i < k.uykuAdim.abs(); i++) {
      final arti = k.uykuAdim > 0;
      await bas(
        yeni
            ? find
                  .byWidgetPredicate(
                    (w) =>
                        w is Simge &&
                        w.cizim == (arti ? Cizim.arti : Cizim.eksi),
                  )
                  .last
            : find.byIcon(arti ? Icons.add_rounded : Icons.remove_rounded),
      );
    }
    await devam();
    await bekle(Soru.bedtime);
    if (k.yatis case final s?) await saat(s, (v) => d.yatisSec(v));
    if (k.yatisYok) await yazi(l.obBedtimeUnknown);
    await devam();

    await bekle(Soru.dayPreview);
    await t.pump(const Duration(milliseconds: 1500));
    await devam();
    await bekle(Soru.rate);
    await t.pump(const Duration(milliseconds: 4300));
    await _dur();
    await kare?.call(Soru.rate, true);
    await yazi(k.puanVer ? l.obRateCta : l.obRateLater);
    if (k.puanVer) {
      await t.pump(const Duration(milliseconds: 1300));
      await _dur();
    }

    await bekle(Soru.workoutTime);
    if (k.spor case final s?) await saat(s, (v) => d.antrenmanSaatiSec(v));
    if (k.sporYok) await yazi(l.obWorkoutTimeUnknown);
    await devam();

    await bekle(Soru.meals);
    if (k.ogunYok) await yazi(l.obMealsUnknown);
    if (k.ogun case final n?) {
      yeni
          ? await bas(find.byKey(ValueKey('ogun-sayisi-$n')))
          : await yazi('$n');
    }
    if (k.ogunSaati case (final i, final s, final dk)) {
      if (yeni) {
        d.ogunSec(i, s * 60 + dk);
        await _dur();
      } else {
        await yazi(l.obMealLabel('${i + 1}'));
        await _dur();
        await cark(0, s);
        await yazi(l.save);
      }
    }
    await devam();

    await bekle(Soru.protein);
    if (k.protein case final v?) {
      await tarti(0, v, () => d.proteinSec(v), (v - 40) ~/ 5);
    }
    if (k.proteinYok) await yazi(l.obNotSure);
    await devam();
    await bekle(Soru.calories);
    if (k.kalori case final v?) {
      await tarti(0, v, () => d.kaloriSec(v), (v - 1200) ~/ 50);
    }
    if (k.kaloriYok) await yazi(l.obNotSure);
    await devam();

    await bekle(Soru.firstWhenTaller);
    await yazi(switch (k.ilkIs) {
      'wardrobe' => l.obFirstWardrobe,
      'muscle' => l.obFirstMuscle,
      'photos' => l.obFirstPhotos,
      'team' => l.obFirstTeam,
      _ => l.obFirstFeelGood,
    });
    await devam();
    await bekle(Soru.builtForYou);
    await t.pump(const Duration(milliseconds: 1600));
    await devam();
    await bekle(Soru.notifications);
    if (!yeni) {
      await yazi(k.izin ? l.obNotifAllow : l.obNotifNotNow);
    } else if (k.izin) {
      await kare?.call(soru, true);
      await bas(find.byKey(const ValueKey('bildirim-devam')));
    } else {
      d.bildirimiGec();
    }

    for (var i = 0; i < 24; i++) {
      await t.pump(const Duration(milliseconds: 400));
    }
    await c.bekle();
    await kare?.call(Soru.analyzing, true);
    // Sonuç ekranından uygulamaya.
    // Eski ekranda sayı Pro'ya kadar kilitli, yenisinde açık.
    await yazi(
      find.text(l.rsUnlock).evaluate().isEmpty ? l.journeyContinue : l.rsUnlock,
    );
    if (!k.pro) {
      await t.pump(const Duration(milliseconds: 3400));
      await c.bekle();
      await bas(
        find
            .byWidgetPredicate((w) => w is Simge && w.cizim == Cizim.kapat)
            .first,
      );
      await c.bekle(kez: 2);
      if (find.text(l.ftNotNow).evaluate().isNotEmpty) await yazi(l.ftNotNow);
    }
    await c.bekle(kez: 8);
    expect(find.byType(Kabuk), findsOneWidget);
  }
}
