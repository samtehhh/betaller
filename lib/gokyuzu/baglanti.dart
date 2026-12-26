import 'package:flutter/widgets.dart';

/// Eski ekranların (açılış, başlangıç soruları) yeni arayüze tek bağı.
/// Boşsa eski arayüz olduğu gibi çalışır.
class YeniArayuz {
  YeniArayuz._();
  static Widget Function()? kabuk;

  /// Başlangıç soruları; boşsa eski soru ekranı açılır.
  static Widget Function()? baslangic;
  static Future<bool?> Function(
    BuildContext context, {
    String? neden,
    Duration kapatGecikme,
    String kaynak,
  })?
  pro;
}
