import 'package:flutter/foundation.dart';

import '../utils/num_format.dart';
import '../utils/units.dart';

// İlk günün deneyi: omurga gün boyu sıkışır, uykuda açılır. Yatmadan ve
// kalkınca ölçen kişi gece gelen boyu kendi sayısıyla görür. Burada yalnız
// saat ve sayı hesabı durur; hangi adımda olduğumuz kayıttan ve saatten
// çıkar, ayrıca saklanmaz. Uygulama aradan sonra kaldığı yerden sürer.

/// Deneyin ölçüm adımı.
enum DeneyAdimi { aksam, sabah }

/// Kaçırılan son ölçüm.
enum DeneyKacan { aksam, sabah }

/// Akşam ölçümü yatıştan bu kadar önce açılır; boyun çoğu o saate inmiştir.
const _aksamAcilis = 180;

/// Bildirim ve duraktaki saat: yatıştan yarım saat önce.
const _aksamHaber = 30;

/// Gece, kalkıştan bu kadar önce kapanır: sonrası sabaha sayılır.
const _geceKapanis = 180;

/// Kalkıştan bu kadar sonra gece gelen boyun çoğu yine inmiştir.
const _sabahKapanis = 300;

/// Deney bu kadar gece bekler, sonra sessizce biter.
const _geceSayisi = 3;

DateTime _saat(DateTime gun, int dk) =>
    DateTime(gun.year, gun.month, gun.day, 0, dk);

int _gunNo(DateTime t) =>
    DateTime.utc(t.year, t.month, t.day).millisecondsSinceEpoch ~/ 86400000;

/// [t] anında önümüzdeki gecenin yatış ve kalkış saatleri. Kapanışı geçen
/// gece bitmiş sayılır. Saatler duvar saatidir: yaz saati ve saat dilimi
/// değişse de kişinin yatağa girdiği saatle uyuşur.
(DateTime, DateTime) deneyGecesi(DateTime t, int yatis, int kalkis) {
  var kalk = _saat(t, kalkis);
  for (var g = 0; g < 3; g++) {
    kalk = DateTime(t.year, t.month, t.day + g, 0, kalkis);
    if (t.isBefore(_saat(kalk, kalkis - _geceKapanis))) break;
  }
  // Yatış saati kalkıştan küçükse gece yarısı geçmiş demektir: aynı gün.
  final yat = DateTime(
    kalk.year,
    kalk.month,
    kalk.day - (yatis < kalkis ? 0 : 1),
    0,
    yatis,
  );
  return (yat, kalk);
}

/// Deneyin o anki hâli. Süren bir deney yoksa [oku] null döner.
@immutable
class IlkGun {
  /// Sıradaki ölçüm; sonuç çıktıysa null.
  final DeneyAdimi? adim;

  /// O ölçüm şimdi yapılabilir mi.
  final bool simdi;

  /// "Boyunu ölç" durağının saati ve ertesi kalkış.
  final DateTime aksamAn;
  final DateTime sabahAn;

  /// Bu gecenin ölçümleri, cm.
  final double? aksam;
  final double? sabah;
  final DeneyKacan? kacan;

  const IlkGun._({
    required this.adim,
    required this.simdi,
    required this.aksamAn,
    required this.sabahAn,
    this.aksam,
    this.sabah,
    this.kacan,
  });

  bool get sonuc => sabah != null;

  /// Yeni deneyin kaydı.
  static Map<String, dynamic> basla(DateTime t) => {'gun': t.toIso8601String()};

  /// Akşam ölçümü; önceki geceden kalan sayının üstüne yazar.
  static Map<String, dynamic> aksamYaz(
    Map<String, dynamic> kayit,
    double cm,
    DateTime t,
  ) => {
    ...kayit,
    'aksam': double.parse(cm.toStringAsFixed(1)),
    'aksamAn': t.toIso8601String(),
  };

  static Map<String, dynamic> sabahYaz(
    Map<String, dynamic> kayit,
    double cm,
    DateTime t,
  ) => {
    ...kayit,
    'sabah': double.parse(cm.toStringAsFixed(1)),
    'sabahAn': t.toIso8601String(),
    'bitti': true,
  };

  static IlkGun? oku(
    Map<String, dynamic> kayit, {
    required DateTime simdi,
    required int yatis,
    required int kalkis,
  }) {
    DateTime? an(String k) => DateTime.tryParse(kayit[k] as String? ?? '');
    double? cm(String k) => (kayit[k] as num?)?.toDouble();
    final bas = an('gun');
    if (bas == null) return null;
    final aksam = cm('aksam'), aksamAn = an('aksamAn');
    final sabah = cm('sabah'), sabahAn = an('sabahAn');

    DateTime haber(DateTime yat) =>
        _saat(yat, yat.hour * 60 + yat.minute - _aksamHaber);

    if (aksam != null && aksamAn != null) {
      final (yat, kalk) = deneyGecesi(aksamAn, yatis, kalkis);
      if (sabah != null && sabahAn != null) {
        // Sonuç o gün durur, ertesi gün kart kalkar.
        if (_gunNo(simdi) > _gunNo(sabahAn)) return null;
        return IlkGun._(
          adim: null,
          simdi: false,
          aksamAn: haber(yat),
          sabahAn: kalk,
          aksam: aksam,
          sabah: sabah,
        );
      }
      if (simdi.isBefore(_saat(kalk, kalkis + _sabahKapanis))) {
        final acilis = _saat(kalk, kalkis - _geceKapanis);
        final uyudu = aksamAn.add(const Duration(hours: 3));
        return IlkGun._(
          adim: DeneyAdimi.sabah,
          simdi: !simdi.isBefore(acilis) && !simdi.isBefore(uyudu),
          aksamAn: haber(yat),
          sabahAn: kalk,
          aksam: aksam,
        );
      }
    } else if (sabah != null || sabahAn != null) {
      return null;
    }

    final (_, ilkKalk) = deneyGecesi(bas, yatis, kalkis);
    final (yat, kalk) = deneyGecesi(simdi, yatis, kalkis);
    final kacinci = _gunNo(kalk) - _gunNo(ilkKalk);
    if (kacinci >= _geceSayisi) return null;
    return IlkGun._(
      adim: DeneyAdimi.aksam,
      simdi: !simdi.isBefore(
        _saat(yat, yat.hour * 60 + yat.minute - _aksamAcilis),
      ),
      aksamAn: haber(yat),
      sabahAn: kalk,
      kacan:
          aksamAn != null &&
              _gunNo(kalk) - _gunNo(deneyGecesi(aksamAn, yatis, kalkis).$2) == 1
          ? DeneyKacan.sabah
          : kacinci > 0
          ? DeneyKacan.aksam
          : null,
    );
  }

  /// Kurulacak iki bildirimin saati; zamanı geçen ya da gerekmeyen null.
  /// Akşam ölçülmediyse sabahın haberi yoktur.
  (DateTime?, DateTime?) bildirimler(DateTime t) => (
    adim == DeneyAdimi.aksam && aksamAn.isAfter(t) ? aksamAn : null,
    adim == DeneyAdimi.sabah && sabahAn.isAfter(t) ? sabahAn : null,
  );
}

/// Boyun kişinin biriminde onda bir adımı. Gece farkı bu adımlardan çıkar ki
/// ekrandaki üç sayı birbirini tutsun.
int boyOnda(UnitPrefs u, double cm) => (u.heightNumber(cm) * 10).round();

/// Gecede gelen boy, kişinin biriminde onda bir adım.
int geceOnda(UnitPrefs u, double aksam, double sabah) =>
    boyOnda(u, sabah) - boyOnda(u, aksam);

/// "169,2" ya da 5'6.6": gece farkı yarım inçten küçük kalabildiği için
/// inç onda bire kadar yazılır.
String boyInce(UnitPrefs u, double cm) {
  final o = boyOnda(u, cm);
  if (!u.imperialHeight) return (o / 10).fixedL(1);
  return "${o ~/ 120}'${(o % 120 / 10).fixedL(1)}\"";
}

/// [boyInce], birimiyle: "169,2 cm".
String boyInceBirim(UnitPrefs u, double cm) =>
    u.imperialHeight ? boyInce(u, cm) : '${boyInce(u, cm)} ${birimL('cm')}';

/// "+0,9 cm" / "+0.4 in"
String ondaYaz(UnitPrefs u, int onda) =>
    '${onda > 0
        ? '+'
        : onda < 0
        ? '−'
        : ''}${(onda.abs() / 10).fixedL(1)} ${u.heightLabel}';
