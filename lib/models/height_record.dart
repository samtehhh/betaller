import 'user_profile.dart' show ClockTime, UserProfile;

/// One reading of a day. [time] is null when nobody knows the hour: records
/// saved before hours were kept, and days filled in afterwards.
class HeightReading {
  final ClockTime? time;
  final double height;

  const HeightReading(this.height, {this.time});

  /// Minutes after midnight, or null.
  int? get minute {
    final t = time == null ? null : UserProfile.parseTime(time!);
    return t == null ? null : t.$1 * 60 + t.$2;
  }

  Map<String, dynamic> toJson() => {
    'height': height,
    if (time != null) 'time': time,
  };

  static HeightReading? tryParse(Object? json) {
    if (json is! Map || json['height'] is! num) return null;
    return HeightReading(
      (json['height'] as num).toDouble(),
      time: _clock(json['time']),
    );
  }
}

ClockTime? _clock(Object? v) =>
    v is String && UserProfile.parseTime(v) != null ? v : null;

/// The height of one day. There is one record a day: [height] is what the
/// app shows for it, and [readings] holds every measurement made that day,
/// so an evening one no longer erases the morning one.
///
/// Stored as {date, height}, the shape every version has written, plus
/// 'time' and, for a day measured more than once, 'readings'. An older
/// version ignores both and still reads the day.
class HeightRecord {
  /// yyyy-MM-dd
  final String date;
  final double height;

  /// When [height] was measured, HH:mm.
  final ClockTime? time;
  final List<HeightReading>? _readings;

  HeightRecord({
    required this.date,
    required this.height,
    this.time,
    List<HeightReading>? readings,
  }) : _readings = readings;

  /// Every reading of the day, earliest first; never empty.
  List<HeightReading> get readings =>
      _readings ?? [HeightReading(height, time: time)];

  /// This day with [other], a record of the same day, written into it.
  ///
  /// With an hour it is another reading, and the latest hour is the day's
  /// height. Without one it corrects the day's height: a past day somebody
  /// opened and typed over.
  HeightRecord merge(HeightRecord other) {
    if (other.time == null) {
      return HeightRecord(
        date: date,
        height: other.height,
        time: time,
        readings: _readings == null
            ? null
            : [
                for (final r in _readings)
                  r.time == time ? HeightReading(other.height, time: time) : r,
              ],
      );
    }
    return HeightRecord._of(date, [
      for (final r in readings)
        if (r.time != other.time) r,
      ...other.readings,
    ]);
  }

  /// This day without the reading made at [time]; null when none is left.
  HeightRecord? without(ClockTime time) {
    final left = [
      for (final r in readings)
        if (r.time != time) r,
    ];
    return left.isEmpty ? null : HeightRecord._of(date, left);
  }

  factory HeightRecord._of(String date, List<HeightReading> all) {
    final l = [...all]
      ..sort((a, b) => (a.minute ?? -1).compareTo(b.minute ?? -1));
    return HeightRecord(
      date: date,
      height: l.last.height,
      time: l.last.time,
      readings: l.length > 1 ? l : null,
    );
  }

  Map<String, dynamic> toJson() => {
    'date': date,
    'height': height,
    if (time != null) 'time': time,
    if (_readings != null) 'readings': [for (final r in _readings) r.toJson()],
  };

  factory HeightRecord.fromJson(Map<String, dynamic> json) {
    final all = json['readings'] is List
        ? [for (final r in json['readings'] as List) ?HeightReading.tryParse(r)]
        : const <HeightReading>[];
    return HeightRecord(
      date: json['date'],
      height: (json['height'] as num).toDouble(),
      time: _clock(json['time']),
      readings: all.length > 1 ? all : null,
    );
  }
}
