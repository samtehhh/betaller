import '../../models/height_record.dart';
import '../../providers/app_provider.dart';
import '../../utils/daily_plan.dart';
import '../eylem.dart' show BugunAntrenman, gunAnahtari;

/// Haftanın bir günü. Henüz gelmemiş ya da uygulamadan önceki günde [oran]
/// null.
class GunVeri {
  final DateTime gun;
  final double? oran;
  final double su, uyku;
  final int hareket, planli;
  const GunVeri(
    this.gun, {
    required this.oran,
    required this.su,
    required this.uyku,
    required this.hareket,
    required this.planli,
  });
  bool get tam => (oran ?? 0) >= .999;
}

class Hafta {
  /// 0 bu hafta, 1 geçen hafta...
  final int geri;
  final List<GunVeri> gunler;
  final int bugun;

  /// Günlerin ortalaması. Bugün yarımken ortalamayı düşürmez.
  final double oran;
  final double? oncekiOran;
  final int tamGun, antrenman, olcum;
  final int? enIyi, enZayif;

  /// Haftanın son ölçümü ve önceki haftadan kalan boya farkı.
  final HeightRecord? boy;
  final double? boyFarki;

  /// O farkın kaç günde oluştuğu.
  final int farkGun;
  final bool ilkOlcum;

  const Hafta._({
    required this.geri,
    required this.gunler,
    required this.bugun,
    required this.oran,
    required this.oncekiOran,
    required this.tamGun,
    required this.antrenman,
    required this.olcum,
    required this.enIyi,
    required this.enZayif,
    required this.boy,
    required this.boyFarki,
    required this.farkGun,
    required this.ilkOlcum,
  });

  DateTime get bas => gunler.first.gun;
  DateTime get son => gunler.last.gun;
  bool get simdiki => geri == 0;

  static DateTime _bas(int geri) {
    final n = DateTime.now();
    return DateTime(n.year, n.month, n.day - (n.weekday - 1) - 7 * geri);
  }

  /// Kayıt bulunan en eski hafta kaç hafta geride.
  static int enGeri(AppProvider p) {
    final k = [
      ...p.routineHistory.keys,
      ...p.waterLog.keys,
      ...p.sleepLog.keys,
    ];
    if (k.isEmpty) return 0;
    k.sort();
    final ilk = DateTime.tryParse(k.first);
    if (ilk == null) return 0;
    var g = 0;
    while (g < 9 && _bas(g).isAfter(ilk)) {
      g++;
    }
    return g;
  }

  static double? _ortalama(List<GunVeri> g, int bugun) {
    final gecen = [
      for (final (i, x) in g.indexed)
        if (x.oran != null && i != bugun) x.oran!,
    ];
    final b = bugun < 0 ? null : g[bugun].oran;
    if (gecen.isEmpty) return b;
    double ort(List<double> l) => l.fold(0.0, (a, b) => a + b) / l.length;
    final o = ort(gecen);
    if (b == null) return o;
    final o2 = ort([...gecen, b]);
    return o2 > o ? o2 : o;
  }

  static List<GunVeri> _gunler(AppProvider p, int geri) {
    final n = DateTime.now();
    final bugun = DateTime(n.year, n.month, n.day);
    final bas = _bas(geri);
    final kur = p.profile?.createdAt;
    final kurGun = kur == null ? null : DateTime(kur.year, kur.month, kur.day);
    return [
      for (var i = 0; i < 7; i++)
        () {
          final d = DateTime(bas.year, bas.month, bas.day + i);
          final k = gunAnahtari(d);
          final yok =
              d.isAfter(bugun) || (kurGun != null && d.isBefore(kurGun));
          final Set<String> biten;
          final int planli;
          if (d == bugun) {
            biten = {
              for (final r in p.allRoutines)
                if (r.completed) r.id,
            };
            planli = BugunAntrenman.oku(p).kac;
          } else {
            biten = {...?p.routineHistory[k]};
            planli = dailyPlanIds(
              d,
              p.weeklyWorkout,
              p.trainPlace,
            ).where((x) => !kDailyCoreRoutineIds.contains(x)).length;
          }
          return GunVeri(
            d,
            oran: yok ? null : p.dayCompletionRatio(d),
            su: d == bugun ? p.todayWater : p.waterLog[k] ?? 0,
            uyku: d == bugun ? p.todaySleep : p.sleepLog[k] ?? 0,
            hareket: biten
                .where((x) => !kDailyCoreRoutineIds.contains(x))
                .length,
            planli: yok ? 0 : planli,
          );
        }(),
    ];
  }

  factory Hafta.oku(AppProvider p, int geri) {
    final g = _gunler(p, geri);
    final n = DateTime.now();
    final bugun = geri == 0 ? n.weekday - 1 : -1;
    int? iyi, zayif;
    for (final (i, x) in g.indexed) {
      final o = x.oran;
      if (o == null) continue;
      if (o > 0 && (iyi == null || o > g[iyi].oran!)) iyi = i;
      if (i != bugun && o < .999 && (zayif == null || o < g[zayif].oran!)) {
        zayif = i;
      }
    }

    final onceki = _gunler(p, geri + 1);
    final vardi = onceki.any(
      (x) => p.routineHistory.containsKey(gunAnahtari(x.gun)),
    );

    final kayit = [...p.heightRecords]
      ..sort((a, b) => a.date.compareTo(b.date));
    final a = gunAnahtari(g.first.gun), z = gunAnahtari(g.last.gun);
    final icinde = [
      for (final r in kayit)
        if (r.date.compareTo(a) >= 0 && r.date.compareTo(z) <= 0) r,
    ];
    final once = kayit.where((r) => r.date.compareTo(a) < 0).lastOrNull;
    double? fark;
    var farkGun = 0;
    if (icinde.isNotEmpty) {
      final t = once ?? (icinde.length > 1 ? icinde.first : null);
      if (t != null) {
        fark = icinde.last.height - t.height;
        final a = DateTime.tryParse(t.date);
        final z = DateTime.tryParse(icinde.last.date);
        if (a != null && z != null) {
          farkGun = (z.difference(a).inHours / 24).round();
        }
      }
    }

    final hk = weekKey(g.first.gun);
    return Hafta._(
      geri: geri,
      gunler: g,
      bugun: bugun,
      oran: _ortalama(g, bugun) ?? 0,
      oncekiOran: vardi ? _ortalama(onceki, -1) : null,
      tamGun: p.perfectDaysInWeek(hk),
      antrenman: p.workoutsInWeek(hk),
      olcum: p.measurementsInWeek(hk),
      enIyi: iyi,
      enZayif: zayif,
      boy: icinde.lastOrNull,
      boyFarki: fark,
      farkGun: farkGun,
      ilkOlcum: icinde.isNotEmpty && once == null && icinde.length == 1,
    );
  }

  bool get bos =>
      gunler.every((g) => (g.oran ?? 0) == 0 && g.su == 0 && g.uyku == 0);

  /// Kayıt girilen günlerin ortalaması; hiç yoksa null.
  static double? ort(Iterable<double> l) {
    final v = [
      for (final x in l)
        if (x > 0) x,
    ];
    return v.isEmpty ? null : v.reduce((a, b) => a + b) / v.length;
  }
}
