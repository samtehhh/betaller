import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../l10n/app_localizations.dart';
import '../../models/user_profile.dart';
import '../../providers/app_provider.dart';
import '../../utils/calculations.dart';
import '../../utils/daily_targets.dart';
import '../../utils/saat.dart';
import '../eylem.dart';
import '../gun.dart';
import '../parcalar.dart';
import '../tema.dart';
import 'bildirim_saat.dart';
import 'cevaplar_cizim.dart';

/// Cevapların: planın kurulduğu sorular. Üstte haftanın gerçek dakikaları
/// durur; bir cevap değişince hafta yerinde değişir ve ne olduğu yazar.
class CevaplarEkrani extends StatefulWidget {
  const CevaplarEkrani({super.key});
  @override
  State<CevaplarEkrani> createState() => _CevaplarEkraniState();
}

class _CevaplarEkraniState extends State<CevaplarEkrani> {
  /// Son değişikliğin plana yaptığı.
  String? _oldu;

  static const _siklik = ['0-2', '3-5', '6+'];
  static const _sure = ['90', '120', '180', '365', 'open'];

  /// Cevabı yazar, hatırlatmaları yeniden kurar. [saati] verilen türler yeni
  /// saate geçer; geri kalan bütün saat, gün ve açık/kapalı ayarları korunur.
  void _uygula(
    VoidCallback yaz, {
    Set<String> saati = const {},
    required String Function(AppProvider p) sonuc,
    bool kart = true,
  }) {
    final p = context.read<AppProvider>();
    final eski = p.reminders.where((r) => !r.isCustom).toList();
    yaz();
    p.rebuildReminders();
    for (final e in eski) {
      final y = hatirlatici(p, e.category);
      if (y == null) continue;
      p.updateReminder(
        saati.contains(e.category)
            ? y.copyWith(enabled: e.enabled, weekdays: e.weekdays)
            : e,
      );
    }
    hatirlaticilariKur(context);
    final s = sonuc(p);
    setState(() => _oldu = s);
    // Hafta çizimi ekrandaysa söz zaten altında yazıyor.
    if (kart) haberVer(context, s, alt: 28);
  }

  List<int> _dakikalar(AppProvider p) {
    final s = currentProgramLevel(p.completedProgramDays);
    return [
      for (final g in p.weeklyPlan.weekOf(DateTime.now())) g.minutesAt(s),
    ];
  }

  String _haftaSozu(BuildContext c, AppProvider p) {
    final d = _dakikalar(p);
    final t = d.fold(0, (a, b) => a + b);
    final g = p.weeklyPlan.trainingDays;
    return c.m(
      'Haftanda $g gün hareket var, toplam $t\u00A0dakika',
      '{0} active days a week, {1}\u00A0minutes in total',
      [g, t],
    );
  }

  Future<void> _saat({
    required String baslik,
    required String alt,
    required String simdiki,
    required UserProfile Function(UserProfile, String) yaz,
    required Set<String> tur,
    required String Function(AppProvider) sonuc,
  }) async {
    final t = UserProfile.parseTime(simdiki) ?? (20, 0);
    final v = await saatSor(
      context,
      baslik: baslik,
      alt: alt,
      dk: t.$1 * 60 + t.$2,
    );
    if (v == null || !mounted) return;
    final p = context.read<AppProvider>();
    _uygula(
      () => p.updateProfile(yaz(p.profile!, saatYaz(v))),
      saati: tur,
      sonuc: sonuc,
    );
  }

  void _ogunler(List<String> y) {
    final p = context.read<AppProvider>();
    final l = [...y]..sort();
    _uygula(
      () => p.updateProfile(p.profile!.copyWith(mealTimes: l)),
      saati: const {'nutrition'},
      sonuc: (p) {
        final r = hatirlatici(p, 'nutrition');
        return context.m(
          'Günde ${l.length} öğün, öğün hatırlatman ${r?.timeLabel ?? ''}',
          '{0} meals a day, meal reminder at {1}',
          [l.length, r?.timeLabel ?? ''],
        );
      },
    );
  }

  /// En uzun boşluğun ortası; öğünler sıkışıksa sonuncudan üç saat sonrası.
  static String _yeniOgun(List<String> l) {
    int dk(String s) {
      final t = UserProfile.parseTime(s) ?? (12, 0);
      return t.$1 * 60 + t.$2;
    }

    var yer = (dk(l.last) + 180).clamp(0, 1410);
    var en = 210;
    for (var i = 0; i + 1 < l.length; i++) {
      final a = dk(l[i]), b = dk(l[i + 1]);
      if (b - a > en) {
        en = b - a;
        yer = ((a + b) / 2 / 15).round() * 15;
      }
    }
    return saatYaz(yer);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final p = context.watch<AppProvider>();
    final pr = p.profile;
    final sure = '${p.onboardingAnswers['goalDays'] ?? 'open'}';
    return AltSayfa(
      ad: context.m('Cevapların', 'Your answers'),
      alt: context.m(
        'Planın bunlardan kuruldu. Değiştirdiğin an o da değişir.',
        'Your plan is built from these. Change one and the plan follows.',
      ),
      gorsel: 'assets/gokyuzu/ufuk-saha.webp',
      dilimler: [
        dilim(
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                HaftaCizimi(_dakikalar(p)),
                const SizedBox(height: 14),
                AnimatedSwitcher(
                  duration: Hareket.orta,
                  layoutBuilder: (c, eski) => Stack(
                    alignment: AlignmentDirectional.centerStart,
                    children: [...eski, ?c],
                  ),
                  child: Text(
                    context.sayi(_oldu ?? _haftaSozu(context, p)),
                    key: ValueKey(_oldu ?? ''),
                    style: yazi(16, k: 620, sat: 1.3),
                  ),
                ),
              ],
            ),
          ),
        ),
        dilim(
          Kart(
            dis: const EdgeInsets.fromLTRB(20, 20, 20, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  context.m('Haftada kaç gün antrenman?', 'Workouts a week?'),
                  style: baslik(20),
                ),
                const SizedBox(height: 12),
                Parcali(
                  genis: true,
                  secenekler: _siklik,
                  secili: _siklik.indexOf(p.weeklyWorkout),
                  sec: (i) => _uygula(
                    () => p.setOnboardingAnswers({'weeklyWorkout': _siklik[i]}),
                    kart: false,
                    sonuc: (p) => _haftaSozu(context, p),
                  ),
                ),
                const SizedBox(height: 24),
                Text(context.sayi(l.planPlaceTitle), style: baslik(20)),
                const SizedBox(height: 12),
                Parcali(
                  genis: true,
                  secenekler: [
                    context.m('Evde', 'At home'),
                    context.m('Salonda', 'At the gym'),
                  ],
                  secili: p.trainPlace == 'gym' ? 1 : 0,
                  sec: (i) {
                    Set<String> hepsi() => {
                      for (final g in [
                        ...p.weeklyPlan.days,
                        ...p.weeklyPlan.daysB,
                      ])
                        ...g.routineIds,
                    };
                    final once = hepsi();
                    _uygula(
                      () => p.setOnboardingAnswers({
                        'trainPlace': i == 1 ? 'gym' : 'home',
                      }),
                      kart: false,
                      sonuc: (p) {
                        final n = hepsi().difference(once).length;
                        return i == 1
                            ? context.m(
                                'Planına $n salon hareketi girdi',
                                '{0} gym moves joined your plan',
                                [n],
                              )
                            : context.m(
                                'Planına $n ev hareketi girdi',
                                '{0} home moves joined your plan',
                                [n],
                              );
                      },
                    );
                  },
                ),
                const SizedBox(height: 8),
                Text(
                  context.sayi(
                    p.trainPlace == 'gym' ? l.planPlaceGym : l.planPlaceHome,
                  ),
                  style: ince(14),
                ),
              ],
            ),
          ),
        ),
        dilim(
          BolumBasi(
            context.m(
              'Ne zamana kadar uzamak istiyorsun?',
              'By when do you want to have grown?',
            ),
            alt: context.m(
              'Programın $kProgramDays gün, on seviye',
              'Your program runs {0} days, ten levels',
              [kProgramDays],
            ),
          ),
        ),
        dilim(
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 0),
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final v in _sure)
                  Secenek(
                    switch (v) {
                      '365' => l.obGoalYear,
                      'open' => l.obGoalOpen,
                      _ => l.obGoalDaysN(int.parse(v)),
                    },
                    secili: v == sure || (v == 'open' && !_sure.contains(sure)),
                    dokun: () => _uygula(
                      () => p.setOnboardingAnswers({'goalDays': v}),
                      sonuc: (p) {
                        final s = currentProgramLevel(p.completedProgramDays);
                        return context.m(
                          'Programın $kProgramDays gün oldu, ${s + 1}. seviyedesin',
                          'Your program is now {0} days, you\'re on level {1}',
                          [kProgramDays, s + 1],
                        );
                      },
                    ),
                  ),
              ],
            ),
          ),
        ),
        if (pr != null) dilim(_gun(context, p, pr)),
      ],
    );
  }

  Widget _gun(BuildContext context, AppProvider p, UserProfile pr) {
    int dk(String s) {
      final t = UserProfile.parseTime(s) ?? (0, 0);
      return t.$1 * 60 + t.$2;
    }

    final yatis = dk(pr.bedtime);
    final kalkis =
        (yatis + (Calculations.dailySleepNeed(pr.age) * 60).round()) % 1440;
    return Kart(
      dis: const EdgeInsets.fromLTRB(20, 28, 20, 0),
      ic: EdgeInsets.zero,
      kirp: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          GunSeridi(
            yatis: yatis,
            kalkis: kalkis,
            antrenman: dk(pr.workoutTime),
            ogunler: [for (final m in pr.mealTimes) dk(m)],
          ),
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(18, 6, 14, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _SaatSatiri(
                  ad: context.m('Yatış', 'Bedtime'),
                  alt: context.m(
                    'Kalkış ${saatGoster(kalkis)}',
                    'Wake up {0}',
                    [saatGoster(kalkis)],
                  ),
                  saat: saatGosterMetin(pr.bedtime),
                  dokun: () => _saat(
                    baslik: context.m(
                      'Kaçta yatıyorsun?',
                      'When do you go to bed?',
                    ),
                    alt: context.m(
                      'Uyku hatırlatman bir saat önce gelir.',
                      'Your sleep reminder comes an hour before.',
                    ),
                    simdiki: pr.bedtime,
                    yaz: (x, v) => x.copyWith(bedtime: v),
                    tur: const {'sleep', 'routine'},
                    sonuc: (p) => context.m(
                      'Yatışın ${p.profile!.bedtime}, uyku hatırlatman ${hatirlatici(p, 'sleep')?.timeLabel}',
                      'Bedtime {0}, sleep reminder at {1}',
                      [
                        saatGosterMetin(p.profile!.bedtime),
                        hatirlatici(p, 'sleep')?.timeLabel,
                      ],
                    ),
                  ),
                ),
                _SaatSatiri(
                  ad: context.m('Antrenman', 'Workout'),
                  alt: context.m(
                    'Yarım saat önce haber veririz',
                    'We let you know half an hour before',
                  ),
                  saat: saatGosterMetin(pr.workoutTime),
                  cizgi: true,
                  dokun: () => _saat(
                    baslik: context.m(
                      'Kaçta çalışıyorsun?',
                      'When do you train?',
                    ),
                    alt: context.m(
                      'Antrenman hatırlatman yarım saat önce gelir.',
                      'Your workout reminder comes half an hour before.',
                    ),
                    simdiki: pr.workoutTime,
                    yaz: (x, v) => x.copyWith(workoutTime: v),
                    tur: const {'exercise'},
                    sonuc: (p) => context.m(
                      'Antrenmanın ${p.profile!.workoutTime}, hatırlatman ${hatirlatici(p, 'exercise')?.timeLabel}',
                      'Workout at {0}, reminder at {1}',
                      [
                        saatGosterMetin(p.profile!.workoutTime),
                        hatirlatici(p, 'exercise')?.timeLabel,
                      ],
                    ),
                  ),
                ),
                Container(
                  constraints: const BoxConstraints(minHeight: 64),
                  decoration: const BoxDecoration(
                    border: Border(top: BorderSide(color: Color(0x12FFECD6))),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          context.m('Günde kaç öğün?', 'Meals a day?'),
                          style: yazi(16, k: 560, sat: 1.2),
                        ),
                      ),
                      ArtiEksi(
                        deger: '${pr.mealTimes.length}',
                        en: 44,
                        azalt: pr.mealTimes.length > 2
                            ? () => _ogunler([...pr.mealTimes]..removeLast())
                            : null,
                        artir: pr.mealTimes.length < 6
                            ? () => _ogunler([
                                ...pr.mealTimes,
                                _yeniOgun(pr.mealTimes),
                              ])
                            : null,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 4),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final (i, m) in pr.mealTimes.indexed)
                      IkinciDugme(
                        saatGosterMetin(m),
                        punto: 16,
                        etiket:
                            '${AppLocalizations.of(context)!.obMealLabel('${i + 1}')} ${saatGosterMetin(m)}',
                        dokun: () async {
                          final v = await saatSor(
                            context,
                            baslik: context.m(
                              '${i + 1}. öğün kaçta?',
                              'When is meal {0}?',
                              [i + 1],
                            ),
                            dk: dk(m),
                          );
                          if (v == null || !mounted) return;
                          _ogunler([...pr.mealTimes]..[i] = saatYaz(v));
                        },
                      ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SaatSatiri extends StatelessWidget {
  final String ad, alt, saat;
  final VoidCallback dokun;
  final bool cizgi;
  const _SaatSatiri({
    required this.ad,
    required this.alt,
    required this.saat,
    required this.dokun,
    this.cizgi = false,
  });
  @override
  Widget build(BuildContext context) => Satir(
    ad: ad,
    alt: alt,
    cizgi: cizgi,
    enAz: 70,
    ok: true,
    dokun: dokun,
    son: Text(context.sayi(saat), style: dar(30)),
  );
}
