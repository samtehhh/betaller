import 'dart:async' show unawaited;

import 'package:flutter/services.dart';

/// Antrenman sürerken telefonun ekranı kararmasın: karardığında sayaç durur.
class Uyanik {
  static const _kanal = MethodChannel('betaller/uyanik');
  static bool _acik = false;

  static void tut(bool v) {
    if (v == _acik) return;
    _acik = v;
    unawaited(_kanal.invokeMethod<void>('tut', v).catchError((Object _) {}));
  }
}
