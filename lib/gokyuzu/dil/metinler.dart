import 'ar.dart';
import 'de.dart';
import 'es.dart';
import 'fr.dart';
import 'hi.dart';
import 'id.dart';
import 'it.dart';
import 'ja.dart';
import 'ko.dart';
import 'ms.dart';
import 'nl.dart';
import 'pl.dart';
import 'pt.dart';
import 'ru.dart';
import 'sv.dart';
import 'th.dart';
import 'vi.dart';
import 'zh.dart';
import 'zh_hant.dart';

// tool/gokyuzu_dil/uret.py yazar, elle değiştirme.
const Map<String, Map<String, String>> metinler = {
  'de': deMetin,
  'fr': frMetin,
  'es': esMetin,
  'it': itMetin,
  'pt': ptMetin,
  'nl': nlMetin,
  'pl': plMetin,
  'sv': svMetin,
  'ru': ruMetin,
  'ar': arMetin,
  'hi': hiMetin,
  'id': idMetin,
  'ms': msMetin,
  'vi': viMetin,
  'th': thMetin,
  'ja': jaMetin,
  'ko': koMetin,
  'zh': zhMetin,
  'zh_Hant': zhhantMetin,
};
