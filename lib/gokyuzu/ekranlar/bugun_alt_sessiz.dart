import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../l10n/app_localizations.dart';
import '../../models/reminder.dart';
import '../../providers/app_provider.dart';
import '../../services/notification_service.dart';
import '../../utils/education_data.dart';
import '../../utils/localized_data.dart';
import '../eylem.dart';
import '../gun.dart';
import '../parcalar.dart';
import '../tema.dart';
import '../yollar.dart';
import 'bugun_alt_cizim.dart';

/// Sayfanın sonu: sıradaki yazı, günün ipucu, sıradaki hatırlatma.
class SessizSatirlar extends StatelessWidget {
  const SessizSatirlar({super.key});

  static int get _gun =>
      DateTime.now().difference(DateTime(DateTime.now().year)).inDays;

  static String _hatirlaticiAdi(AppLocalizations l, Reminder r) =>
      switch (r.category) {
        'exercise' => l.reminderExercise,
        'nutrition' => l.reminderNutrition,
        'water' => l.reminderWater,
        'posture' => l.reminderPosture,
        'routine' => l.reminderRoutine,
        'sleep' => l.reminderSleep,
        'measurement' => l.reminderMeasurement,
        _ => r.label.isEmpty ? l.reminderCustom : r.label,
      };

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final p = context.watch<AppProvider>();
    final kazanc = p.prediction?.lifestyleGain ?? 0;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _YaziKarti(_gun),
        Padding(
          padding: const EdgeInsets.fromLTRB(Olcu.kenar, 26, Olcu.kenar, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.sayi(localizedTip(l, _gun)),
                style: yazi(18, k: 560, sat: 1.36),
              ),
              const SizedBox(height: 6),
              Text(context.m('Günün ipucu', 'Tip of the day'), style: ince(14)),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: Olcu.kenar),
          child: ValueListenableBuilder<bool>(
            valueListenable: bildirimAcik,
            builder: (context, acik, _) {
              // Pro değilken günlük hatırlatmalar gönderilmez; sıradaki diye
              // gösterilmez.
              final sira = !acik
                  ? null
                  : nextReminder([
                      for (final r in p.reminders)
                        if (p.isPremium ||
                            !NotificationService.kEverydayCategories.contains(
                              r.category,
                            ))
                          r,
                    ]);
              final n = DateTime.now();
              final bugun =
                  sira != null &&
                  sira.at.day == n.day &&
                  sira.at.difference(n).inHours < 24;
              final yarin =
                  sira != null &&
                  sira.at.day == DateTime(n.year, n.month, n.day + 1).day;
              return Satir(
                bas: Simge(
                  Cizim.zil,
                  boy: 22,
                  renk: sira == null ? Renk.sonuk : Renk.kemik,
                ),
                ad: sira == null
                    ? context.m('Bildirimler kapalı', 'Notifications are off')
                    : _hatirlaticiAdi(l, sira.reminder),
                alt: sira == null
                    ? context.m(
                        'Açarsan vakti gelince haber veririz',
                        'Turn them on and we tell you when it is time',
                      )
                    : bugun
                    ? context.m('Sıradaki, bugün', 'Up next, today')
                    : yarin
                    ? context.m('Sıradaki, yarın', 'Up next, tomorrow')
                    : context.m(
                        'Sıradaki, ${haftaGunu(context, sira.at.weekday).toLowerCase()} günü',
                        'Up next, on {0}',
                        [haftaGunu(context, sira.at.weekday)],
                      ),
                cizgi: true,
                son: sira == null
                    ? null
                    : Text(sira.reminder.timeLabel, style: dar(26)),
                ok: true,
                dokun: () async {
                  await bildirimAc(context);
                  await bildirimDurumuOku();
                },
              );
            },
          ),
        ),
        if (kazanc >= .05)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: Olcu.kenar),
            child: Satir(
              bas: const Simge(Cizim.boyum, boy: 22),
              ad: l.hkHabits(bagla(p.formatHeightAmount(kazanc))),
              cizgi: true,
              ok: true,
              dokun: () => sekmeyeGit(context, 2, plan: 0),
            ),
          ),
      ],
    );
  }
}

/// Okuma dakikası; eski ekranla aynı hesap (dakikada 200 kelime).
int okumaDakikasi(Map<String, dynamic> y) {
  var n = 0;
  for (final b in (y['sections'] as List? ?? const [])) {
    for (final k in ['header', 'body']) {
      n += '${(b as Map)[k] ?? ''}'.split(RegExp(r'\s+')).length;
    }
  }
  return (n / 200).ceil().clamp(1, 60);
}

/// Sıradaki yazı: konusuna göre bir fotoğrafın üstünde başlığı.
class _YaziKarti extends StatelessWidget {
  final int gun;
  const _YaziKarti(this.gun);

  static String _resim(String konu) => switch (konu) {
    'nutrition' => 'ufuk-yemek',
    'exercise' => 'ufuk-pota',
    'myths' => 'ufuk-ag',
    'sleep' => 'ufuk-altin',
    _ => 'ufuk-saha',
  };

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final yazilar = getEducationArticles(context.dilKodu);
    if (yazilar.isEmpty) return const SizedBox.shrink();
    final y = yazilar[gun % yazilar.length];
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        Olcu.kenar,
        Olcu.kartArasi,
        Olcu.kenar,
        0,
      ),
      child: Basilir(
        dokun: () => okumaAc(context),
        etiket: '${y['title']}',
        child: CustomPaint(
          foregroundPainter: const YuzeyBoya(
            renkler: [Color(0x00000000), Color(0x00000000)],
            duraklar: null,
            isik: .3,
            golge: 0,
            altKoyu: .3,
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(Olcu.kartKose),
            child: SizedBox(
              height: 196,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(
                    'assets/gokyuzu/${_resim('${y['category']}')}.webp',
                    fit: BoxFit.cover,
                    alignment: const Alignment(0, -.1),
                    cacheWidth: 1000,
                    excludeFromSemantics: true,
                  ),
                  const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Color(0x000F131A),
                          Color(0x660F131A),
                          Color(0xF00F131A),
                        ],
                        stops: [.2, .5, 1],
                      ),
                    ),
                  ),
                  Positioned(
                    left: 18,
                    right: 18,
                    bottom: 16,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          context.sayi('${y['title']}'),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: baslik(23),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          context.m(
                            'Bugünün yazısı, ${l.readTimeMinutes(okumaDakikasi(y))}',
                            'Today\'s article, {0}',
                            [l.readTimeMinutes(okumaDakikasi(y))],
                          ),
                          style: ince(15, const Color(0xFFD2CDC4)),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
