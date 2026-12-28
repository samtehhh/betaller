import 'dart:math' as math;

import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';

import '../../l10n/app_localizations.dart';
import '../../providers/app_provider.dart';
import '../../utils/betaller_score.dart';
import '../../utils/num_format.dart';
import '../eylem.dart';
import '../kilit.dart';
import '../tema.dart';
import '../yollar.dart';
import 'yapraklar.dart';

// Puanın dokuz sinyali: adı, nedeni, yükselten iş ve o işin kendisi.

String seviyeAdi(AppLocalizations l, ScoreTier t) => switch (t) {
  ScoreTier.starting => l.anTierStarting,
  ScoreTier.building => l.anTierBuilding,
  ScoreTier.rising => l.anTierRising,
  ScoreTier.strong => l.anTierStrong,
  ScoreTier.peak => l.anTierPeak,
};

String sinyalAdi(AppLocalizations l, ScoreFactor f) => switch (f) {
  ScoreFactor.training => l.anFTraining,
  ScoreFactor.consistency => l.anFConsistency,
  ScoreFactor.sleep => l.anFSleep,
  ScoreFactor.hydration => l.anFHydration,
  ScoreFactor.nutrition => l.anFNutrition,
  ScoreFactor.posture => l.anFPosture,
  ScoreFactor.measuring => l.anFMeasuring,
  ScoreFactor.growth => l.anFGrowth,
  ScoreFactor.headroom => l.anFHeadroom,
};

String _sayi(num v) {
  final s = v.toStringAsFixed(1);
  return s.endsWith('.0') ? v.fixedL(0) : v.fixedL(1);
}

String _su(AppProvider p, num litre, {bool hedef = false}) {
  final u = p.units;
  if (!u.flOz) return '${_sayi(litre)}\u00A0${birimL('L')}';
  return hedef
      ? u.formatWaterTarget(litre.toDouble())
      : u.formatWater(litre.toDouble());
}

/// Puanın neye dayandığı, tek cümle.
String sinyalNeden(
  BuildContext context,
  AppLocalizations l,
  FactorResult r,
  AppProvider p,
) {
  final f = r.facts;
  int i(String k) => (f[k] ?? 0).toInt();
  if (!r.counted) {
    return r.factor == ScoreFactor.training
        ? kilitNedeni(context, Ozellik.antrenman)
        : l.anBGrowthAdult;
  }
  final var_ = r.hasData;
  return switch (r.factor) {
    ScoreFactor.training =>
      var_ ? l.anBTraining(i('done'), i('planned')) : l.anBTrainingNone,
    ScoreFactor.consistency =>
      var_
          ? l.anBConsistency(i('streak'), i('active'), i('days'))
          : l.anBConsistencyNone,
    ScoreFactor.sleep =>
      var_
          ? l.anBSleep(_sayi(f['avg']!), _sayi(f['target']!), i('days'))
          : l.anBSleepNone,
    ScoreFactor.hydration =>
      var_
          ? l.anBHydration(
              _su(p, f['avg']!),
              _su(p, f['target']!, hedef: true),
              i('days'),
            )
          : l.anBHydrationNone,
    ScoreFactor.nutrition =>
      var_ ? l.anBNutrition(i('done'), i('planned')) : l.anBNutritionNone,
    ScoreFactor.posture =>
      !var_
          ? l.anBPostureNone
          : i('daysAgo') == 0
          ? l.anBPostureToday(i('raw'))
          : l.anBPosture(i('raw'), i('daysAgo')),
    ScoreFactor.measuring =>
      !var_
          ? l.anBMeasuringNone
          : i('daysAgo') == 0
          ? l.anBMeasuringToday
          : l.anBMeasuring(i('daysAgo')),
    ScoreFactor.growth =>
      var_
          ? l.anBGrowth(
              p.formatHeightAmount(f['velocity']!.toDouble()),
              p.formatHeightAmount(f['expected']!.toDouble()),
            )
          : l.anBGrowthNone,
    ScoreFactor.headroom => l.anBHeadroom(
      p.formatHeightAmount(f['cm']!.toDouble()),
    ),
  };
}

bool _durusIyi(FactorResult r) =>
    (r.score ?? 0) >= 80 && (r.facts['daysAgo'] ?? 99) < 30;

/// Sinyali yükselten iş; yapılacak bir şey yoksa null.
String? sinyalIs(AppLocalizations l, FactorResult r, AppProvider p) {
  final f = r.facts;
  if (!r.counted) return null;
  switch (r.factor) {
    case ScoreFactor.training:
      return l.anATraining;
    case ScoreFactor.consistency:
      return l.anAConsistency;
    case ScoreFactor.sleep:
      return p.todaySleep > 0
          ? l.anASleep(_sayi(p.dailyTargets?.sleepH ?? 8))
          : l.anASleepLog;
    case ScoreFactor.hydration:
      if (!r.hasData) return l.anAHydrationLog;
      final kalan = (f['target']! - (f['today'] ?? 0)).toDouble();
      return kalan <= .05 ? null : l.anAHydration(_su(p, kalan));
    case ScoreFactor.nutrition:
      return l.anANutrition;
    case ScoreFactor.posture:
      if (!r.hasData) return l.anAPostureFirst;
      return _durusIyi(r) ? l.anAPostureKeep : l.anAPostureRedo;
    case ScoreFactor.measuring:
      return (f['daysAgo'] ?? 99) <= 7 ? null : l.anAMeasure;
    case ScoreFactor.growth:
      if (r.hasData) return l.anAGrowth;
      final bekle = (f['wait'] ?? 0).toInt();
      return bekle > 0 ? null : l.anAMeasure;
    case ScoreFactor.headroom:
      return l.anAHeadroom;
  }
}

/// İşi açar.
void sinyalYap(BuildContext context, FactorResult r) {
  switch (r.factor) {
    case ScoreFactor.training:
      final a = BugunAntrenman.oku(context.read<AppProvider>());
      a.bitti || a.hareketler.isEmpty
          ? sekmeyeGit(context, 2, plan: 0)
          : antrenmanBaslat(context);
    case ScoreFactor.consistency:
      sekmeyeGit(context, 2, plan: 0);
    case ScoreFactor.nutrition:
      ogunYapragi(context);
    case ScoreFactor.sleep:
      context.read<AppProvider>().todaySleep > 0
          ? yatisYapragi(context)
          : uykuYapragi(context);
    case ScoreFactor.hydration:
      suYapragi(context);
    case ScoreFactor.posture:
      _durusIyi(r) ? sekmeyeGit(context, 2, plan: 0) : durusAc(context);
    case ScoreFactor.measuring:
    case ScoreFactor.growth:
      olcAc(context);
    case ScoreFactor.headroom:
      sekmeyeGit(context, 1);
  }
}

/// Sinyal 100 olsa toplamın en çok kaç puan artacağı.
int sinyalKazanci(BetallerScore s, FactorResult r) {
  final veri = s.factors
      .where((f) => f.counted && f.hasData)
      .fold(0, (t, f) => t + f.weight);
  if (veri == 0 || r.score == null) return 0;
  return math.max(1, ((100 - r.score!) * r.weight / veri).round());
}

/// Puanın çıkması için bugün girilebilecek en az sayıda sinyal.
List<ScoreFactor> puanIcinGereken(BetallerScore s) {
  final sayilan = s.factors
      .where((f) => f.counted)
      .fold(0, (t, f) => t + f.weight);
  var veri = s.factors
      .where((f) => f.counted && f.hasData)
      .fold(0, (t, f) => t + f.weight);
  final o = <ScoreFactor>[];
  for (final f in const [
    ScoreFactor.sleep,
    ScoreFactor.training,
    ScoreFactor.hydration,
    ScoreFactor.posture,
  ]) {
    if (veri >= sayilan * kMinScoreCoverage) break;
    if (!s.factor(f).counted || s.factor(f).hasData) continue;
    o.add(f);
    veri += s.factor(f).weight;
  }
  return o;
}

/// "Geçen haftadan 3 puan fazla"; ilk haftada null.
String? haftaFarki(BuildContext context, int? gecen, int simdi) {
  if (gecen == null) return null;
  final l = AppLocalizations.of(context)!;
  final d = simdi - gecen;
  return d == 0
      ? l.anTrendFlat
      : d > 0
      ? context.sayi(l.anTrendUp(d))
      : context.sayi(l.anTrendDown(-d));
}

/// Puan gösteren ekran haftanın kaydını tutar; kıyas yalnız bundan beslenir.
void puaniKaydet(AppProvider p, int? toplam) {
  if (toplam == null) return;
  WidgetsBinding.instance.addPostFrameCallback(
    (_) => p.recordScoreSnapshot(toplam),
  );
}
