import 'package:flutter/widgets.dart';

import '../parcalar.dart';
import 'yapraklar_ogun.dart';
import 'yapraklar_su.dart';
import 'yapraklar_uyku.dart';
import 'yapraklar_yatis.dart';

/// Su kaydı: hızlı miktarlar, geri al, son 7 gün.
Future<void> suYapragi(BuildContext context) =>
    yaprakAc(context, yap: (_) => const SuYapragi());

/// Dün gecenin uykusu.
Future<void> uykuYapragi(BuildContext context) =>
    yaprakAc(context, yap: (_) => const UykuYapragi());

/// Yatış saati ve hatırlatması.
Future<void> yatisYapragi(BuildContext context) =>
    yaprakAc(context, yap: (_) => const YatisYapragi());

/// Bugünün öğünleri: yendi işaretleri ve protein toplamı.
Future<void> ogunYapragi(BuildContext context) =>
    yaprakAc(context, yap: (_) => const OgunYapragi());
