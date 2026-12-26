import 'dart:math' as math;

import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';

import '../models/user_profile.dart';
import '../utils/calculations.dart';
import '../utils/date_locale.dart';
import '../utils/saat.dart';
import 'tema.dart';

/// Bir günün modeli: kalkıştan ertesi kalkışa kadar 1440 dakika.
///
/// Omurga gün boyu sıkışır, uykuda açılır: sabahki boy akşama kadar yaklaşık
/// yüzde 0,8 iner, gece geri gelir. Gök da gerçek gün doğumu ve batımını izler.
class Gun {
  /// Sabah boyu, cm.
  final double sabah;

  /// Gece yarısından dakika.
  final int kalkis;
  final int yatis;
  final double dogus;
  final double batis;

  const Gun({
    required this.sabah,
    required this.kalkis,
    required this.yatis,
    required this.dogus,
    required this.batis,
  });

  factory Gun.icin(UserProfile? p, double sabah, DateTime tarih) {
    final y = UserProfile.parseTime(p?.bedtime ?? '23:00') ?? (23, 0);
    final yatis = y.$1 * 60 + y.$2;
    final uyku = (Calculations.dailySleepNeed(p?.age ?? 16) * 60).round();
    final (dogus, batis) = gunIsigi(tarih);
    return Gun(
      sabah: sabah,
      kalkis: (yatis + uyku) % 1440,
      yatis: yatis,
      dogus: dogus,
      batis: batis,
    );
  }

  /// 40. enlemde gün doğumu ve batımı, yerel saatle dakika.
  static (double, double) gunIsigi(DateTime t) {
    final n = t.difference(DateTime(t.year)).inDays + 1;
    final egim =
        -23.44 * math.cos(2 * math.pi * (n + 10) / 365) * math.pi / 180;
    const enlem = 40 * math.pi / 180;
    final h =
        math.acos((-math.tan(enlem) * math.tan(egim)).clamp(-1.0, 1.0)) *
        180 /
        math.pi /
        15;
    const ogle = 12.9;
    return ((ogle - h) * 60, (ogle + h) * 60);
  }

  double get kayip => sabah * .0078;

  /// Uyanık geçen dakika.
  double get _uyanik => ((yatis - kalkis) % 1440).toDouble();

  /// Kalkıştan [d] dakika sonraki boy.
  double boy(double d) {
    final a = sabah - kayip;
    if (d <= 0) return sabah;
    final u = _uyanik;
    if (d <= u) {
      double e(double t) => math.exp(-t / 250);
      return a + kayip * (e(d) - e(u)) / (1 - e(u));
    }
    if (d <= u + 50) return a;
    return a + kayip * yumusak(d, u + 50, 1435);
  }

  /// Saatin [t] kalkışa göre dakikası, 0..1440.
  double dakika(DateTime t) =>
      ((t.hour * 60 + t.minute - kalkis) % 1440).toDouble();

  /// Kalkıştan [d] sonraki saat, gece yarısından dakika.
  int saat(double d, {int yuvarla = 5}) =>
      (((d / yuvarla).round() * yuvarla + kalkis) % 1440 + 1440) % 1440;

  /// Göğün o anki iki katmanı: alttaki, üstteki ve üsttekinin görünürlüğü.
  /// 0 sabah, 1 öğle, 2 ikindi, 3 gece.
  (int, int, double) gok(double d) {
    final t = (d + kalkis) % 1440;
    final duraklar = <(double, int)>[
      (dogus - 75, 3),
      (dogus - 5, 0),
      (dogus + 55, 0),
      (dogus + 175, 1),
      (batis - 190, 1),
      (batis - 75, 2),
      (batis - 20, 2),
      (batis + 60, 3),
    ];
    if (t <= duraklar.first.$1 || t >= duraklar.last.$1) return (3, 3, 0);
    for (var i = 0; i < duraklar.length - 1; i++) {
      final (a, x) = duraklar[i];
      final (b, y) = duraklar[i + 1];
      if (t <= b) return (x, y, x == y ? 0 : yumusak(t, a, b));
    }
    return (3, 3, 0);
  }

  @override
  bool operator ==(Object other) =>
      other is Gun &&
      other.sabah == sabah &&
      other.kalkis == kalkis &&
      other.yatis == yatis &&
      (other.dogus - dogus).abs() < 2;

  @override
  int get hashCode => Object.hash(sabah, kalkis, yatis);
}

/// "07:05"
String saatYaz(int dk) =>
    '${(dk ~/ 60 % 24).toString().padLeft(2, '0')}:${(dk % 60).toString().padLeft(2, '0')}';

/// Türkçe bulunma eki: 16:40'ta, 07:20'de.
String saatteYaz(BuildContext context, int dk) {
  final s = saatGoster(dk);
  return context.m(
    "$s'${sayiEki(dk % 60 == 0 ? dk ~/ 60 % 24 : dk % 60)}",
    'at {0}',
    [s],
  );
}

/// Sayının okunuşuna göre -de/-da/-te/-ta.
String sayiEki(int n) {
  if (n == 0) return 'da';
  final b = n % 10;
  if (b != 0) {
    return const {
      1: 'de', 2: 'de', 3: 'te', 4: 'te', 5: 'te', //
      6: 'da', 7: 'de', 8: 'de', 9: 'da',
    }[b]!;
  }
  return const {
        10: 'da', 20: 'de', 30: 'da', 40: 'ta', 50: 'de', //
        60: 'ta', 70: 'te', 80: 'de', 90: 'da',
      }[n % 100] ??
      'de';
}

const _aylar = [
  'Ocak', 'Şubat', 'Mart', 'Nisan', 'Mayıs', 'Haziran', //
  'Temmuz', 'Ağustos', 'Eylül', 'Ekim', 'Kasım', 'Aralık',
];
const _aydan = [
  "Ocak'tan", "Şubat'tan", "Mart'tan", "Nisan'dan", "Mayıs'tan", //
  "Haziran'dan", "Temmuz'dan", "Ağustos'tan", "Eylül'den", "Ekim'den",
  "Kasım'dan", "Aralık'tan",
];
const _ayda = [
  'ocakta', 'şubatta', 'martta', 'nisanda', 'mayısta', 'haziranda', //
  'temmuzda', 'ağustosta', 'eylülde', 'ekimde', 'kasımda', 'aralıkta',
];
const _gunler = [
  'Pazartesi', 'Salı', 'Çarşamba', 'Perşembe', 'Cuma', 'Cumartesi', 'Pazar', //
];
const _gunlerKisa = ['Pzt', 'Sal', 'Çar', 'Per', 'Cum', 'Cmt', 'Paz'];
const _gunlerIki = ['Pt', 'Sa', 'Ça', 'Pe', 'Cu', 'Ct', 'Pz'];

/// 1 Ocak 2024 pazartesiydi; gün adı bu haftadan okunur.
DateTime _haftaninGunu(int gun) => DateTime(2024, 1, gun);

/// Bu dilde tarih günle mi başlar: "23 January" ya da "January 23".
bool gunOnce(BuildContext context) {
  final d = DateFormat.MMMd(dateLocaleOf(context)).pattern ?? '';
  return d.indexOf('d') < d.indexOf(RegExp('[ML]'));
}

/// [yalin]: ayın sözlükteki hâli ("июнь"), değilse tarihteki hâli ("июня").
/// `DateFormat('MMMM')` tek başına hep sözlük hâlini verir, bu yüzden tarih
/// hâli ay listesinden okunur.
String _ayCumlede(BuildContext context, DateTime t, {bool yalin = false}) {
  final b = DateFormat('LLLL', dateLocaleOf(context));
  final ay = yalin ? b.format(t) : b.dateSymbols.MONTHS[t.month - 1];
  // Vietnamcada ay adı cümle içinde küçük harfle yazılır.
  return Localizations.localeOf(context).languageCode == 'vi'
      ? ay.toLowerCase()
      : ay;
}

/// "Haziran'dan beri" / "Since June"; bir yıldan eskiyse yılıyla.
String aydanBeri(BuildContext context, DateTime t, [DateTime? simdi]) {
  final n = simdi ?? DateTime.now();
  final eski = n.difference(t).inDays > 330;
  final ay = _ayCumlede(context, t);
  return eski
      ? context.m(
          "${_aylar[t.month - 1]} ${t.year}'${sayiEki(t.year % 100)}n beri",
          'Since {0} {1}',
          [ay, t.year],
        )
      : context.m('${_aydan[t.month - 1]} beri', 'Since {0}', [ay]);
}

/// "haziranda" / "in June"
String aydaYaz(BuildContext context, DateTime t) => context.m(
  _ayda[t.month - 1],
  'in {0}',
  [_ayCumlede(context, t, yalin: true)],
);

/// "23 Ocak" / "January 23"
String gunAy(BuildContext context, DateTime t) => context.turkce
    ? '${t.day} ${_aylar[t.month - 1]}'
    : DateFormat.MMMMd(dateLocaleOf(context)).format(t);

/// "23 Ocak 2027" / "January 23, 2027"; bu yılsa yılsız.
String gunAyYil(BuildContext context, DateTime t, {bool hep = false}) {
  if (!hep && t.year == DateTime.now().year) return gunAy(context, t);
  return context.turkce
      ? '${gunAy(context, t)} ${t.year}'
      : DateFormat.yMMMMd(dateLocaleOf(context)).format(t);
}

/// Yan yana parçaların arası: ", " ya da dilin kendi virgülü.
String virgul(BuildContext context) =>
    switch (Localizations.localeOf(context).languageCode) {
      'ja' => '、',
      'zh' => '，',
      'ar' => '، ',
      _ => ', ',
    };

/// "23 Ocak Cumartesi" / "Saturday, January 23"
String gunAyHafta(BuildContext context, DateTime t) => context.turkce
    ? '${gunAy(context, t)} ${_gunler[t.weekday - 1]}'
    : DateFormat.MMMMEEEEd(dateLocaleOf(context)).format(t);

/// "23 Oca" / "Jan 23"
String gunAyKisa(BuildContext context, DateTime t) => context.turkce
    ? '${t.day} ${ayKisa(context, t)}'
    : DateFormat.MMMd(dateLocaleOf(context)).format(t);

/// "Pazartesi" / "Monday"
String haftaGunu(BuildContext context, int gun) => context.turkce
    ? _gunler[gun - 1]
    : DateFormat('cccc', dateLocaleOf(context)).format(_haftaninGunu(gun));

/// "Pzt" / "Mon"
String haftaGunuKisa(BuildContext context, int gun) {
  if (context.turkce) return _gunlerKisa[gun - 1];
  final dil = Localizations.localeOf(context).languageCode;
  // Arapçanın kısa adı da uzun yazılır, tek harfi kullanılır.
  final kalip = dil == 'ar' ? 'ccccc' : 'ccc';
  return DateFormat(
    kalip,
    dateLocaleOf(context),
  ).format(_haftaninGunu(gun)).replaceAll('.', '');
}

/// Yedi sütunun altına sığan tek işaret: "P" / "M", "一", "จ".
String haftaGunuHarf(BuildContext context, int gun) {
  final dil = Localizations.localeOf(context).languageCode;
  // Vietnamcada günler sayıyla ayrılır: "Thứ 2" ... "Thứ 7", "Chủ nhật".
  if (dil == 'vi') return gun == 7 ? 'CN' : 'T${gun + 1}';
  if (const {'zh', 'th', 'hi', 'ar'}.contains(dil)) {
    return DateFormat(
      'ccccc',
      dateLocaleOf(context),
    ).format(_haftaninGunu(gun));
  }
  return haftaGunu(context, gun).characters.first;
}

/// "Pt" / "Mo": yan yana yedi gün için en dar yazım.
String haftaGunuIki(BuildContext context, int gun) {
  if (context.turkce) return _gunlerIki[gun - 1];
  final s = haftaGunuKisa(context, gun);
  // Ötekilerde iki harfe inince günler karışır (Sen/Sel, qua/qui).
  const iki = {'en', 'de', 'fr', 'es', 'it', 'nl', 'pl', 'sv'};
  return iki.contains(Localizations.localeOf(context).languageCode)
      ? s.characters.take(2).toString()
      : s;
}

/// Grafik altı ay adı: "Haz" / "Jun"
String ayKisa(BuildContext context, DateTime t) => context.turkce
    ? _aylar[t.month - 1].substring(0, 3)
    : DateFormat('LLL', dateLocaleOf(context)).format(t).replaceAll('.', '');

/// Bugün, dün, 5 gün önce.
String kacGunOnce(BuildContext context, DateTime t, [DateTime? simdi]) {
  final n = simdi ?? DateTime.now();
  final g = DateTime(
    n.year,
    n.month,
    n.day,
  ).difference(DateTime(t.year, t.month, t.day)).inHours;
  final gun = (g / 24).round();
  if (gun <= 0) return context.m('Bugün', 'Today');
  if (gun == 1) return context.m('Dün', 'Yesterday');
  if (gun < 14) return context.m('$gun gün önce', '{0} days ago', [gun]);
  if (gun < 60) {
    final h = (gun / 7).round();
    return context.m('$h hafta önce', '{0} weeks ago', [h]);
  }
  final a = (gun / 30.4).round();
  return context.m('$a ay önce', '{0} months ago', [a]);
}

/// "7 sa 50 dk" / "7 h 50 min"
String sureYaz(BuildContext context, double saat) {
  final dk = (saat * 60).round();
  final h = dk ~/ 60, m = dk % 60;
  final sa = context.m('sa', 'h'), d = context.m('dk', 'min');
  if (h == 0) return '$m $d';
  if (m == 0) return context.m('$h saat', h == 1 ? '1 hour' : '{0} hours', [h]);
  // Japoncada ve Korecede sayı ile birim bitişik durur.
  return switch (Localizations.localeOf(context).languageCode) {
    'ja' => '$h時間$m分',
    'ko' => '$h시간 $m분',
    _ => '$h $sa $m $d',
  };
}
