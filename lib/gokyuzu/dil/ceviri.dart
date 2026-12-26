import 'package:intl/intl.dart';

import 'metinler.dart';

/// Yeni arayüzün çevirileri: anahtar, kodda yazan İngilizce metindir.
///
/// Diller `tool/gokyuzu_dil/<dil>.json` dosyalarından üretilir
/// (`py -3 tool/gokyuzu_dil/uret.py`). Değerler {0}, {1} yerine girer.
/// Sayıya göre değişen dilde `{0|one=день|few=дня|many=дней|other=дня}`
/// yazılır; seçilen parçanın içinde # sayının kendisidir.

/// Testte açılır: çevirisi bulunamayan metinler burada birikir.
Set<String>? eksikMetinler;

String? ceviriBul(String dil, String en) {
  final p = dil.split(RegExp('[_-]'));
  if (p.first == 'en') return null;
  final ad = p.first == 'zh' && p.contains('Hant') ? 'zh_Hant' : p.first;
  final s = metinler[ad]?[en];
  if (s == null) eksikMetinler?.add(en);
  return s;
}

/// Tarif, makale ve besin verisi: çevirisi yoksa İngilizcesi kalır.
String veriCevir(String dil, String en) => ceviriBul(dil, en) ?? en;

final _yer = RegExp(r'\{(\d)(?:\|([^{}]*))?\}');

const _ac = '\u2066', _kapa = '\u2069';
final _sagdan = RegExp('[\u0590-\u08FF\uFB1D-\uFEFC]');
final _soldan = RegExp('[0-9A-Za-z]');

/// Metin sağdan sola mı yazılıyor: içinde Arapça harf var mı.
bool sagdanSola(String s) => _sagdan.hasMatch(s);

const _para = r'US|CA|AED|SAR|QAR|KWD|BHD|OMR|JOD|EGP|MAD|USD|EUR|GBP|TRY';
const _olcu =
    r'(?:cm|mm|km|kg|mg|g|h|ml|L|IU|kcal|XP|lbs?|st|fl\u00A0oz|fl oz|oz|in|ft)\b';
const _n = r'\d+(?:[.,:]\d+)*%?';

/// Soldan sağa okunan parça: işareti, birimi ve para birimiyle sayı
/// ("+1.9 cm", "3×25", "8-10", "73/100", "US$4.99").
final _sayili = RegExp(
  '$_ac[^$_ac$_kapa]*$_kapa'
  r'|(?<![A-Za-z0-9.,])'
  '(?:(?:(?:$_para)\\\$?|[\$€£¥₺])[ \u00A0]?|(?<![^\\s(«])[+\\-−±]\u00A0?)?'
  "$_n(?:(?:[-–]| ?[×x/] ?)$_n|'\\d+\"?)*"
  '(?: [-–] $_n(?=[ \u00A0]?$_olcu))?'
  '(?:[ \u00A0]?(?:$_olcu|°[CF]?|(?:$_para)\\b|[€£¥₺]))?',
);

final _aralik = RegExp(r'^\d+(?:[-/.,:]\d+)*$');
final _yalin = RegExp(r'^\d+(?:[.,:]\d+)*$');

/// Sağdan sola satırda Latin harfli parçalar kendi içinde soldan sağa durur
/// (LRI, PDI). Yoksa "+1.9 cm" ekranda "cm 1.9+", "3×25" de "25×3" olur.
/// Arapça harfi olmayan satır bütünüyle yalıtılır. İki kez uygulanabilir.
String yalit(String s) {
  if (!_soldan.hasMatch(s)) return s;
  return s.split('\n').map(_yalitSatir).join('\n');
}

String _yalitSatir(String s) {
  if (!_soldan.hasMatch(s)) return s;
  if (!_sagdan.hasMatch(s)) {
    // Tek başına "3-5", "73/100", "22:30" zaten soldan sağa dizilir.
    if (_aralik.hasMatch(s)) return s;
    return '$_ac${s.replaceAll(_ac, '').replaceAll(_kapa, '')}$_kapa';
  }
  // Virgül de Arapça: "التغذية، 1 د".
  s = s.replaceAll(', ', '، ');
  // Ayrı yalıtılmış sayı, yanındaki işaret ve birimle tek parça olur.
  s = s
      .replaceAllMapped(
        RegExp('(\\d%?)$_kapa([-–]| ?[×x/] ?)$_ac(?=\\d)'),
        (e) => '${e[1]}${e[2]}',
      )
      .replaceAllMapped(
        RegExp('(\\d)$_kapa(%?(?:[ \u00A0]?$_olcu)?)'),
        (e) => '${e[1]}${e[2]}$_kapa',
      )
      .replaceAllMapped(
        RegExp('(?<![^\\s(«])([+\\-−±])$_ac(?=\\d)'),
        (e) => '$_ac${e[1]}',
      );
  return s.replaceAllMapped(_sayili, (e) {
    final p = e[0]!;
    // Yalın sayı yalıtılmadan da doğru okunur.
    return p.startsWith(_ac) || _yalin.hasMatch(p) ? p : '$_ac$p$_kapa';
  });
}

final _cogul = RegExp(
  r'\{(\d)\}([ \u00A0])(day|habit|height|hour|line|meal|month|move|part|photo|'
  r'point|reading|recipe|set|time|week|workout|year)s\b',
);

/// İngilizce anahtar çoğul yazılır; sayı 1 ise ad tekil okunur
/// ("1 reading so far").
String _tekil(String kalip, List<Object?> d) => kalip.replaceAllMapped(_cogul, (
  e,
) {
  final i = int.parse(e[1]!);
  return i < d.length && '${d[i]}' == '1' ? '{${e[1]}}${e[2]}${e[3]}' : e[0]!;
});

/// [yalitli]: sağdan sola dilde değerler ve sayılar [yalit] ile dizilir.
String doldur(
  String dil,
  String kalip,
  List<Object?> d, {
  bool yalitli = false,
}) {
  // "Back§body part": işaretten sonrası çevirmene nottur, görünmez.
  final not = kalip.indexOf('§');
  if (not >= 0) kalip = kalip.substring(0, not);
  if (d.isEmpty || !kalip.contains('{')) return yalitli ? yalit(kalip) : kalip;
  if (dil == 'en') kalip = _tekil(kalip, d);
  final dolu = kalip.replaceAllMapped(_yer, (e) {
    final i = int.parse(e[1]!);
    if (i >= d.length) return e[0]!;
    final v = '${d[i]}';
    final deger = yalitli && !_sagdan.hasMatch(v) ? yalit(v) : v;
    if (e[2] == null) return deger;
    final secenek = <String, String>{};
    for (final p in e[2]!.split('|')) {
      final k = p.indexOf('=');
      if (k > 0) secenek[p.substring(0, k)] = p.substring(k + 1);
    }
    final n = num.tryParse(v.replaceAll(RegExp('[^0-9.]'), '')) ?? 0;
    final son = secenek['other'] ?? '';
    return Intl.pluralLogic<String>(
      n,
      locale: dil,
      one: secenek['one'] ?? son,
      two: secenek['two'],
      few: secenek['few'],
      many: secenek['many'],
      other: son,
    ).replaceAll('#', deger);
  });
  return yalitli ? yalit(dolu) : dolu;
}
