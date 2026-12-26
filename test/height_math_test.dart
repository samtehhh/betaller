import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:boyuzatma_app/models/height_record.dart';
import 'package:boyuzatma_app/models/user_profile.dart';
import 'package:boyuzatma_app/providers/app_provider.dart';
import 'package:boyuzatma_app/utils/calculations.dart';
import 'package:boyuzatma_app/utils/height_reference.dart';

/// yyyy-MM-dd, [back] days ago.
String _day(int back) {
  final n = DateTime.now();
  return DateTime(
    n.year,
    n.month,
    n.day - back,
    12,
  ).toIso8601String().substring(0, 10);
}

HeightRecord _r(int back, double cm, [String? time]) =>
    HeightRecord(date: _day(back), height: cm, time: time);

const _male = 'male', _female = 'female';

/// Somebody [years] old today. Average parents unless told otherwise.
UserProfile _who(
  String gender,
  double years,
  double cm, {
  double father = 176.8,
  double mother = 163.3,
  double? weight,
  bool unknown = false,
  String? birth,
}) => UserProfile(
  name: 'Ece',
  gender: gender,
  birthDate: birth ?? _day((years * 365.25).round()),
  currentHeight: cm,
  weight: weight ?? 21 * (cm / 100) * (cm / 100),
  fatherHeight: father,
  motherHeight: mother,
  fatherHeightUnknown: unknown,
  motherHeightUnknown: unknown,
);

double _at(double z, double years, String gender) =>
    HeightReference.heightAtZ(z, years * 12, gender == _male);

double _predict(UserProfile p, [List<HeightRecord> r = const []]) =>
    Calculations.predictFinalHeight(p, r).finalHeight;

double _width(UserProfile p, [List<HeightRecord> r = const []]) {
  final x = Calculations.predictFinalHeight(p, r);
  return x.maxHeight - x.minHeight;
}

Future<AppProvider> _open(Map<String, dynamic> blob) async {
  SharedPreferences.setMockInitialValues({'glowup_app_data': jsonEncode(blob)});
  final p = AppProvider();
  await p.loadData();
  return p;
}

Future<Map<String, dynamic>> _stored() async {
  await Future<void>.delayed(Duration.zero);
  final prefs = await SharedPreferences.getInstance();
  return jsonDecode(prefs.getString('glowup_app_data')!)
      as Map<String, dynamic>;
}

/// What 1.7.7 leaves on the phone: records of {date, height} and nothing else.
Map<String, dynamic> _blob177({
  required UserProfile profile,
  required List<(int, double)> records,
  double? anchor,
}) => {
  'schemaVersion': AppProvider.schemaVersion,
  'profile': profile.toJson(),
  'heightRecords': [
    for (final (back, cm) in records) {'date': _day(back), 'height': cm},
  ],
  'potentialAnchor': ?anchor,
  'streak': 4,
  'onboardingAnswers': {'footSize': 8.5, 'dreamHeight': 185.0},
};

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(() => SharedPreferences.setMockInitialValues({}));

  group('prediction and the CDC chart', () {
    test('the 13-year-old boy in the middle of his age comes out at the '
        'adult median', () {
      final cm = HeightReference.getMean(13, true);
      expect(
        _predict(_who(_male, 13.5, cm)),
        closeTo(HeightReference.lms(240, true).m, .6),
      );
    });

    test('a child who stays on a percentile keeps the same prediction', () {
      for (final g in [_male, _female]) {
        final mid = HeightReference.lms(240, g == _male).m;
        for (var y = 9.0; y <= 20; y += .5) {
          expect(
            _predict(_who(g, y, _at(0, y, g))),
            closeTo(mid, .8),
            reason: '$g $y',
          );
        }
        for (final z in [-1.5, 1.5]) {
          // Parents as tall as the percentile, so both sources agree.
          final adult = _at(z, 20, g);
          final shift = g == _male ? 6.5 : -6.5;
          for (var y = 9.0; y <= 20; y += .5) {
            expect(
              _predict(
                _who(
                  g,
                  y,
                  _at(z, y, g),
                  father: adult - shift,
                  mother: adult - shift,
                ),
              ),
              closeTo(adult, 1.6),
              reason: '$g $y z=$z',
            );
          }
        }
      }
    });

    test('never shorter than today, and a finished adult gains next to '
        'nothing', () {
      for (final g in [_male, _female]) {
        for (var y = 9.0; y <= 45; y += 1.3) {
          for (final z in [-3.0, -1.0, 0.0, 1.0, 3.0]) {
            for (final parents in [150.0, 170.0, 195.0]) {
              final cm = _at(z, y.clamp(2, 20).toDouble(), g);
              final p = _who(g, y, cm, father: parents, mother: parents);
              final r = Calculations.predictFinalHeight(p, const []);
              expect(r.finalHeight, greaterThanOrEqualTo(p.currentHeight));
              expect(r.minHeight, lessThanOrEqualTo(r.finalHeight));
              expect(r.maxHeight, greaterThan(r.finalHeight));
              expect(
                r.geneticGain + r.lifestyleGain,
                closeTo(r.finalHeight - cm, .16),
              );
              expect(r.postureGain, lessThanOrEqualTo(r.lifestyleGain));
              if (y >= 21) expect(r.finalHeight - cm, inInclusiveRange(0, 1));
            }
          }
        }
      }
    });

    test('nothing jumps on a birthday', () {
      for (final g in [_male, _female]) {
        double? before;
        for (var y = 9.0; y <= 22; y += .05) {
          final v = _predict(
            _who(g, y, _at(-.8, y, g), father: 182, mother: 169),
          );
          if (before != null) expect(v, closeTo(before, .75), reason: '$g $y');
          before = v;
        }
      }
    });

    test('parents, weight and habits still count', () {
      final cm = _at(0, 13, _male);
      final base = _predict(_who(_male, 13, cm));
      expect(
        _predict(_who(_male, 13, cm, father: 190, mother: 175)),
        greaterThan(base + 3),
      );
      // An unknown parent is an average, and says less than a real height.
      final tall = _who(_male, 13, cm, father: 190, mother: 175);
      expect(
        _predict(tall.copyWith(fatherHeightUnknown: true)),
        lessThan(_predict(tall)),
      );
      expect(_predict(_who(_male, 13, cm, weight: 28)), lessThan(base));
      double at(double s) => Calculations.predictFinalHeight(
        _who(_male, 13, cm),
        const [],
        lifestyleScore: s,
      ).finalHeight;
      expect(at(.95), greaterThan(at(.35)));
    });

    test('the yearly path climbs to the prediction', () {
      for (final g in [_male, _female]) {
        final p = _who(g, 12.4, _at(.3, 12.4, g));
        final r = Calculations.predictFinalHeight(p, const []);
        final path = r.yearlyPredictions.values.toList();
        expect(r.yearlyPredictions.keys, List.generate(9, (i) => 13 + i));
        expect(path.first, greaterThan(p.currentHeight));
        expect(path.last, r.finalHeight);
        for (var i = 1; i < path.length; i++) {
          expect(path[i], greaterThanOrEqualTo(path[i - 1]));
        }
      }
    });
  });

  group('prediction and new measurements', () {
    // A boy of 14 on the median, measured once a month for half a year.
    List<HeightRecord> months(int n, {double off = 0, double last = 0}) => [
      for (var i = n - 1; i >= 0; i--)
        _r(
          i * 30,
          double.parse(
            (_at(0, 14 - i * 30 / 365.25, _male) +
                    (i == n - 1 ? 0 : off) +
                    (i == 0 ? last : 0))
                .toStringAsFixed(1),
          ),
        ),
    ];
    UserProfile boy(List<HeightRecord> r) =>
        _who(_male, 14, r.last.height, weight: 50);

    test('steady growth on the curve leaves it where it was', () {
      final one = months(1), six = months(6);
      expect(_predict(boy(six), six), closeTo(_predict(boy(one), one), .3));
    });

    test('one noisy reading moves it by well under a centimetre', () {
      final clean = months(6);
      for (final noise in [-1.5, 1.5]) {
        final noisy = months(6, last: noise);
        final d = _predict(boy(noisy), noisy) - _predict(boy(clean), clean);
        expect(d.abs(), lessThan(.6));
        expect(d.sign, noise.sign);
      }
      // Even a mistyped old reading.
      final slip = [...clean]..[2] = _r(90, 186);
      expect(
        (_predict(boy(slip), slip) - _predict(boy(clean), clean)).abs(),
        lessThan(.6),
      );
    });

    test('measuring again and again in one week does not add up', () {
      final once = [_r(60, 162), _r(0, 166)];
      final often = [_r(60, 162), for (var i = 5; i >= 0; i--) _r(i, 166)];
      expect(_predict(boy(often), often), _predict(boy(once), once));
      expect(_width(boy(often), often), _width(boy(once), once));
    });

    test('a real change in growth does move it', () {
      final clean = months(6), faster = months(6, off: 3);
      expect(
        _predict(boy(faster), faster),
        greaterThan(_predict(boy(clean), clean) + 1.2),
      );
    });

    test('months without measuring do not lower it', () {
      final then = [_r(0, _at(0, 13, _male))];
      final late_ = [_r(240, _at(0, 13, _male))];
      expect(
        _predict(_who(_male, 13 + 240 / 365.25, late_.last.height), late_),
        closeTo(_predict(_who(_male, 13, then.last.height), then), .11),
      );
    });

    test('a height saved on a day years too early does not make a giant', () {
      final p = _who(_male, 14, 163);
      expect(_predict(p, [_r(7 * 365, 163)]), lessThan(200));
      expect(
        _predict(p, [_r(7 * 365, 163), _r(0, 163)]),
        closeTo(_predict(p, [_r(0, 163)]), .5),
      );
      // Really short or tall adults stay where they are.
      for (final cm in [135.0, 215.0]) {
        expect(_predict(_who(_male, 24, cm)), closeTo(cm, 1));
      }
    });

    test('the range closes with age and with monthly readings', () {
      double at(double y, String g) => _width(_who(g, y, _at(0, y, g)));
      expect(at(13, _male), closeTo(13, .2));
      for (final g in [_male, _female]) {
        for (final (a, b) in [(13.0, 15.0), (15.0, 17.0), (17.0, 20.0)]) {
          expect(at(b, g), lessThan(at(a, g)), reason: '$g $a-$b');
        }
      }
      var before = double.infinity;
      for (var n = 1; n <= 7; n++) {
        final r = months(n);
        final w = _width(boy(r), r);
        expect(w, lessThan(before));
        before = w;
      }
      final eight = months(8);
      expect(_width(boy(eight), eight), closeTo(before, .15));
    });
  });

  group('growth speed', () {
    test('thirty days of morning and evening say nothing', () {
      final r = [_r(30, 165), _r(0, 166.5)];
      expect(Calculations.growthSpeed(r), isNull);
      expect(Calculations.growthVelocity(r), isNull);
    });

    test('a band from twelve weeks, a number from twenty-six', () {
      final band = Calculations.growthSpeed([_r(90, 165), _r(0, 166.5)])!;
      expect(band.isBand, isTrue);
      expect(band.low, lessThan(band.perYear));
      expect(Calculations.growthVelocity([_r(90, 165), _r(0, 166.5)]), isNull);
      final r = [_r(182, 165), _r(0, 168)];
      expect(Calculations.growthSpeed(r)!.isBand, isFalse);
      expect(Calculations.growthVelocity(r), closeTo(6, .1));
    });

    test('one bad reading in a year of them hardly shows', () {
      List<HeightRecord> year({double last = 0}) => [
        for (var i = 12; i >= 0; i--)
          _r(i * 30, 170 - i * .5 + (i == 0 ? last : 0)),
      ];
      final clean = Calculations.growthVelocity(year())!;
      expect(clean, closeTo(6.1, .1));
      expect(
        Calculations.growthVelocity(year(last: -1.5))!,
        closeTo(clean, .8),
      );
    });

    test('only the last year counts', () {
      final r = [_r(1100, 140), _r(340, 160), _r(170, 162), _r(0, 164)];
      expect(Calculations.growthVelocity(r), closeTo(4.3, .1));
    });

    test('mornings are compared with mornings', () {
      HeightRecord both(int back, double morning) =>
          _r(back, morning, '07:30').merge(_r(back, morning - 1.5, '21:00'));
      final r = [_r(200, 165, '07:40'), both(100, 166.5), both(0, 168)];
      expect(r.last.height, 166.5);
      expect(Calculations.growthVelocity(r), closeTo(5.5, .1));
    });

    test('the typical speed is the slope of the CDC median', () {
      for (final g in [_male, _female]) {
        for (var a = 8; a <= 19; a++) {
          final m = HeightReference.monthsForAge(a);
          double median(double at) => HeightReference.lms(at, g == _male).m;
          expect(
            Calculations.expectedGrowthVelocity(a, g),
            closeTo(median(m + 6) - median(m - 6), 1e-9),
          );
        }
      }
      // The old table said 6, 3 and 3 here.
      expect(Calculations.expectedGrowthVelocity(16, _male), lessThan(2));
      expect(Calculations.expectedGrowthVelocity(17, _male), lessThan(1.2));
      expect(Calculations.expectedGrowthVelocity(15, _female), lessThan(1));
    });
  });

  group('the record of a day', () {
    test('1.7.7 records read as they were and are written the same', () {
      final old = {'date': '2026-05-01', 'height': 158};
      final r = HeightRecord.fromJson(old);
      expect(r.time, isNull);
      expect(r.readings.single.height, 158);
      expect(r.toJson(), old);
    });

    test('morning and evening both stay; the later one is the day', () {
      final r = _r(0, 170.4, '07:30').merge(_r(0, 169.1, '21:10'));
      expect(r.height, 169.1);
      expect(r.time, '21:10');
      expect(r.readings.map((x) => x.height), [170.4, 169.1]);
      // Written the other way round, the same day.
      expect(
        _r(0, 169.1, '21:10').merge(_r(0, 170.4, '07:30')).toJson(),
        r.toJson(),
      );
      final back = HeightRecord.fromJson(
        jsonDecode(jsonEncode(r.toJson())) as Map<String, dynamic>,
      );
      expect(back.toJson(), r.toJson());
      expect(r.without('21:10')!.height, 170.4);
      expect(r.without('21:10')!.without('07:30'), isNull);
    });

    test('without an hour it corrects the day and keeps the hour', () {
      final r = _r(5, 170.4, '07:30').merge(_r(5, 169.1, '21:10'));
      final fixed = r.merge(_r(5, 169.4));
      expect(fixed.height, 169.4);
      expect(fixed.time, '21:10');
      expect(fixed.readings.map((x) => x.height), [170.4, 169.4]);
      expect(_r(5, 160).merge(_r(5, 161)).readings, hasLength(1));
    });

    test('a damaged reading does not cost the day', () {
      final r = HeightRecord.fromJson({
        'date': '2026-05-01',
        'height': 158.0,
        'time': '99:00',
        'readings': [
          {'height': 157.0, 'time': '08:00'},
          'x',
          {'time': '09:00'},
        ],
      });
      expect(r.height, 158);
      expect(r.time, isNull);
      expect(r.readings, hasLength(1));
    });
  });

  group('in the app', () {
    final girl = _who(_female, 13, 158, father: 178, mother: 165);

    test('a measurement for a past day leaves today alone', () async {
      final p = await _open(
        _blob177(profile: girl, records: [(60, 156.8), (0, 158)]),
      );
      // Exactly what the add sheet does: add, then write into the profile.
      final before = p.profile!;
      p.addHeightRecord(_r(30, 157.1));
      p.updateProfile(before.copyWith(currentHeight: 157.1));
      expect(p.latestHeight, 158);
      expect(p.profile!.currentHeight, 158);
      expect(p.heightRecords.map((r) => r.height), [156.8, 157.1, 158]);
      final stored = await _stored();
      expect((stored['profile'] as Map)['currentHeight'], 158);
    });

    test('a past day\'s height typed into the profile later is an edit', () async {
      final p = await _open(
        _blob177(profile: girl, records: [(60, 156.8), (0, 158)]),
      );
      p.addHeightRecord(_r(30, 157.1));
      await Future<void>.delayed(Duration.zero);
      p.updateProfile(p.profile!.copyWith(currentHeight: 157.1));
      expect(p.latestHeight, 157.1);
      expect(p.profile!.currentHeight, 157.1);
    });

    test(
      'a height edited on the profile page is today\'s measurement',
      () async {
        final p = await _open(_blob177(profile: girl, records: [(9, 158)]));
        p.updateProfile(p.profile!.copyWith(currentHeight: 159, weight: 48));
        expect(p.latestHeight, 159);
        expect(p.profile!.currentHeight, 159);
        expect(p.heightRecords.map((r) => r.height), [158, 159]);
        // Anything else on the page adds none.
        p.updateProfile(p.profile!.copyWith(name: 'Elif'));
        expect(p.heightRecords, hasLength(2));
      },
    );

    test(
      'a second measurement today keeps the first, through a restart',
      () async {
        final p = await _open(_blob177(profile: girl, records: [(30, 157.4)]));
        p.addHeightRecord(_r(0, 158.6, '07:15'));
        p.addHeightRecord(_r(0, 157.5, '22:05'));
        expect(p.latestHeight, 157.5);
        expect(p.heightRecords, hasLength(2));
        await _stored();
        final next = AppProvider();
        await next.loadData();
        expect(
          next.heightRecords.last.readings.map((r) => (r.time, r.height)),
          [('07:15', 158.6), ('22:05', 157.5)],
        );
        expect(next.latestHeight, 157.5);
        next.deleteHeightRecord(_day(0), time: '22:05');
        expect(next.latestHeight, 158.6);
        expect(next.profile!.currentHeight, 158.6);
        next.deleteHeightRecord(_day(0));
        expect(next.latestHeight, 157.4);
      },
    );

    test('today\'s measurement gets the hour it was made', () async {
      final p = await _open(_blob177(profile: girl, records: [(30, 157.4)]));
      p.addHeightRecord(_r(0, 158));
      expect(p.heightRecords.last.time, matches(r'^\d\d:\d\d$'));
      expect(p.heightRecords.first.time, isNull);
    });

    test('an update from 1.7.7 loses nothing', () async {
      final blob = _blob177(
        profile: girl,
        records: [(200, 154.2), (100, 156.1), (0, 158)],
        anchor: 171.3,
      );
      final p = await _open(blob);
      expect(p.heightRecords.map((r) => r.height), [154.2, 156.1, 158]);
      expect(p.profile!.currentHeight, 158);
      expect(p.streak, 4);
      expect(p.onboardingAnswers['footSize'], 8.5);
      final out = await _stored();
      expect(out['heightRecords'], blob['heightRecords']);
      expect(out['profile'], blob['profile']);
      expect(out['onboardingAnswers'], blob['onboardingAnswers']);
    });

    test(
      'a profile left on a past day\'s height by 1.7.7 is put right',
      () async {
        final p = await _open(
          _blob177(
            profile: girl.copyWith(currentHeight: 151),
            records: [(400, 151), (0, 158)],
          ),
        );
        expect(p.profile!.currentHeight, 158);
        // One that matches no record was typed by hand and is not touched.
        final q = await _open(
          _blob177(
            profile: girl.copyWith(currentHeight: 159.5),
            records: [(400, 151), (90, 158)],
          ),
        );
        expect(q.profile!.currentHeight, 159.5);
      },
    );

    test('the number on screen holds through an evening reading, and lets go '
        'of a mistake', () async {
      final p = await _open(
        _blob177(profile: girl, records: [(60, 157), (30, 157.6)]),
      );
      p.addHeightRecord(_r(0, 158.2, '08:00'));
      final shown = p.potentialHeight;
      p.addHeightRecord(_r(0, 157.2, '21:00'));
      expect(p.potentialHeight, shown);
      p.addHeightRecord(_r(0, 178, '21:05'));
      expect(p.potentialHeight, greaterThan(shown + 5));
      p.deleteHeightRecord(_day(0), time: '21:05');
      expect(p.potentialHeight, closeTo(shown, 1.0));
    });

    test(
      'a number an older version worked out does not outlive the update',
      () async {
        // 17.5, 168 cm, tall parents: 1.7.7 said 178.7.
        final p = await _open(
          _blob177(
            profile: _who(_male, 17.5, 168, father: 188, mother: 172),
            records: [(0, 168)],
            anchor: 178.7,
          ),
        );
        expect(p.potentialHeight, lessThan(173));
        expect(p.potentialHeight - p.prediction!.finalHeight, lessThan(1.01));
      },
    );

    test('correcting a parent moves the number both ways', () async {
      final p = await _open(_blob177(profile: girl, records: [(0, 158)]));
      final first = p.potentialHeight;
      p.updateProfile(p.profile!.copyWith(fatherHeight: 198));
      expect(p.potentialHeight, greaterThan(first + 1));
      p.updateProfile(p.profile!.copyWith(fatherHeight: 178));
      expect(p.potentialHeight, first);
    });
  });
}
