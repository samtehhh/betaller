import 'package:intl/intl.dart';

/// Display numbers in the app's language: "2,3" in Turkish and German, where
/// the point already groups thousands ("1.300 mg"), and "2.3" in English.
/// MaterialApp's builder keeps [Intl.defaultLocale] on the app language.
///
/// For text the user reads only. Values parsed back with double.parse (text
/// field defaults, rounding helpers) keep [num.toStringAsFixed].
extension LocalFixed on num {
  String fixedL(int digits) {
    final f = NumberFormat.decimalPattern(Intl.defaultLocale ?? 'en')
      ..minimumFractionDigits = digits
      ..maximumFractionDigits = digits;
    return f.format(this);
  }
}

/// A whole percentage in the app's language: "62%" in English, "%62" in
/// Turkish, "62 %" in German and French. [this] is the percent value (62).
extension LocalPercent on num {
  String pctL() => NumberFormat.percentPattern(
    Intl.defaultLocale ?? 'en',
  ).format(this / 100);
}

/// A unit the way the app's language writes it: "г" in Russian, "กรัม" in Thai,
/// "IE" for vitamin D in German. Everything else keeps the symbol.
String birimL(String unit) =>
    _units[(Intl.defaultLocale ?? 'en').split('_').first]?[unit] ?? unit;

const _units = <String, Map<String, String>>{
  'ru': {
    'cm': 'см',
    'in': 'дюйм.',
    'kg': 'кг',
    'g': 'г',
    'mg': 'мг',
    'mcg': 'мкг',
    'L': 'л',
    'ml': 'мл',
    'kcal': 'ккал',
    'IU': 'МЕ',
  },
  'th': {'g': 'กรัม', 'in': 'นิ้ว'},
  'hi': {'in': 'इंच'},
  'vi': {'in': 'inch'},
  'de': {'in': 'Zoll', 'IU': 'IE'},
  'nl': {'in': 'inch', 'IU': 'IE'},
  'sv': {'in': 'tum', 'IU': 'IE'},
  'pl': {'IU': 'j.m.'},
  'fr': {'IU': 'UI'},
  'id': {'in': 'inci'},
  'es': {'IU': 'UI'},
  'it': {'IU': 'UI'},
  'pt': {'IU': 'UI'},
};
