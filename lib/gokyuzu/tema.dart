import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import 'dil/ceviri.dart';

/// GÖKYÜZÜ tasarımının renkleri, yazısı, ölçüleri ve hareketi.
///
/// 1. Işık hep sağ üstten gelir (fotoğraftaki güneş orada): kartın sağ üst
///    kenarı ince ışık alır, gölge sola aşağı düşer.
/// 2. İki malzeme var: mürekkep zemin/yüzey ve direğin boyalı çeliği (kemik,
///    mavi). Kiremit ve ten rengi yalnız fotoğraftan gelir.
/// 3. Mor yalnız eylemde ve "bugün/sen" işaretinde.
/// 4. Tek yazı ailesi: Archivo. Rakam ve başlık dar ve ağır, metin olağan.
/// 5. Kenar 20, kart içi 18, kart arası 12. Köşe: kart 22, düğme 14/12.
/// 6. Cetvel dili: çentik aralığı gerçek ölçekten çıkar, süs çentik yok.
/// 7. Hareket ağır: gecikmeli takip, eylemsizlik; yaylanma ve zıplama yok.
class Renk {
  Renk._();
  static const zemin = Color(0xFF0F131A);
  static const yuz = Color(0xFF1B212B);
  static const yuz2 = Color(0xFF242B37);

  /// İkinci düğmenin, basılmamış seçeneğin yüzü.
  static const tus = Color(0xFF2C3440);
  static const kemik = Color(0xFFF1EADD);

  /// Kemik yüzeyin üstündeki yazı.
  static const murekkep = Color(0xFF1A212C);
  static const ikinci = Color(0xFFB4B3B0);
  static const sonuk = Color(0xFF8D9198);
  static const mor = Color(0xFF6D28D9);
  static const mor2 = Color(0xFF7C3AED);
  static const lila = Color(0xFFBBA2F5);
  static const toprak = Color(0xFFD9A06C);
  static const mavi = Color(0xFF5FA6E6);

  /// Yalnız silme ve hata için.
  static const kizil = Color(0xFFE0806F);

  /// Kart kenarına vuran sıcak ışık.
  static const isik = Color(0xFFFFE8CC);
}

class Olcu {
  Olcu._();
  static const kenar = 20.0;
  static const kartIci = 18.0;
  static const kartArasi = 12.0;
  static const kartKose = 22.0;
  static const dugmeKose = 14.0;
  static const kucukKose = 12.0;

  /// Sekme çubuğunun kapladığı yer (alt güvenli alan hariç).
  static const sekme = 66.0;

  /// Tablette içerik bundan geniş olmaz.
  static const enGenis = 560.0;
}

class Hareket {
  Hareket._();

  /// Ağır iniş: hızlı başlar, uzun yavaşlar, hedefi geçmez.
  static const agir = Cubic(.22, .8, .24, 1);
  static const dokun = Duration(milliseconds: 90);
  static const kisa = Duration(milliseconds: 220);
  static const orta = Duration(milliseconds: 420);
  static const uzun = Duration(milliseconds: 620);
}

/// Archivo'nun olmayan harfleri (Kiril, Yunan) için uygulamanın eski ailesi;
/// ötekiler telefonun kendi yazısına düşer. Testler kendi dosyalarını ekler.
List<String> yaziYedek = const ['Inter'];

/// Olağan genişlikte metin. [k] ağırlık (100-900), [g] genişlik (62-125).
TextStyle yazi(
  double boy, {
  double k = 400,
  double g = 100,
  Color renk = Renk.kemik,
  double? sat,
  double ara = 0,
  TextDecoration? cizgi,
}) => TextStyle(
  fontFamily: 'Archivo',
  fontFamilyFallback: yaziYedek,
  fontSize: boy,
  height: sat,
  letterSpacing: ara,
  color: renk,
  fontWeight: FontWeight.values[(k / 100).round().clamp(1, 9) - 1],
  fontVariations: [FontVariation('wght', k), FontVariation('wdth', g)],
  fontFeatures: const [FontFeature.tabularFigures()],
  decoration: cizgi,
);

/// Dar ve ağır: sayılar ve büyük başlıklar.
TextStyle dar(
  double boy, {
  double k = 800,
  double g = 68,
  Color renk = Renk.kemik,
  double? sat = 1,
}) => yazi(boy, k: k, g: g, renk: renk, sat: sat);

/// Kart başlığı.
TextStyle baslik(double boy, {Color renk = Renk.kemik}) =>
    yazi(boy, k: 800, g: 75, renk: renk, sat: 1.1);

/// Kartın altındaki açıklama.
TextStyle ince([double boy = 15, Color renk = Renk.ikinci]) =>
    yazi(boy, renk: renk, sat: 1.35);

/// Yeni arayüzün metinleri: Türkçesi ve İngilizcesi kodda yan yana durur,
/// öteki 19 dil İngilizcesiyle aranır (dil/ceviri.dart).
extension Metin on BuildContext {
  bool get turkce => Localizations.localeOf(this).languageCode == 'tr';

  /// Makale, tarif ve besin verisinin dil adı ("de", "zh_Hant").
  String get dilKodu {
    final l = Localizations.localeOf(this);
    return l.scriptCode == 'Hant' ? 'zh_Hant' : l.languageCode;
  }

  /// [en] içindeki {0}, {1} yerine [d]nin değerleri girer; Türkçesi değerleri
  /// kendi içinde taşır. Çevirisi olmayan metin İngilizce görünür ve sağdan
  /// sola dilde yalıtılır (LRI, PDI): yoksa nokta başa, sayı ters yana geçer.
  String m(String tr, String en, [List<Object?> d = const []]) {
    if (turkce) return tr;
    final s = ceviriBul(Localizations.localeOf(this).toString(), en);
    if (s == null) return sayi(doldur('en', en, d));
    final k = Localizations.localeOf(this).languageCode;
    final dolu = doldur(k, s, d, yalitli: sagdan);
    return k == 'ko' || k == 'ja' ? kelimeTut(dolu) : dolu;
  }

  /// Dil sağdan sola mı. [Directionality] soldan sağa çizilen sahnelerde de
  /// ters döndüğü için dilin kendisine bakılır.
  bool get sagdan => Localizations.localeOf(this).languageCode == 'ar';

  /// Soldan sağa sahnenin içindeki cümle için dilin kendi yönü.
  TextDirection get yon => sagdan ? TextDirection.rtl : TextDirection.ltr;

  /// Sayı ve birimi ("+200 ml") sağdan sola dilde de soldan sağa durur.
  /// Korece ve Japoncada kelime satır sonunda ortasından bölünmez.
  String sayi(String s) => switch (Localizations.localeOf(this).languageCode) {
    'ar' => yalit(s),
    'ko' || 'ja' => kelimeTut(s),
    _ => s,
  };
}

final _hece = RegExp(r'([\uAC00-\uD7A3\d])(?=[\uAC00-\uD7A3.,!?%])');
final _kata = RegExp(
  r'([\u30A1-\u30FA\u30FC])(?=[\u30A1-\u30FA\u30FC])|(\S)(?=[。、！？])',
);

/// Hecelerin (Korece) ve katakananın arasına görünmez "bölme" imi koyar;
/// satır yalnız boşlukta ya da iki kelime arasında kırılır.
String kelimeTut(String s) => s
    .replaceAllMapped(_hece, (m) => '${m[1]}\u2060')
    .replaceAllMapped(_kata, (m) => '${m[0]}\u2060');

/// Tuvale çizilen yazının yönü: Arapça harf varsa sağdan sola.
TextDirection yaziYonu(String s) =>
    sagdanSola(s) ? TextDirection.rtl : TextDirection.ltr;

/// Bağlamı olmayan yerler (bildirimler) için aynı iş.
String metinDil(
  String dil,
  String tr,
  String en, [
  List<Object?> d = const [],
]) {
  final k = dil.split(RegExp('[_-]')).first;
  if (k == 'tr') return tr;
  final s = ceviriBul(dil, en);
  return s == null ? doldur('en', en, d) : doldur(k, s, d, yalitli: k == 'ar');
}

/// Cümle içinde: yalnız ilk harf küçülür ("since June").
String kucukBas(String s, [BuildContext? c]) {
  if (s.isEmpty) return s;
  final b = s[0] == 'İ'
      ? 'i'
      : s[0] == 'I' && (c?.turkce ?? false)
      ? 'ı'
      : s[0].toLowerCase();
  return b + s.substring(1);
}

/// Cümle içinde geçen ad. Almancada ad büyük harfle başlar, gün adları
/// İngilizcede de öyle durur.
String adKucuk(BuildContext c, String s) {
  final dil = Localizations.localeOf(c).languageCode;
  if (dil == 'de') return s;
  if (dil == 'tr') {
    return s.replaceAll('İ', 'i').replaceAll('I', 'ı').toLowerCase();
  }
  return s.toLowerCase();
}

/// 0..1 arasına kırpılmış yumuşak geçiş.
double yumusak(double x, double a, double b) {
  final t = ((x - a) / (b - a)).clamp(0.0, 1.0);
  return t * t * (3 - 2 * t);
}

/// Kare hızından bağımsız gecikmeli takip katsayısı.
/// [hiz]: 60 karede kare başına yaklaşma oranı (0.17 gibi).
double takip(double hiz, double sn) =>
    (1 - math.pow(1 - hiz, sn * 60)).toDouble();
