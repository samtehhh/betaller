import 'dart:async' show unawaited;

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'gokyuzu/deneme.dart';
import 'gokyuzu/eylem.dart';
import 'gokyuzu/uygulama.dart';
import 'l10n/app_localizations.dart';
import 'providers/app_provider.dart';
import 'services/notification_service.dart';
import 'utils/dev_tools.dart';

export 'gokyuzu/uygulama.dart' show GokyuzuApp, yeniArayuzuBagla;

/// GÖKYÜZÜ deneme girişi. Veri katmanı ve başlangıç soruları gerçek
/// uygulamanın aynısı; ölçümleme, itme bildirimi ve satın alma bağlanmaz.
Future<void> main() async {
  final p = await hazirla(ornek: kDevTools ? _ilkKurulumdaOrnek : null);
  runApp(ChangeNotifierProvider.value(value: p, child: const GokyuzuApp()));
  unawaited(_hizmetler(p));
}

/// Örnek hesap yalnız ilk açılışta yüklenir: soruların ortasında kapanan
/// uygulama örnek hesaba dönmez, baştan sorar.
Future<void> _ilkKurulumdaOrnek(AppProvider p) async {
  const anahtar = 'deneme_ornek_yuklendi';
  final d = await SharedPreferences.getInstance();
  if (d.getBool(anahtar) ?? false) return;
  if (p.profile == null) await denemeVerisiKur(p);
  await d.setBool(anahtar, true);
}

Future<void> _hizmetler(AppProvider p) async {
  try {
    final n = NotificationService();
    await n.init();
    await bildirimDurumuOku();
    if (await n.isEnabled()) {
      await n.scheduleReminders(
        p.reminders,
        lookupAppLocalizations(p.effectiveLocale),
        context: p.reminderContext,
      );
    }
  } catch (e) {
    debugPrint('Bildirim hazırlığı olmadı: $e');
  }
}
