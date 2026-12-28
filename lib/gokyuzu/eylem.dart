import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';
import '../models/height_record.dart';
import '../models/reminder.dart';
import '../models/routine.dart';
import '../models/user_profile.dart';
import '../providers/app_provider.dart';
import '../services/notification_service.dart';
import '../utils/daily_targets.dart';
import '../utils/haptics.dart';
import '../utils/meal_plan.dart';
import '../utils/move_catalog.dart';
import 'depo.dart';
import 'ekranlar/bildirim.dart' show bildirimIzniVarMi;
import 'kilit.dart';
import 'parcalar.dart';
import 'tema.dart';
import 'yollar.dart';

// Ekranların ortak eylemleri. Kapıyı, veri çağrılarının sırasını ve bağlı
// alışkanlığın tikini tek yerde tutar; ekran yalnız bunları çağırır.

String gunAnahtari(DateTime t) =>
    '${t.year}-${t.month.toString().padLeft(2, '0')}-${t.day.toString().padLeft(2, '0')}';

// ── Ölçüm ──────────────────────────────────────────────────────────────

/// Ölçümü yazar. [gun] geçmişse güncel boy değişmez; [dakika] ölçüm saati.
void olcumKaydet(
  BuildContext context,
  double cm, {
  DateTime? gun,
  int? dakika,
}) {
  final p = context.read<AppProvider>();
  final t = gun ?? DateTime.now();
  final k = gunAnahtari(t);
  Depo.i.olcumSaatiYaz(k, dakika);
  p.addHeightRecord(
    HeightRecord(
      date: k,
      height: double.parse(cm.toStringAsFixed(1)),
      time: dakika == null ? null : _saat(dakika),
    ),
  );
  final pr = p.profile;
  if (pr != null) p.updateProfile(pr.copyWith(currentHeight: p.latestHeight));
}

String _saat(int dk) =>
    '${(dk ~/ 60).toString().padLeft(2, '0')}:'
    '${(dk % 60).toString().padLeft(2, '0')}';

/// Günün ölçümünü siler. Aynı gün birden çok ölçüm varsa [dakika]
/// verileni gider, gün kalanlarla durur.
void olcumSil(BuildContext context, String gun, {int? dakika}) {
  final p = context.read<AppProvider>();
  p.deleteHeightRecord(gun, time: dakika == null ? null : _saat(dakika));
  final kalan = p.heightRecords.where((r) => r.date == gun).firstOrNull;
  Depo.i.olcumSaatiYaz(gun, kalan?.readings.last.minute);
}

// ── Günlük kayıtlar ────────────────────────────────────────────────────

/// Bugünün listesinde [id] varsa ve bitmemişse tikler.
void bagliTik(AppProvider p, String id) {
  final r = p.todayPlanRoutines.where((x) => x.id == id).firstOrNull;
  if (r != null && !r.completed) p.toggleRoutine(id);
}

/// [litre] eksi olabilir (geri al). Hedef dolunca su alışkanlığı tiklenir.
bool suEkle(BuildContext context, double litre) {
  if (litre > 0 && !kapidanGec(context, Ozellik.su)) return false;
  final p = context.read<AppProvider>();
  final once = p.todayWater;
  p.addWater(litre);
  if (once < p.waterGoal - .003 && p.todayWater >= p.waterGoal - .003) {
    bagliTik(p, 'water');
  } else if (litre < 0 && p.todayWater < p.waterGoal - .003) {
    // Geri alınca hedefin altına inildiyse tik de geri gelir.
    final r = p.todayRoutines.where((x) => x.id == 'water').firstOrNull;
    if (r != null && r.completed) p.toggleRoutine('water');
  }
  return true;
}

/// Dün gecenin uykusu, saat. Hedefe varınca uyku alışkanlığı tiklenir.
bool uykuYaz(BuildContext context, double saat) {
  if (!kapidanGec(context, Ozellik.uyku)) return false;
  final p = context.read<AppProvider>();
  p.updateSleep(saat);
  if (saat >= (p.dailyTargets?.sleepH ?? 8) - .25) {
    bagliTik(p, 'quality_sleep');
  }
  return true;
}

/// Hareket ya da alışkanlık tiki. Hareketinki antrenmanla aynı kapıdan geçer;
/// kaldırmak her zaman serbest.
/// (Titreşimi veri katmanı verir.)
bool isaretle(BuildContext context, String id) {
  final p = context.read<AppProvider>();
  final r = p.allRoutines.where((x) => x.id == id).firstOrNull;
  if (r == null) return false;
  final kapi = moveGroupOf(id) == null
      ? Ozellik.aliskanlikIsareti
      : Ozellik.antrenman;
  if (!r.completed && !kapidanGec(context, kapi)) return false;
  p.toggleRoutine(id);
  return true;
}

// ── Antrenman ──────────────────────────────────────────────────────────

/// Bugünün antrenmanı: hareketler, dozlar, kaçı bitti.
class BugunAntrenman {
  final PlanDay gun;
  final List<MoveDose> hareketler;
  final Set<String> biten;
  const BugunAntrenman(this.gun, this.hareketler, this.biten);

  factory BugunAntrenman.oku(AppProvider p) {
    final doz = {for (final m in p.todayMoves) m.routineId: m};
    final l = p.todayPlanRoutines.where((r) => doz.containsKey(r.id)).toList();
    return BugunAntrenman(
      p.todayPlanDay,
      [for (final r in l) doz[r.id]!],
      {
        for (final r in l)
          if (r.completed) r.id,
      },
    );
  }

  /// Pro alınınca açılacak antrenman. Ücretsiz Bugün haftalık takvimi izler,
  /// Pro programın gününü açar; satın alma sayfası açılacak olanı gösterir.
  factory BugunAntrenman.proda(AppProvider p) {
    if (p.isPremium) return BugunAntrenman.oku(p);
    final t = p.proToday;
    return BugunAntrenman(t.day, [
      for (final m in t.moves)
        if (!p.hiddenRoutineIds.contains(m.routineId)) m,
    ], const {});
  }

  int get dakika => hareketler.fold(0, (t, m) => t + m.minutes);
  int get kac => hareketler.length;
  bool get dinlenme => gun.kind == PlanDayKind.rest;
  bool get bitti => hareketler.isNotEmpty && biten.length >= kac;
  bool get basladi => biten.isNotEmpty && !bitti;
}

/// Bugünün alışkanlıkları: antrenman hareketi olmayan tikler.
List<Routine> bugunAliskanliklar(AppProvider p) {
  final doz = {for (final m in p.todayMoves) m.routineId};
  return p.todayRoutines.where((r) => !doz.contains(r.id)).toList();
}

/// Bugünün antrenmanını oynatıcıda açar.
void antrenmanBaslat(BuildContext context) {
  if (!kapidanGec(context, Ozellik.antrenman)) return;
  final p = context.read<AppProvider>();
  final a = BugunAntrenman.oku(p);
  if (a.hareketler.isEmpty) return;
  antrenmanAc(
    context,
    hareketler: a.hareketler,
    baslik: planKindLabel(AppLocalizations.of(context)!, a.gun.kind),
    // Bitmiş antrenman "tekrar yap" ile baştan oynar.
    biten: a.bitti ? const {} : a.biten,
    kapili: true,
    bitince: (id) => bagliTik(p, id),
  );
}

/// Programdaki [gun] gününü oynatıcıda açar; eş tikler Bugün'e de yazılır.
void programGunuBaslat(BuildContext context, ProgramDay gun) {
  if (!kapidanGec(context, Ozellik.program)) return;
  final p = context.read<AppProvider>();
  antrenmanAc(
    context,
    hareketler: gun.moves,
    baslik: planKindLabel(AppLocalizations.of(context)!, gun.kind),
    biten: p.programChecksFor(gun.index),
    bitince: (id) {
      p.checkProgramMove(gun.index, id);
      bagliTik(p, id);
    },
  );
}

/// Program gününü kapatır. Bütün hareketler tikli değilse false.
bool gunuTamamla(BuildContext context) {
  if (!kapidanGec(context, Ozellik.program)) return false;
  final p = context.read<AppProvider>();
  final gun = p.currentProgramDay;
  if (!p.markProgramDayComplete(gun)) return false;
  Haptics.celebrate();
  haberVer(
    context,
    context.m('${gun + 1}. gün bitti', 'Day {0} complete', [gun + 1]),
  );
  return true;
}

// ── Beslenme ───────────────────────────────────────────────────────────

UserProfile profilOku(AppProvider p) =>
    p.profile ??
    UserProfile(
      name: '',
      gender: 'male',
      birthDate: '2009-01-01',
      currentHeight: 165,
      weight: 55,
      fatherHeight: 175,
      motherHeight: 162,
    );

DailyTargets hedefOku(AppProvider p) {
  final pr = profilOku(p);
  return p.dailyTargets ??
      DailyTargets.forProfile(
        pr,
        weeklyWorkout: p.weeklyWorkout,
        meals: pr.mealTimes.length,
      );
}

/// Bugünün öğünleri; işaretleri 'meal0', 'meal1'... anahtarında.
DayMenu bugunMenu(BuildContext context, AppProvider p) {
  final n = DateTime.now();
  return buildDayMenu(
    hedefOku(p),
    profilOku(p).mealTimes,
    variant: n.weekday - 1 + (WeeklyPlan.isWeekB(n) ? 7 : 0),
    turkish: Localizations.localeOf(context).languageCode == 'tr',
  );
}

bool ogunYendi(AppProvider p, int i) =>
    p.todayNutritionChecks.contains('meal$i');

/// Yenen öğünlerin toplam proteini, g.
double yenenProtein(AppProvider p, DayMenu m) {
  var t = 0.0;
  for (var i = 0; i < m.meals.length; i++) {
    if (ogunYendi(p, i)) t += m.meals[i].protein;
  }
  return t;
}

/// Öğünü yendi/yenmedi yapar; bütün öğünler bitince protein tiklenir.
bool ogunIsaretle(BuildContext context, int i) {
  final p = context.read<AppProvider>();
  final vardi = ogunYendi(p, i);
  if (!vardi && !kapidanGec(context, Ozellik.bugunOgun)) return false;
  vardi ? Haptics.select() : Haptics.success();
  final m = bugunMenu(context, p);
  p.toggleNutritionCheck('meal$i');
  if (!vardi && yenenProtein(p, m) >= hedefOku(p).proteinG * .95) {
    bagliTik(p, 'protein');
  }
  return true;
}

// ── Hatırlatıcı ────────────────────────────────────────────────────────

/// Bildirimler sistemde açık mı; ekranlar bunu dinler.
final bildirimAcik = ValueNotifier<bool>(false);

/// Telefon bildirime izin vermedi; verilmeyecek haberin sözü verilmez.
final bildirimRed = ValueNotifier<bool>(false);

Future<void> bildirimDurumuOku() async {
  try {
    final n = NotificationService();
    bildirimAcik.value = await n.isEnabled();
    bildirimRed.value =
        await n.wasDenied() && await bildirimIzniVarMi() != true;
  } catch (_) {}
}

Reminder? hatirlatici(AppProvider p, String kategori) =>
    p.reminders.where((r) => r.category == kategori).firstOrNull;

/// Her hatırlatıcı, dil ya da profil değişikliğinden sonra çağrılır.
Future<void> hatirlaticilariKur(BuildContext context) async {
  final p = context.read<AppProvider>();
  final l = AppLocalizations.of(context)!;
  try {
    await NotificationService().scheduleReminders(
      p.reminders,
      l,
      context: p.reminderContext,
    );
  } catch (e) {
    debugPrint('Hatırlatıcı kurulamadı: $e');
  }
}

/// Bildirimleri açar/kapatır; açarken izin ister. Son hâli döner.
Future<bool> bildirimleriAc(BuildContext context, bool ac) async {
  final p = context.read<AppProvider>();
  final l = AppLocalizations.of(context)!;
  final n = NotificationService();
  try {
    if (ac) {
      final izin = await n.requestPermission();
      bildirimRed.value = !izin;
      if (!izin) {
        bildirimAcik.value = false;
        return false;
      }
    }
    await n.setEnabled(ac, l, askPermission: false);
    if (ac) {
      await n.scheduleReminders(p.reminders, l, context: p.reminderContext);
      // Kapatmak deneme haberini de silmişti.
      await denemeHaberiKur(l);
    }
    bildirimAcik.value = ac;
    return ac;
  } catch (e) {
    debugPrint('Bildirim ayarı değişmedi: $e');
    return bildirimAcik.value;
  }
}

// ── Deneme haberi ──────────────────────────────────────────────────────

/// Denemenin iptal edileceği yer. BeTaller yalnız App Store'da: Android'deki
/// deneme sürümü de kullanıcının göreceği yazıyı gösterir.
const magazaAdi = 'App Store';

/// Haber ilk ödemeden kaç gün önce gelir. App Store iptali son 24 saate
/// girmeden ister, bu yüzden üç günlük denemede de iki gün önce.
int denemeHaberOnce(int deneme) => deneme >= 3 ? 2 : 1;

/// [deneme] günlük bedava sürenin haberi, akşam altıda. Araya gün
/// girmiyorsa null.
DateTime? denemeHaberGunu(DateTime son, int deneme) => deneme < 2
    ? null
    : DateTime(son.year, son.month, son.day - denemeHaberOnce(deneme), 18);

/// "31 Aralık'ta" / "December 31"
String gundeYaz(AppLocalizations l, DateTime t) {
  if (l.localeName != 'tr') return DateFormat.MMMMd(l.localeName).format(t);
  const ek = [
    'ta', 'ta', 'ta', 'da', 'ta', 'da', //
    'da', 'ta', 'de', 'de', 'da', 'ta',
  ];
  return "${DateFormat('d MMMM', 'tr').format(t)}'${ek[t.month - 1]}";
}

/// Pro sayfasındaki anahtarın hâli: istendi ve telefon engellemiyor.
bool get denemeHaberiAcik => Depo.i.denemeHaberi && !bildirimRed.value;

/// Deneme haberi için izin. Bildirimleri uygulamadan kendisi kapatan kişide
/// yalnız bu haberin yolu açılır, öteki hatırlatmalar kapalı kalır.
Future<bool> denemeHaberiIzni(AppProvider p, AppLocalizations l) async {
  final n = NotificationService();
  try {
    final kapatti = await n.switchedOff();
    final izin = await n.requestPermission();
    bildirimRed.value = !izin;
    if (!izin || kapatti) return izin;
    if (!await n.isEnabled()) {
      await n.setEnabled(true, l, askPermission: false);
      await n.scheduleReminders(p.reminders, l, context: p.reminderContext);
    }
    bildirimAcik.value = true;
    return true;
  } catch (e) {
    debugPrint('Bildirim izni alınamadı: $e');
    return false;
  }
}

/// Denemesini mağazadan iptal edenin haberi silinir ve yeniden kurulmaz;
/// yenilemeyi geri açarsa haber de geri gelir. [yenilenir] bilinmiyorsa null.
Future<void> denemeYenilemeIsle(bool? yenilenir, AppLocalizations l) async {
  final d = Depo.i.deneme;
  if (yenilenir == null || d.isEmpty) return;
  if ((d['iptal'] == true) == !yenilenir) return;
  Depo.i.denemeYaz({...d, 'iptal': !yenilenir});
  if (yenilenir) {
    await denemeHaberiKur(l);
    return;
  }
  try {
    await NotificationService().cancelTrialEnd();
  } catch (e) {
    debugPrint('Deneme haberi silinemedi: $e');
  }
}

/// Süren denemenin haberini kayıttan kurar. Gerçekten kurulduysa günü döner;
/// istenmediyse, deneme iptal edildiyse, izin yoksa ya da günü geçtiyse null.
/// [izinli]: izin bu haber için az önce alındı, öteki bildirimler kapalı
/// olsa da kurulur.
Future<DateTime?> denemeHaberiKur(
  AppLocalizations l, {
  bool izinli = false,
}) async {
  final d = Depo.i.deneme;
  if (d['iptal'] == true) return null;
  final son = DateTime.tryParse('${d['son']}');
  final gun = DateTime.tryParse('${d['haber']}');
  final fiyat = d['fiyat'];
  if (!Depo.i.denemeHaberi || son == null || gun == null || fiyat == null) {
    return null;
  }
  final hafta = d['paket'] == 'weekly';
  try {
    final oldu = await NotificationService().scheduleTrialEnd(
      at: gun,
      evenWhenOff: izinli,
      title: metinDil(
        l.localeName,
        'Denemen ${gundeYaz(l, son)} bitiyor',
        'Your trial ends on {0}',
        [gundeYaz(l, son)],
      ),
      body: hafta
          ? metinDil(
              l.localeName,
              'Devam edersen haftada $fiyat. İstemezsen App Store\'dan bir dakikada iptal edersin.',
              'If you stay, it is {0} a week. If not, you can cancel in the App Store in a minute.',
              [fiyat],
            )
          : metinDil(
              l.localeName,
              'Devam edersen ayda $fiyat. İstemezsen App Store\'dan bir dakikada iptal edersin.',
              'If you stay, it is {0} a month. If not, you can cancel in the App Store in a minute.',
              [fiyat],
            ),
    );
    return oldu ? gun : null;
  } catch (e) {
    debugPrint('Deneme haberi kurulamadı: $e');
    return null;
  }
}

/// Tek kategoriyi açar/kapatır ("Hatırlat" düğmesi). Son hâli döner.
Future<bool> hatirlaticiDegistir(
  BuildContext context,
  String kategori, {
  required bool ac,
  int? saat,
  int? dakika,
}) async {
  final p = context.read<AppProvider>();
  final r = hatirlatici(p, kategori);
  if (r == null) return false;
  // Günlük hatırlatmalar kişisel gelir ve yalnız Pro'ya gönderilir.
  if (ac &&
      NotificationService.kEverydayCategories.contains(kategori) &&
      !kapidanGec(context, Ozellik.hatirlatma)) {
    return false;
  }
  p.updateReminder(r.copyWith(enabled: ac, hour: saat, minute: dakika));
  if (ac && !bildirimAcik.value) {
    final oldu = await bildirimleriAc(context, true);
    if (!oldu && context.mounted) {
      haberVer(
        context,
        context.m(
          'Telefon ayarlarından bildirim izni ver',
          'Allow notifications in your phone settings',
        ),
      );
    }
    return oldu;
  }
  await hatirlaticilariKur(context);
  return ac;
}

bool hatirlaticiKurulu(AppProvider p, String kategori) =>
    bildirimAcik.value && (hatirlatici(p, kategori)?.enabled ?? false);
