import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../../models/user_profile.dart';
import '../../providers/app_provider.dart';
import '../../utils/calculations.dart';
import '../../utils/height_reference.dart';
import '../../utils/num_format.dart';
import '../../utils/units.dart';
import '../depo.dart';
import '../gun.dart';
import '../tema.dart';

/// Boyum'un bütün sayıları tek yerde: veri katmanının verdikleri, grafiğin
/// ve cetvellerin okuyacağı biçimde. Burada yeni tahmin yapılmaz.
class BoyVeri {
  final AppProvider p;
  final UserProfile? profil;
  final DateTime simdi;

  /// Bugünkü kesin yaş, yıl.
  final double yas;

  /// (gün, cm), eskiden yeniye.
  final List<(DateTime, double)> kayit;

  /// (yaş, cm): ilk ölçümden önceki, sonradan girilmiş boylar.
  final List<(double, double)> gecmis;
  final double boy;
  final double pot;

  /// Tahmin yolu: (yaş, cm), bugünden 21 yaşa (yetişkinde üç aya).
  final List<(double, double)> egri;
  final double alt, ust;

  /// İlk ölçümle yapılan tahminin aralığı.
  final double ilkAlt, ilkUst, ilkPot;

  /// Yıllık hız; 25 haftaya kadar aralık olarak okunur.
  final GrowthSpeed? hizi;
  final double tipik;
  final int sira;

  const BoyVeri._({
    required this.p,
    required this.profil,
    required this.simdi,
    required this.yas,
    required this.kayit,
    required this.gecmis,
    required this.boy,
    required this.pot,
    required this.egri,
    required this.alt,
    required this.ust,
    required this.ilkAlt,
    required this.ilkUst,
    required this.ilkPot,
    required this.hizi,
    required this.tipik,
    required this.sira,
  });

  factory BoyVeri.oku(AppProvider p) {
    final n = DateTime.now();
    final pr = p.profile;
    final yas = (pr?.ageInMonths ?? 192) / 12;
    final kayit = <(DateTime, double)>[
      for (final r in p.heightRecords)
        if (DateTime.tryParse(r.date) case final t?) (t, r.height),
    ];
    double yasi(DateTime t) => yas - n.difference(t).inHours / 24 / 365.25;
    final ilkYas = kayit.isEmpty ? yas : yasi(kayit.first.$1);
    final gecmis = [
      for (final e in p.pastHeights.entries)
        if (e.key < ilkYas - .08) (e.key.toDouble(), e.value),
    ]..sort((a, b) => a.$1.compareTo(b.$1));
    final pot = p.potentialHeight, boy = p.latestHeight;
    final t = p.prediction;
    // Gösterilen tahmin yeni hesabın biraz üstünde kalabilir; aralık onunla
    // birlikte kayar.
    final kay = t == null ? 0.0 : pot - t.finalHeight;
    var ia = 0.0, iu = 0.0, ip = 0.0;
    if (pr != null && kayit.isNotEmpty) {
      final i = Calculations.predictFinalHeight(
        pr.copyWith(currentHeight: kayit.first.$2),
        [p.heightRecords.first],
      );
      ia = i.minHeight;
      iu = i.maxHeight;
      ip = i.finalHeight;
    }
    final hizi = Calculations.growthSpeed(p.heightRecords);
    return BoyVeri._(
      p: p,
      profil: pr,
      simdi: n,
      yas: yas,
      kayit: kayit,
      gecmis: gecmis,
      boy: boy,
      pot: pot,
      egri: [for (final e in p.potentialCurve) (yasi(e.key), e.value)],
      alt: math.max(boy, (t?.minHeight ?? boy) + kay),
      ust: math.max(boy, (t?.maxHeight ?? boy) + kay),
      ilkAlt: ia,
      ilkUst: iu,
      ilkPot: ip,
      hizi: hizi,
      // Yaşıtların hızı ölçümlerin yapıldığı yaşa göre: ergenlikte bir yıl
      // içinde yarıya iniyor.
      tipik: Calculations.expectedGrowthVelocity(
        pr?.age ?? 16,
        pr?.gender ?? 'male',
        ageMonths: hizi == null ? yas * 12 : yasi(hizi.middle) * 12,
      ),
      sira: p.peerPercentile,
    );
  }

  double? get hiz => hizi?.perYear;
  bool get erkek => profil?.gender != 'female';
  bool get yetiskin => (profil?.age ?? 16) >= 21;
  double get kalan => math.max(0, pot - boy);
  double yasta(DateTime t) => yas - simdi.difference(t).inHours / 24 / 365.25;

  /// Ölçülmüş bütün noktalar (yaş, cm).
  List<(double, double)> get noktalar => [
    ...gecmis,
    for (final (t, h) in kayit) (yasta(t), h),
  ];

  /// Aralık ilk ölçümden beri daraldı mı.
  bool get daraldi => kayit.length > 1 && (ilkUst - ilkAlt) - (ust - alt) >= .1;

  double ortalama() => HeightReference.getMean(
    profil?.age ?? 16,
    erkek,
    ageMonths: profil?.ageInMonths,
  );

  double sapma() => HeightReference.getSd(
    profil?.age ?? 16,
    erkek,
    ageMonths: profil?.ageInMonths,
  );

  /// [a] yaşındaki boy: ölçümler arasında düz, sonrasında tahmin yolu.
  double? boyda(double a) => aradaOku(a <= yas ? noktalar : egri, a);

  static double? aradaOku(List<(double, double)> l, double a) {
    if (l.isEmpty) return null;
    if (a <= l.first.$1) return l.first.$2;
    for (var i = 1; i < l.length; i++) {
      final (x1, y1) = l[i];
      if (a <= x1) {
        final (x0, y0) = l[i - 1];
        if (x1 - x0 < 1e-6) return y1;
        return y0 + (y1 - y0) * (a - x0) / (x1 - x0);
      }
    }
    return l.last.$2;
  }

  /// Tahmin yolunun [cm]'yi geçtiği yaş; geçmiyorsa null.
  double? varisYasi(double cm) {
    if (yetiskin || cm > pot - .05) return null;
    for (var i = 1; i < egri.length; i++) {
      final (x1, y1) = egri[i];
      if (y1 >= cm) {
        final (x0, y0) = egri[i - 1];
        return y1 - y0 < 1e-6 ? x1 : x0 + (x1 - x0) * (cm - y0) / (y1 - y0);
      }
    }
    return null;
  }
}

/// Ailedeki biri. [kim]: 0 anne, 1 baba, 2 kardeş, 3 sen.
class AileKisi {
  final String ad;
  final double boy;
  final int kim;
  final int? yas;
  const AileKisi(this.ad, this.boy, this.kim, [this.yas]);
}

List<AileKisi> aileOku(BuildContext context, BoyVeri v) {
  final pr = v.profil;
  final l = <AileKisi>[
    if (pr != null && !pr.motherHeightUnknown)
      AileKisi(context.m('Annen', 'Mom'), pr.motherHeight, 0),
    if (pr != null && !pr.fatherHeightUnknown)
      AileKisi(context.m('Baban', 'Dad'), pr.fatherHeight, 1),
    for (final k in Depo.i.kardesler)
      if (k['boy'] is num)
        AileKisi(
          ('${k['ad'] ?? ''}').trim().isEmpty
              ? context.m('Kardeşin', 'Sibling')
              : '${k['ad']}'.trim(),
          (k['boy'] as num).toDouble(),
          2,
          (k['yas'] as num?)?.toInt(),
        ),
    AileKisi(context.m('Sen', 'You'), v.boy, 3),
  ];
  l.sort((a, b) => a.boy.compareTo(b.boy));
  return l;
}

/// Kimi geçtin, sırada kim var: başlık ve altı.
(String, String?) aileCumlesi(BuildContext c, BoyVeri v, List<AileKisi> l) {
  final u = v.p.units;
  String cm(double x) => u.formatHeightAmount(x).replaceAll(' ', '\u00A0');
  final i = l.indexWhere((k) => k.kim == 3);
  final altta = i > 0 ? l[i - 1] : null;
  final ustte = i < l.length - 1 ? l[i + 1] : null;

  String? sonra, yol;
  if (ustte != null) {
    final f = ustte.boy - v.boy;
    final kime = _kime(c, ustte);
    final a = v.varisYasi(ustte.boy + .1);
    if (f < .05) {
      sonra = c.m('$kime yetiştin.', 'You caught up with {0}.', [kime]);
    } else if (a == null) {
      sonra = c.m('$kime ${cm(f)} var.', '{0} to {1}.', [cm(f), kime]);
    } else {
      final ay = ((a - v.yas) * 12).ceil();
      final t = DateTime(v.simdi.year, v.simdi.month + ay);
      final zaman = ay <= 11
          ? aydaYaz(c, t)
          : c.m('${a.floor()} yaşında', 'at {0}§age', [a.floor()]);
      final buyuyor = ustte.kim == 2 && (ustte.yas ?? 30) < 21;
      yol = buyuyor
          ? c.m(
              'Bu yolda bugünkü boyuna $zaman varırsın.',
              'You reach that height {0}.',
              [zaman],
            )
          : c.m('Bu yolda $zaman geçersin.', 'You pass them {0}.', [zaman]);
      sonra = buyuyor
          ? c.m(
              '$kime ${cm(f)} kaldı, bugünkü boyuna $zaman varırsın.',
              '{0} to {1}. You reach that height {2}.',
              [cm(f), kime, zaman],
            )
          : c.m(
              '$kime ${cm(f)} kaldı, $zaman geçersin.',
              '{0} to {1}. You pass them {2}.',
              [cm(f), kime, zaman],
            );
    }
  }
  if (altta != null) {
    final f = v.boy - altta.boy;
    if (f < .05) {
      return (
        c.m('${_kiminle(altta)} aynı boydasın', 'Same height as {0}', [
          _kime(c, altta),
        ]),
        sonra,
      );
    }
    return (
      c.m('${_kimi(altta)} ${cm(f)} geçtin', 'You passed {0} by {1}', [
        _kime(c, altta),
        cm(f),
      ]),
      sonra ?? c.m('Evin en uzunu sensin.', 'You are the tallest at home.'),
    );
  }
  if (ustte == null) return (c.m('Ailenin boyu', 'Your family'), null);
  final f = ustte.boy - v.boy;
  return (
    c.m('${_kime(c, ustte)} ${cm(f)} kaldı', '{0} to {1}', [
      cm(f),
      _kime(c, ustte),
    ]),
    yol,
  );
}

// Türkçe ekler: Emre'ye, Elif'i, Can'la.
const _unlu = 'aeıioöuüAEIİOÖUÜâî';
String _sonUnlu(String s) {
  for (final h in s.split('').reversed) {
    if (_unlu.contains(h)) return h.toLowerCase();
  }
  return 'e';
}

bool _unluyleBiter(String s) => s.isNotEmpty && _unlu.contains(s[s.length - 1]);

String _kime(BuildContext c, AileKisi k) {
  if (!c.turkce) {
    return k.kim == 0
        ? c.m('annen', 'your mom')
        : k.kim == 1
        ? c.m('baban', 'your dad')
        : k.ad == c.m('Kardeşin', 'Sibling')
        ? c.m('kardeşin', 'your sibling')
        : k.ad;
  }
  if (k.kim == 0) return 'Annene';
  if (k.kim == 1) return 'Babana';
  if (k.ad == 'Kardeşin') return 'Kardeşine';
  final kalin = 'aıouâ'.contains(_sonUnlu(k.ad));
  return "${k.ad}'${_unluyleBiter(k.ad) ? 'y' : ''}${kalin ? 'a' : 'e'}";
}

String _kimi(AileKisi k) {
  if (k.kim == 0) return 'Anneni';
  if (k.kim == 1) return 'Babanı';
  if (k.ad == 'Kardeşin') return 'Kardeşini';
  final e = switch (_sonUnlu(k.ad)) {
    'a' || 'ı' || 'â' => 'ı',
    'o' || 'u' => 'u',
    'ö' || 'ü' => 'ü',
    _ => 'i',
  };
  return "${k.ad}'${_unluyleBiter(k.ad) ? 'y' : ''}$e";
}

String _kiminle(AileKisi k) {
  if (k.kim == 0) return 'Annenle';
  if (k.kim == 1) return 'Babanla';
  if (k.ad == 'Kardeşin') return 'Kardeşinle';
  final kalin = 'aıouâ'.contains(_sonUnlu(k.ad));
  return "${k.ad}'${_unluyleBiter(k.ad) ? 'y' : ''}l${kalin ? 'a' : 'e'}";
}

/// "15 yaş 4 ay"
String yasYaz(BuildContext c, double yas) {
  var ay = (yas * 12).round();
  final y = ay ~/ 12;
  ay %= 12;
  if (ay == 0) return c.m('$y yaş', '{0} years', [y]);
  return c.m('$y yaş $ay ay', '{0} y {1} mo', [y, ay]);
}

/// "Yaşıtın erkekler" / "boys your age"
String yasitlar(BuildContext c, BoyVeri v, {bool bas = true}) {
  final s = v.yetiskin
      ? c.m(
          v.erkek ? 'Yetişkin erkekler' : 'Yetişkin kadınlar',
          v.erkek ? 'Adult men' : 'Adult women',
        )
      : c.m(
          v.erkek ? 'Yaşıtın erkekler' : 'Yaşıtın kızlar',
          v.erkek ? 'Boys your age' : 'Girls your age',
        );
  return bas ? s : kucukBas(s);
}

/// Büyüme hızının yazılışı. İlk 12 haftada hız yok, 25 haftaya kadar aralık,
/// sonra tek sayı.
extension HizYaz on GrowthSpeed {
  String yaz(UnitPrefs u) {
    if (!isBand) return u.formatHeightAmount(perYear).replaceAll(' ', '\u00A0');
    final a = u.heightNumber(low), b = u.heightNumber(high);
    final s = u.imperialHeight
        ? '${a.fixedL(1)}-${b.fixedL(1)}'
        : '${a.floor()}-${b.ceil()}';
    return '$s\u00A0${u.heightLabel}';
  }
}

/// Hızın çıkacağı gün; gün geçtiyse null (bir ölçüm yeter).
DateTime? hizGunu(DateTime ilk, {bool sayi = false}) {
  final t = ilk.add(
    Duration(
      days: sayi ? Calculations.speedNumberDays : Calculations.speedBandDays,
    ),
  );
  return t.isAfter(DateTime.now()) ? t : null;
}
