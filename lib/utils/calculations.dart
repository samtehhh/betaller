import 'dart:ui';
import 'dart:math' as math;

import '../models/user_profile.dart';
import '../models/height_record.dart';
import 'constants.dart';
import 'growth_data.dart';
import 'height_reference.dart';

class Calculations {
  // ── Temel Hesaplamalar ──────────────────────────────────────────

  /// Mid-parental height: the parents' mean, plus 6.5 cm for a boy and
  /// minus 6.5 cm for a girl. A parent whose height the user did not know
  /// stands in at the adult average for that parent's sex and the user's
  /// background ([averageParentHeight]).
  static double geneticPotentialHeight(UserProfile profile) {
    final father = effectiveFatherHeight(profile);
    final mother = effectiveMotherHeight(profile);
    if (profile.gender == 'male') {
      return (mother + father + 13) / 2;
    } else {
      return (mother + father - 13) / 2;
    }
  }

  // ── Parents whose height is unknown ─────────────────────────────

  /// Global adult means (NCD-RisC), in cm.
  static const double adultMeanMale = 175.5;
  static const double adultMeanFemale = 162.0;

  /// Adult mean offsets from the global mean by background (NCD-RisC 2016),
  /// in cm. Keys are the ethnicity ids the onboarding stores.
  static const Map<String, double> maleEthnicityOffset = {
    'white': 2.5,
    'black': 0.5,
    'hispanic': -2.5,
    'asian': -4.5,
    'middle_eastern': 0.0,
    'no_answer': 0.0,
  };
  static const Map<String, double> femaleEthnicityOffset = {
    'white': 2.0,
    'black': 0.5,
    'hispanic': -2.0,
    'asian': -3.5,
    'middle_eastern': -0.5,
    'no_answer': 0.0,
  };

  /// The height used for a parent nobody could give: the adult average for
  /// that parent's sex, moved by the background's offset. No background, or
  /// one not listed, is the global average.
  static double averageParentHeight({
    required bool father,
    String ethnicity = '',
  }) {
    final base = father ? adultMeanMale : adultMeanFemale;
    final offsets = father ? maleEthnicityOffset : femaleEthnicityOffset;
    return base + (offsets[ethnicity] ?? 0.0);
  }

  static double effectiveFatherHeight(UserProfile p) => p.fatherHeightUnknown
      ? averageParentHeight(father: true, ethnicity: p.ethnicity)
      : p.fatherHeight;

  static double effectiveMotherHeight(UserProfile p) => p.motherHeightUnknown
      ? averageParentHeight(father: false, ethnicity: p.ethnicity)
      : p.motherHeight;

  /// How many parent heights were estimated rather than given: 0, 1 or 2.
  static int unknownParents(UserProfile p) =>
      (p.fatherHeightUnknown ? 1 : 0) + (p.motherHeightUnknown ? 1 : 0);

  static const double knownTargetRangeCm = 8.5;

  /// Half-width of the mid-parental target range, in cm: ±8.5 cm with both
  /// parents measured, wider when an average stands in for one (±12) or
  /// both (±15), since a parent's real height can sit far from the average.
  static double targetRangeCm(UserProfile p) => switch (unknownParents(p)) {
        0 => knownTargetRangeCm,
        1 => 12.0,
        _ => 15.0,
      };

  static double calculateBMI(double heightCm, double weightKg) {
    final heightM = heightCm / 100;
    return weightKg / (heightM * heightM);
  }

  static String bmiCategory(double bmi) {
    if (bmi < 18.5) return 'underweight';
    if (bmi < 25) return 'normal';
    if (bmi < 30) return 'overweight';
    return 'obese';
  }

  static Color bmiColor(double bmi) {
    if (bmi < 18.5) return const Color(0xFFFBBF24);
    if (bmi < 25) return const Color(0xFF4ADE80);
    if (bmi < 30) return const Color(0xFFFBBF24);
    return const Color(0xFFFF6B6B);
  }

  static double dailyWaterNeed(double weightKg) {
    return double.parse((weightKg * 0.033).toStringAsFixed(1));
  }

  static double dailySleepNeed(int age) {
    if (age <= 12) return 10;
    if (age <= 15) return 9;
    if (age <= 18) return 8.5;
    return 8;
  }

  static double growthPercentage(int age, String gender) {
    if (age < 8) return gender == 'male' ? 70.0 : 74.0;
    if (age > 20) return 100.0;
    return growthPercentageByAge[age]?[gender] ?? 100.0;
  }

  static double remainingGrowthCm(UserProfile profile) {
    final potential = geneticPotentialHeight(profile);
    final remaining = potential - profile.currentHeight;
    return remaining > 0 ? double.parse(remaining.toStringAsFixed(1)) : 0;
  }

  static int dailyCalorieNeed(UserProfile profile) {
    double bmr;
    if (profile.gender == 'male') {
      bmr =
          88.362 +
          (13.397 * profile.weight) +
          (4.799 * profile.currentHeight) -
          (5.677 * profile.age);
    } else {
      bmr =
          447.593 +
          (9.247 * profile.weight) +
          (3.098 * profile.currentHeight) -
          (4.330 * profile.age);
    }
    return (bmr * 1.55).round();
  }

  static double dailyProteinNeed(double weightKg) {
    return double.parse((weightKg * 1.5).toStringAsFixed(0));
  }

  static int dailyZincNeed(String gender) {
    return gender == 'male' ? 11 : 8;
  }

  /// Prefer DailyTargets.forProfile, which scales this by age.
  static int dailyVitaminDNeed([int age = 18]) =>
      age <= 13 ? 1000 : (age <= 17 ? 2000 : 3000);

  // ── Gelişmiş Tahmin Sistemi ─────────────────────────────────────

  /// One height a day, oldest first, for anything that compares days.
  ///
  /// People are tallest on waking and lose 1 to 2 cm by evening, so when days
  /// carry hours the line keeps to the part of the day measured most often
  /// and takes the day's own height where that part is missing. A reading
  /// more than 3 cm from the day's height is a slip, not the time of day.
  static List<(DateTime, double)> growthLine(List<HeightRecord> records) {
    int? part(HeightReading r) => switch (r.minute) {
      null => null,
      < 12 * 60 => 0,
      < 18 * 60 => 1,
      _ => 2,
    };
    final days = [0, 0, 0];
    for (final r in records) {
      for (final p in {for (final x in r.readings) ?part(x)}) {
        days[p]++;
      }
    }
    final usual = days.indexOf(days.reduce(math.max));
    return [
      for (final r in records)
        if (DateTime.tryParse(r.date) case final d?)
          (
            d,
            r.readings
                    .where(
                      (x) =>
                          part(x) == usual && (x.height - r.height).abs() <= 3,
                    )
                    .lastOrNull
                    ?.height ??
                r.height,
          ),
    ]..sort((a, b) => a.$1.compareTo(b.$1));
  }

  /// The shortest span a growth speed is read from at all: twelve weeks.
  static const int speedBandDays = 84;

  /// From here the speed is a number rather than a band: 26 weeks, less a
  /// week so somebody measuring every week or month is not held back a turn.
  static const int speedNumberDays = 175;

  /// How fast the readings of the last year went up, or null before
  /// [speedBandDays]. The speed is the median of the slopes between readings
  /// at least twelve weeks apart, which one bad reading cannot move far.
  static GrowthSpeed? growthSpeed(List<HeightRecord> records) {
    final all = growthLine(records);
    if (all.length < 2) return null;
    int days(DateTime a, DateTime b) => (b.difference(a).inHours / 24).round();
    final last = all.last.$1;
    var from = all.indexWhere((e) => days(e.$1, last) <= 366);
    // A year with nothing at its start reaches back one reading more.
    if (from > 0 && days(all[from].$1, last) < speedNumberDays) from--;
    final line = all.sublist(from);
    final slopes = <double>[
      for (var i = 0; i < line.length; i++)
        for (var j = i + 1; j < line.length; j++)
          if (days(line[i].$1, line[j].$1) case final d when d >= speedBandDays)
            (line[j].$2 - line[i].$2) / d * 365.25,
    ];
    if (slopes.isEmpty) return null;
    final span = days(line.first.$1, last);
    return GrowthSpeed(
      perYear: _median(slopes).clamp(0.0, 15.0),
      // Two readings of the same person differ by about a centimetre with
      // no growth at all; over a short span that is a large yearly speed.
      error: 365.25 / span,
      days: span,
      middle: line.first.$1.add(Duration(days: span ~/ 2)),
    );
  }

  /// Büyüme hızı (cm/yıl), 26 haftayı bulan ölçümlerden; öncesinde null.
  /// On iki haftadan sonra bant olarak [growthSpeed] okunur.
  static double? growthVelocity(List<HeightRecord> records) {
    final s = growthSpeed(records);
    return s == null || s.days < speedNumberDays ? null : s.perYear;
  }

  static double _median(List<double> v) {
    final s = [...v]..sort();
    final m = s.length ~/ 2;
    return s.length.isOdd ? s[m] : (s[m - 1] + s[m]) / 2;
  }

  /// Büyüme hızı değerlendirmesi
  static String growthVelocityRating(double velocity, int age, String gender) {
    final avgVelocity = _averageGrowthVelocity(age, gender);
    if (velocity >= avgVelocity * 0.9) return 'excellent';
    if (velocity >= avgVelocity * 0.6) return 'normal';
    if (velocity >= avgVelocity * 0.3) return 'slow';
    return 'very_low';
  }

  /// Yaşa uygun gerçekçi mock büyüme hızı (ortalamanın biraz üstü)
  static double mockVelocity(int age, String gender) {
    return _averageGrowthVelocity(age, gender) * 0.95;
  }

  /// Typical growth speed (cm a year) at [age], or at the exact [ageMonths]:
  /// how far the CDC median height moves over the year around that age. The
  /// same table the percentiles and the prediction read, so the three agree.
  static double expectedGrowthVelocity(
    int age,
    String gender, {
    double? ageMonths,
  }) {
    final isMale = gender == 'male';
    final m = ageMonths ?? HeightReference.monthsForAge(age);
    double median(double at) =>
        HeightReference.getMean(age, isMale, ageMonths: at);
    return math.max(0.0, median(m + 6) - median(m - 6));
  }

  static double _averageGrowthVelocity(int age, String gender) =>
      expectedGrowthVelocity(age, gender);

  /// The path from [startHeight] today up to [potential], one point a month.
  ///
  /// Growing users (under 21) reach it at 21 on an ease-out curve: most of
  /// what is left comes early, the way growth actually slows. Adults get the
  /// posture-and-spine gain over twelve weeks. Every point is at least the
  /// one before it, so the line never dips.
  static List<MapEntry<DateTime, double>> projectPotential({
    required DateTime from,
    required double startHeight,
    required double potential,
    required int age,
  }) {
    final target = potential < startHeight ? startHeight : potential;
    final months = age < 21 ? ((21 - age) * 12).clamp(6, 96) : 3;
    final out = <MapEntry<DateTime, double>>[];
    var last = startHeight;
    for (var m = 0; m <= months; m++) {
      final t = m / months;
      final eased = 1 - math.pow(1 - t, 2.2).toDouble();
      final h = startHeight + (target - startHeight) * eased;
      last = h > last ? h : last;
      out.add(MapEntry(DateTime(from.year, from.month + m, from.day), last));
    }
    return out;
  }

  /// How much the child's own curve says about the adult height, against the
  /// parents, by age in years. Before puberty height for age and the parents
  /// both carry news; the curve says least in the years when some have had
  /// their spurt and others have not, and everything once growth is over.
  static const Map<int, double> _curveWeightMale = {
    9: .65, 11: .64, 12: .60, 13: .58, 14: .60, //
    15: .70, 16: .82, 17: .92, 18: .97, 19: 1,
  };
  static const Map<int, double> _curveWeightFemale = {
    9: .63, 10: .60, 11: .58, 12: .65, 13: .76, //
    14: .88, 15: .95, 16: .98, 17: 1,
  };

  /// Half the width of the range after one reading, in cm, by age in years.
  /// Sized on how far published predictions from height and parents miss
  /// (Khamis and Roche 1994: nine in ten within 5.3 cm for boys and 4.3 for
  /// girls over all ages), wider through the spurt and closing after it.
  static const Map<int, double> _rangeMale = {
    9: 6.5, 13: 6.5, 14: 6.0, 15: 4.5, 16: 3.0, 17: 2.0, 18: 1.3, 20: .8, //
  };
  static const Map<int, double> _rangeFemale = {
    9: 5.5, 11: 5.5, 12: 4.5, 13: 3.2, 14: 2.2, 15: 1.5, 16: 1.1, 18: .8, //
  };

  static double _atAge(Map<int, double> table, double years) {
    MapEntry<int, double>? before;
    for (final e in table.entries) {
      if (years <= e.key) {
        if (before == null) return e.value;
        final t = (years - before.key) / (e.key - before.key);
        return before.value + (e.value - before.value) * t;
      }
      before = e;
    }
    return before!.value;
  }

  /// Where the readings sit on the CDC chart, as a z-score, each judged at
  /// the age it was taken.
  ///
  /// Readings of one week count once, so measuring ten times in a day moves
  /// nothing. Newer weeks weigh more (half every four months), and a week far
  /// from the middle of them all is pulled in before it is averaged, so one
  /// bad reading cannot carry the estimate with it.
  static double _curveZ(
    List<(DateTime, double)> line,
    double Function(DateTime) ageAt,
    bool isMale,
  ) {
    final last = line.last.$1;
    final weeks = <int, List<double>>{};
    for (final (d, h) in line) {
      final back = (last.difference(d).inHours / 24).round();
      // Nobody is taller for their age than this: today's height was saved on
      // a day years back, and would come out as an adult of two and a half
      // metres. Short has no such limit, a very short adult is what they are.
      (weeks[back ~/ 7] ??= []).add(
        math.min(4, HeightReference.zScore(h, ageAt(d), isMale)),
      );
    }
    final points = [
      for (final e in weeks.entries)
        (_median(e.value), math.pow(.5, e.key * 7 / 120).toDouble()),
    ]..sort((a, b) => a.$1.compareTo(b.$1));
    final total = points.fold(0.0, (t, e) => t + e.$2);
    var run = 0.0;
    final middle = points.firstWhere((e) => (run += e.$2) >= total / 2).$1;
    // .35 is about 2.5 cm, more than a day's swing and a careless reading.
    return points.fold(
          0.0,
          (t, e) => t + e.$1.clamp(middle - .35, middle + .35) * e.$2,
        ) /
        total;
  }

  /// Readings at least 25 days apart, counted back from the last one: what
  /// narrows the range. More of them in the same week add nothing new.
  static int _monthlyReadings(List<(DateTime, double)> line) {
    var n = 0;
    DateTime? next;
    for (final (d, _) in line.reversed) {
      if (next == null || next.difference(d).inHours >= 25 * 24) {
        n++;
        next = d;
      }
    }
    return n;
  }

  /// Boy tahmini: ölçümlerin CDC eğrisindeki yeri 20 yaşa taşınır ve anne
  /// babadan beklenen boyla yaşa göre karıştırılır ([_curveWeightMale]).
  ///
  /// - Yaşının ortasındaki çocuk, boyu ortalama anne babayla yetişkin
  ///   ortasına çıkar; tahmin yüzdelik ekranıyla çelişmez.
  /// - Ölçümler kendi tarihlerindeki yaşta okunur: aylarca ölçmeyenin tahmini
  ///   kendiliğinden düşmez.
  /// - Sonuç son ölçülen boydan hiçbir zaman kısa olmaz. Büyümesi bitmişte
  ///   yalnız duruş ve omurga payı kalır (yarım santim kadar).
  static PredictionResult predictFinalHeight(
    UserProfile profile,
    List<HeightRecord> records, {
    double? lifestyleScore, // 0.0–1.0; verilmezse 0.65
  }) {
    final isMale = profile.gender == 'male';
    final now = DateTime.now();
    final ageNow = profile.ageInMonths;
    double ageAt(DateTime d) =>
        ageNow - math.max(0, now.difference(d).inHours) / 24 / 30.4375;

    var line = growthLine(records);
    if (line.isEmpty) line = [(now, profile.currentHeight)];
    final height = records.isEmpty ? profile.currentHeight : records.last.height;
    final months = ageAt(line.last.$1);
    final years = months / 12;

    // ── 1. Eğri ve anne baba ──────────────────────────────────────
    final z = _curveZ(line, ageAt, isMale);
    final onCurve = HeightReference.heightAtZ(
      z,
      HeightReference.maxMonths,
      isMale,
    );
    // A parent nobody could name stands in at the average, which says less
    // about this child than a real height does.
    final parentsShare =
        1 - _atAge(isMale ? _curveWeightMale : _curveWeightFemale, years);
    final parentsWeight =
        parentsShare *
        switch (unknownParents(profile)) {
          0 => 1.0,
          1 => .7,
          _ => .4,
        };
    final blended =
        onCurve + (geneticPotentialHeight(profile) - onCurve) * parentsWeight;

    // ── 2. Yaşam tarzı ve kilo ────────────────────────────────────
    final double habitsMax; // cm
    if (years < 14) {
      habitsMax = isMale ? 2.4 : 2.0;
    } else if (years < 17) {
      habitsMax = isMale ? 1.85 : 1.5;
    } else if (years < 19) {
      habitsMax = isMale ? 1.6 : 1.2;
    } else {
      habitsMax = years < 21 ? 1.1 : .75;
    }
    // The adult limits, moved down for children: at 11 a BMI of 16 is normal.
    final bmi =
        calculateBMI(height, profile.weight) +
        ((19 - years) * .46).clamp(0.0, 4.6);
    final weightFactor = switch (bmi) {
      < 16 => .65,
      < 18.5 => .85,
      > 30 => .75,
      > 26 => .90,
      _ => 1.0,
    };
    const usual = .65;
    final compliance = (lifestyleScore ?? usual).clamp(.35, .95);
    final habits = habitsMax * compliance * weightFactor;
    // The curve already holds an ordinary life; habits and weight move the
    // estimate only by how far they are from ordinary.
    final growing =
        blended + (years < 21 ? habits - habitsMax * usual : 0);

    // ── 3. Alt sınır: son boy ve önündeki yıllar ──────────────────
    // An early spurt leaves less than the median ahead, never nothing.
    double medianAt(double at) =>
        HeightReference.getMean(20, isMale, ageMonths: at);
    final medianLeft = medianAt(HeightReference.maxMonths) - medianAt(months);
    final posture = .75 * compliance * weightFactor;
    final estimate = math.max(
      growing,
      height + math.max(posture, medianLeft * .35),
    );

    // ── 4. Kazancın bileşenleri (Büyüme Durumu kartı) ─────────────
    final gain = estimate - height;
    final lifestyleGain = math.min(gain, habits);

    // ── 5. Aralık ─────────────────────────────────────────────────
    final monthly = _monthlyReadings(line);
    final margin =
        _atAge(isMale ? _rangeMale : _rangeFemale, years) *
            (1 - .05 * math.min(6, monthly - 1)) +
        (targetRangeCm(profile) - knownTargetRangeCm) * parentsShare;

    // ── 6. Yıllık yol: CDC ortancasının kalan yıllara dağılımı ────
    final yearly = <int, double>{};
    for (var y = profile.age + 1; y <= 21; y++) {
      final grown = medianAt(math.max(months, y * 12.0)) - medianAt(months);
      yearly[y] = _round1(
        height + gain * (medianLeft < .05 ? 1 : grown / medianLeft),
      );
    }

    return PredictionResult(
      finalHeight: _round1(estimate),
      minHeight: _round1(math.max(estimate - margin, height)),
      maxHeight: _round1(estimate + margin),
      confidence: (100 - margin * 3.5).round().clamp(60, 97),
      yearlyPredictions: yearly,
      geneticEstimate: _round1(math.max(blended, height)),
      velocityEstimate: null,
      geneticGain: _round1(gain - lifestyleGain),
      lifestyleGain: _round1(lifestyleGain),
      postureGain: _round1(lifestyleGain * .55),
    );
  }

  static double _round1(double v) => double.parse(v.toStringAsFixed(1));

  // ── Height Percentile & Growth Plate Analysis ──────────────────

  /// Where [height] sits among people of the same age and sex on the US CDC
  /// growth charts (HeightReference), as a whole percentile from 1 to 99.
  /// Uses the exact age in months when [ageMonths] is given (from the birth
  /// date), else the middle of [age]. This is the one percentile the app
  /// shows: onboarding and AppProvider.peerPercentile both come through here.
  static int calculatePercentile(
    double height,
    int age,
    String gender, {
    double? ageMonths,
  }) {
    return HeightReference.percentile(
      heightCm: height,
      age: age,
      isMale: gender == 'male',
      ageMonths: ageMonths,
    ).round().clamp(1, 99);
  }

  /// [calculatePercentile] for a profile at its exact age, at [heightCm]
  /// or else the profile's current height.
  static int profilePercentile(UserProfile profile, {double? heightCm}) =>
      calculatePercentile(
        heightCm ?? profile.currentHeight,
        profile.age,
        profile.gender,
        ageMonths: profile.ageInMonths,
      );

  /// Returns growth plate status info for the given age and gender.
  static Map<String, dynamic> growthPlateStatus(int age, String gender) {
    final info = growthPlateInfo[gender] ?? growthPlateInfo['male']!;
    final typicalClosure = info['typicalClosureAge']!;
    final completeClosure = info['completeClosureAge']!;

    String status;
    int remainingYears;
    String description;
    double percentage;

    if (age < typicalClosure) {
      status = 'open';
      remainingYears = completeClosure - age;
      description = 'Growth plates are open. You have significant growth potential remaining.';
      // percentage: how much of the growth window (from age 2 to completeClosure) is used
      final totalWindow = completeClosure - 2;
      final used = (age - 2).clamp(0, totalWindow);
      percentage = (used / totalWindow * 100).clamp(0, 100);
    } else if (age < completeClosure) {
      status = 'closing';
      remainingYears = completeClosure - age;
      description = 'Growth plates are beginning to close. Some growth is still possible.';
      final totalWindow = completeClosure - 2;
      final used = (age - 2).clamp(0, totalWindow);
      percentage = (used / totalWindow * 100).clamp(0, 100);
    } else {
      status = 'closed';
      remainingYears = 0;
      description = 'Growth plates are fully closed. Natural height growth has completed.';
      percentage = 100.0;
    }

    return {
      'status': status,
      'remainingYears': remainingYears,
      'description': description,
      'percentage': double.parse(percentage.toStringAsFixed(1)),
    };
  }

  /// Returns weekly growth trend (cm/week) for the last 4 weeks.
  /// Keys are week labels like 'week1', 'week2', etc. (most recent = highest number).
  static Map<String, double> weeklyTrend(List<HeightRecord> records) {
    final result = <String, double>{};
    if (records.length < 2) return result;

    // Sort records by date ascending
    final sorted = List<HeightRecord>.from(records)
      ..sort((a, b) {
        final da = DateTime.tryParse(a.date);
        final db = DateTime.tryParse(b.date);
        if (da == null || db == null) return 0;
        return da.compareTo(db);
      });

    final now = DateTime.now();
    for (int week = 4; week >= 1; week--) {
      final weekEnd = now.subtract(Duration(days: (week - 1) * 7));
      final weekStart = weekEnd.subtract(const Duration(days: 7));

      // Find records in this week range
      final weekRecords = sorted.where((r) {
        final d = DateTime.tryParse(r.date);
        if (d == null) return false;
        return d.isAfter(weekStart) && !d.isAfter(weekEnd);
      }).toList();

      // Also find the latest record before this week for comparison
      HeightRecord? before;
      for (final r in sorted) {
        final d = DateTime.tryParse(r.date);
        if (d == null) continue;
        if (!d.isAfter(weekStart)) before = r;
      }

      if (weekRecords.isNotEmpty && before != null) {
        final growth = weekRecords.last.height - before.height;
        result['week${5 - week}'] = double.parse(growth.toStringAsFixed(3));
      }
    }
    return result;
  }

  /// Returns monthly growth trend (cm/month) for the last 6 months.
  /// Keys are 'month1' (oldest) through 'month6' (most recent).
  static Map<String, double> monthlyTrend(List<HeightRecord> records) {
    final result = <String, double>{};
    if (records.length < 2) return result;

    // Sort records by date ascending
    final sorted = List<HeightRecord>.from(records)
      ..sort((a, b) {
        final da = DateTime.tryParse(a.date);
        final db = DateTime.tryParse(b.date);
        if (da == null || db == null) return 0;
        return da.compareTo(db);
      });

    final now = DateTime.now();
    for (int month = 6; month >= 1; month--) {
      final monthEnd = DateTime(now.year, now.month - (month - 1), now.day);
      final monthStart = DateTime(now.year, now.month - month, now.day);

      HeightRecord? endRecord;
      HeightRecord? startRecord;

      // Find the closest record to monthEnd and monthStart
      for (final r in sorted) {
        final d = DateTime.tryParse(r.date);
        if (d == null) continue;
        if (!d.isAfter(monthEnd)) endRecord = r;
        if (!d.isAfter(monthStart)) startRecord = r;
      }

      if (endRecord != null && startRecord != null && endRecord != startRecord) {
        final growth = endRecord.height - startRecord.height;
        result['month${7 - month}'] = double.parse(growth.toStringAsFixed(2));
      }
    }
    return result;
  }

  /// Scenario analysis: predicts final height based on different compliance rates.
  /// Returns {'optimistic': height at 100%, 'current': height at given rate, 'pessimistic': height at 0%}.
  static Map<String, double> scenarioAnalysis(
    UserProfile profile,
    List<HeightRecord> records,
    double complianceRate,
  ) {
    final geneticPotential = geneticPotentialHeight(profile);
    final velocity = growthVelocity(records);

    // Base remaining growth from genetic potential
    final baseRemaining = math.max(0.0, geneticPotential - profile.currentHeight);

    // Velocity adjustment: if we have real data, adjust the base prediction
    final velocityFactor = velocity != null
        ? (velocity / math.max(0.1, _averageGrowthVelocity(profile.age, profile.gender))).clamp(0.5, 1.5)
        : 1.0;
    final adjustedRemaining = baseRemaining * velocityFactor;

    // Growth velocity bonus factor: good habits can add up to ~3 cm over years
    const maxBonus = 3.0;

    // At 100% compliance: adjusted remaining growth + max bonus
    final optimistic = profile.currentHeight + adjustedRemaining + maxBonus;

    // At 0% compliance: reduced growth (lose up to 3 cm from poor habits)
    const penalty = 3.0;
    final pessimistic = math.max(
      profile.currentHeight,
      profile.currentHeight + adjustedRemaining - penalty,
    );

    // At given compliance: interpolate between pessimistic and optimistic
    final clampedRate = complianceRate.clamp(0.0, 1.0);
    final current = pessimistic + (optimistic - pessimistic) * clampedRate;

    return {
      'optimistic': double.parse(optimistic.toStringAsFixed(1)),
      'current': double.parse(current.toStringAsFixed(1)),
      'pessimistic': double.parse(pessimistic.toStringAsFixed(1)),
    };
  }
}

// ── Veri Modelleri ────────────────────────────────────────────────

/// A growth speed read off the measurements.
class GrowthSpeed {
  /// cm a year.
  final double perYear;

  /// How far either way the true speed can be, cm a year.
  final double error;

  /// Days between the first and last reading it comes from, and the middle
  /// of them: the age to compare it with is the age then, not today's.
  final int days;
  final DateTime middle;

  const GrowthSpeed({
    required this.perYear,
    required this.error,
    required this.days,
    required this.middle,
  });

  double get low => math.max(0, perYear - error);
  double get high => perYear + error;

  /// Too short a span for one number: show [low] to [high].
  bool get isBand => days < Calculations.speedNumberDays;
}

class PredictionResult {
  final double finalHeight;
  final double minHeight;
  final double maxHeight;
  final int confidence;
  final Map<int, double> yearlyPredictions;
  final double geneticEstimate;
  final double? velocityEstimate;
  // Breakdown for Büyüme Durumu card
  final double geneticGain;
  final double lifestyleGain;
  final double postureGain;

  PredictionResult({
    required this.finalHeight,
    required this.minHeight,
    required this.maxHeight,
    required this.confidence,
    required this.yearlyPredictions,
    required this.geneticEstimate,
    this.velocityEstimate,
    this.geneticGain = 0.0,
    this.lifestyleGain = 0.0,
    this.postureGain = 0.0,
  });
}
