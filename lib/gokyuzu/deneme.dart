import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/user_profile.dart';
import '../providers/app_provider.dart';
import '../utils/daily_plan.dart';
import '../utils/dev_tools.dart';
import 'depo.dart';
import 'eylem.dart';

/// Deneme sürümünün dolu hesabı: altı aylık ölçüm, fotoğraf, duruş, program
/// ve bugünün yarım kalmış günü. Yalnız geliştirme derlemesinde çalışır.
Future<void> denemeVerisiKur(AppProvider p) async {
  if (!kDevTools) return;
  final n = DateTime.now();
  DateTime once(int g) => DateTime(n.year, n.month, n.day - g);
  final dogum = DateTime(n.year - 15, n.month - 4, 12);

  p.setProfile(
    UserProfile(
      name: 'Kerem',
      gender: 'male',
      birthDate: gunAnahtari(dogum),
      currentHeight: 167.4,
      weight: 57,
      fatherHeight: 179,
      motherHeight: 164,
      createdAt: once(179),
      bedtime: '22:30',
      workoutTime: '17:30',
      mealTimes: const ['07:45', '12:30', '16:30', '19:30'],
      dailyProtein: 60,
      dailyCalories: 2200,
    ),
  );
  p.setPremium(true);
  p.setOnboardingAnswers({
    'weeklyWorkout': '3-5',
    'trainPlace': 'home',
    'dreamHeight': 180.0,
    'whyTaller': ['confidence', 'sports'],
    'blockers': ['forget', 'time'],
    'goalDays': 70,
  });
  await p.seedDemoData(days: 60);

  // seedDemoData'nın boş bıraktıkları ve yeni arayüzün hikâyesi üstüne yazılır.
  final prefs = await SharedPreferences.getInstance();
  final j = Map<String, dynamic>.from(
    jsonDecode(prefs.getString('glowup_app_data')!) as Map,
  );
  const olcum = [
    (179, 164.6), (149, 165.1), (120, 165.5), (90, 166.0), //
    (58, 166.5), (30, 167.0), (0, 167.4),
  ];
  j['profile'] = {
    ...Map<String, dynamic>.from(j['profile'] as Map),
    'createdAt': once(179).toIso8601String(),
    'currentHeight': 167.4,
  };
  j['heightRecords'] = [
    for (final (g, b) in olcum) {'date': gunAnahtari(once(g)), 'height': b},
  ];
  j['heightUnitPref'] = 'cm';
  j['weightUnitPref'] = 'kg';
  j['volumeUnitPref'] = 'ml';
  j['potentialAnchor'] = null;
  j['pastHeights'] = {
    '10': 138.5,
    '11': 143.8,
    '12': 149.6,
    '13': 156.2,
    '14': 161.9,
  };
  j['todayWater'] = 1.2;
  j['waterLog'] = {
    ...Map<String, dynamic>.from(j['waterLog'] as Map? ?? {}),
    gunAnahtari(n): 1.2,
  };
  j['todaySleep'] = 7.8;
  j['sleepLog'] = {
    ...Map<String, dynamic>.from(j['sleepLog'] as Map? ?? {}),
    gunAnahtari(n): 7.8,
  };
  j['completedRoutineIds'] = <String>['posture_check'];
  j['routineHistory'] = {
    ...Map<String, dynamic>.from(j['routineHistory'] as Map? ?? {}),
    // 12 günlük seri: o günlerin planı gerçekten tam, 13. gün yarım.
    for (var g = 1; g <= 13; g++)
      gunAnahtari(once(g)): dailyPlanIds(
        once(g),
        p.weeklyWorkout,
        p.trainPlace,
      ).skip(g == 13 ? 3 : 0).toList(),
    gunAnahtari(n): <String>['posture_check'],
  };
  j['completedProgramDays'] = [for (var i = 0; i < 23; i++) i];
  j['programMoveChecks'] = <String, dynamic>{};
  j['nutritionChecks'] = {
    gunAnahtari(n): ['meal0', 'meal1'],
  };
  j['streak'] = 12;
  j['bestStreak'] = 19;
  j['scoreHistory'] = {
    for (var h = 7; h >= 0; h--)
      weekKey(once(h * 7)): 58 + (7 - h) * 3 + (h.isEven ? 1 : 0),
  };
  final fotolar = [
    for (final f in (j['progressPhotos'] as List? ?? const []))
      Map<String, dynamic>.from(f as Map),
  ];
  if (fotolar.length >= 2) {
    fotolar[0]
      ..['date'] = gunAnahtari(once(120))
      ..['height'] = 165.5;
    fotolar[1]
      ..['date'] = gunAnahtari(n)
      ..['height'] = 167.4;
    j['progressPhotos'] = fotolar;
    Map<String, dynamic> durus(int i, int g, int k, int l, int b) => {
      'id': 'deneme_durus_$i',
      'date': gunAnahtari(once(g)),
      'path': fotolar[i == 0 ? 0 : 1]['path'],
      'relPath': fotolar[i == 0 ? 0 : 1]['relPath'],
      'kyphosisScore': k,
      'lordosisScore': l,
      'headPosScore': b,
      'totalScore': ((k + l + b) / 3).round(),
    };
    j['postureAnalyses'] = [
      // Testin gerçekten verebildiği puanlar.
      durus(0, 90, 40, 50, 40),
      durus(1, 45, 65, 50, 65),
      durus(2, 6, 65, 90, 65),
    ];
  }
  j['customRoutines'] = [
    {
      'id': 'custom_deneme',
      'title': 'Basketbol',
      'description': 'Okul çıkışı saha',
      'category': 'exercise',
      'duration': '45 dk',
      'icon': '🏀',
      'setsReps': '',
      'formDescription': '',
      'difficulty': 'intermediate',
    },
  ];
  j['hiddenRoutineIds'] = <String>[];
  await prefs.setString('glowup_app_data', jsonEncode(j));
  await p.loadData();

  await Depo.i.sifirla(
    saat: {for (final (g, _) in olcum) gunAnahtari(once(g)): 7 * 60 + 20},
    kardes: [
      {'ad': 'Emre', 'boy': 170.0, 'yas': 17},
      {'ad': 'Elif', 'boy': 151.0, 'yas': 12},
    ],
  );
}
