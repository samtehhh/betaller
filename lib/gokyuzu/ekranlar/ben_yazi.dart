import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';

import '../../utils/date_locale.dart';
import '../../utils/num_format.dart';
import '../../utils/units.dart';
import '../../widgets/measure_fields.dart';
import '../tema.dart';

extension BirimKisa on UnitPrefs {
  /// "kg", "lb", "st"
  String get weightLabelKisa => switch (weight) {
    WeightUnit.kg => birimL('kg'),
    WeightUnit.lb => 'lb',
    WeightUnit.stLb => 'st',
  };
}

extension IlkHarf on String {
  /// Cümle başı; Türkçede i -> İ.
  String ilkBuyuk(BuildContext c) {
    if (isEmpty) return this;
    final i = this[0];
    return (c.turkce && i == 'i' ? 'İ' : i.toUpperCase()) + substring(1);
  }
}

/// "12 Ağustos 2011", "August 12, 2011"
String tamTarih(BuildContext c, DateTime t) =>
    DateFormat.yMMMMd(dateLocaleOf(c)).format(t);

/// Ölçü alanı kullanıcının ondalık işaretiyle açılsın (167,4).
void yerelOndalik(MeasureFields a) {
  final v = NumberFormat.decimalPattern(
    Intl.defaultLocale ?? 'en',
  ).symbols.DECIMAL_SEP;
  if (v != ',') return;
  for (final c in a.controllers) {
    if (c.text.contains('.')) c.text = c.text.replaceAll('.', ',');
  }
}
