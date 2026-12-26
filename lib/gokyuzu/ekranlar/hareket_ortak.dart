import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';
import '../../models/routine.dart';
import '../../utils/daily_targets.dart';
import '../../utils/localized_data.dart';
import '../../widgets/exercise_media.dart';
import '../../widgets/plan_widgets.dart' show moveTitle;
import '../tema.dart';
import 'fotolar.dart';

// Hareket ayrıntısı ile kitaplığın ortak bilgisi: kapak, kadraj, ad, doz.

enum KapakTuru { video, ikiKare, foto, yok }

KapakTuru kapakTuru(String id) => ExerciseMedia.hasClip(id)
    ? KapakTuru.video
    : ExerciseMedia.hasStills(id)
    ? KapakTuru.ikiKare
    : kHareketFoto.containsKey(id)
    ? KapakTuru.foto
    : KapakTuru.yok;

/// Hareketin durağan kapak dosyası; görseli yoksa null.
String? kapakYolu(String id, {int kare = 2}) => switch (kapakTuru(id)) {
  KapakTuru.video => ExerciseMedia.posterFor(id),
  KapakTuru.ikiKare => ExerciseMedia.stillFor(id, kare),
  KapakTuru.foto => hareketFoto(id),
  KapakTuru.yok => null,
};

/// Dikey kapakta (540×960) kişinin ortası, yukarıdan oran. Baş ve eller
/// kadrajda kalsın diye her kapak buna göre kırpılır.
const _odakY = <String, double>{
  'bar_hanging': .68,
  'calf_pulses': .62,
  'calf_raise': .52,
  'cat_cow': .72,
  'cobra_stretch': .50,
  'dead_hang_active': .36,
  'deadlift_stretch': .55,
  'downward_dog': .54,
  'evening_yoga': .54,
  'glute_bridge': .46,
  'hiit_workout': .70,
  'hip_flexor_stretch': .60,
  'jumping': .40,
  'knee_circles': .62,
  'morning_stretch': .54,
  'neck_stretches': .60,
  'overhead_press': .40,
  'pilates_core': .62,
  'plank': .62,
  'posture_check': .52,
  'pre_sleep_routine': .24,
  'shoulder_rolls': .50,
  'skipping_rope': .42,
  'sprint_intervals': .58,
  'squats': .62,
  'swimming_basketball': .50,
  'toe_touch': .68,
  'upward_salute': .46,
};

/// Yatay iki karede (3:2) kişinin ortası, soldan oran.
const _odakX = <String, double>{
  'broad_jumps': .46,
  'childs_pose': .54,
  'dumbbell_deadlift': .56,
  'dumbbell_row': .54,
  'farmer_carry': .55,
  'lunges': .32,
  'pull_ups': .45,
  'scapular_pull': .5,
  'seated_forward_fold': .46,
  'side_plank': .46,
  'single_leg_hops': .32,
  'spinal_twist': .46,
  'step_ups': .44,
  'tuck_jumps': .46,
};

/// [en]×[boy] kutuya sığdırılan resmin, kişiyi ortalayan hizası.
Alignment kapakHiza(String id, double en, double boy) {
  final video = kapakTuru(id) == KapakTuru.video;
  final oran = video ? 540 / 960 : 850 / 567;
  final kutu = en / boy;
  double hiza(double odak, double gorunen) {
    if (gorunen >= .999) return 0;
    final bas = (odak - gorunen / 2).clamp(0.0, 1 - gorunen);
    return 2 * bas / (1 - gorunen) - 1;
  }

  return kutu > oran
      ? Alignment(0, hiza(video ? (_odakY[id] ?? .5) : .5, oran / kutu))
      : Alignment(
          hiza(
            video ? .5 : (_odakX[id] ?? kHareketFoto[id] ?? .5),
            kutu / oran,
          ),
          0,
        );
}

/// Hareketin durağan kapağı; kutunun ölçüsüne göre çözülür.
class HareketKapagi extends StatelessWidget {
  final String id;

  /// İki kareli harekette hangisi (1 ya da 2).
  final int kare;
  const HareketKapagi(this.id, {super.key, this.kare = 2});

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, c) {
      final en = c.maxWidth, boy = c.maxHeight;
      final o = MediaQuery.devicePixelRatioOf(context);
      final video = kapakTuru(id) == KapakTuru.video;
      final oran = video ? 540 / 960 : 850 / 567;
      final gen = en / boy > oran ? en : boy * oran;
      return Image.asset(
        kapakYolu(id, kare: kare)!,
        width: en,
        height: boy,
        fit: BoxFit.cover,
        alignment: kapakHiza(id, en, boy),
        cacheWidth: (gen * o).ceil().clamp(1, switch (kapakTuru(id)) {
          KapakTuru.video => 540,
          KapakTuru.foto => 1100,
          _ => 850,
        }),
        gaplessPlayback: true,
        excludeFromSemantics: true,
      );
    },
  );
}

/// Kapağı olmayan hareketin ve alışkanlığın arkasındaki fotoğraf.
String yedekGorsel(Routine r) => switch (r.category) {
  'nutrition' => 'assets/gokyuzu/ufuk-sahan.webp',
  'sleep' => 'assets/gokyuzu/gok-gece.webp',
  'posture' => 'assets/gokyuzu/levha-sabah.webp',
  _ => 'assets/gokyuzu/levha-ikindi.webp',
};

bool kendiHareketi(String id) => id.startsWith('custom_');

String hareketAdi(AppLocalizations l, Routine r) =>
    kendiHareketi(r.id) ? r.title : moveTitle(l, r.id);

/// Kısa anlatım. Sondaki sabit "3 set x 15 saniye" cümlesi atılır: doz
/// seviyeye göre değişir ve kendi yerinde yazar.
String hareketAnlati(AppLocalizations l, Routine r) => kendiHareketi(r.id)
    ? r.description
    : (localizedRoutine(l, r.id)['description'] ?? '').replaceFirst(
        RegExp(r'\s*\d+\s*sets?\s*[x×][^.]*\.?\s*$', caseSensitive: false),
        '',
      );

/// "3×20 sn", "3×12", "10 dk"
String dozKisa(BuildContext c, MoveDose d) => switch (d.kind) {
  DoseKind.reps => c.sayi('${d.sets}×${d.amount}'),
  DoseKind.hold ||
  DoseKind.timed => c.sayi('${d.sets}×${d.amount}\u00A0${c.m('sn', 's')}'),
  DoseKind.session => '${d.amount}\u00A0${c.m('dk', 'min')}',
};

String zorlukAdi(AppLocalizations l, String z) => switch (z) {
  'intermediate' => l.difficultyIntermediate,
  'advanced' => l.difficultyAdvanced,
  _ => l.difficultyBeginner,
};

/// Kaydırınca beliren üst şerit: geri düğmesinin ve saatin altı kapanır,
/// sayfanın adı görünür. [bas] adın geçmeye başladığı kaydırma.
class UstPerde extends StatelessWidget {
  final String ad;
  final ValueNotifier<double> y;
  final double bas;
  const UstPerde({super.key, required this.ad, required this.y, this.bas = 60});

  @override
  Widget build(BuildContext context) {
    final ust = MediaQuery.viewPaddingOf(context).top;
    return Positioned(
      left: 0,
      right: 0,
      top: 0,
      child: IgnorePointer(
        child: ValueListenableBuilder<double>(
          valueListenable: y,
          builder: (_, v, cocuk) {
            final g = yumusak(v, bas - 60, bas);
            return g <= 0
                ? const SizedBox()
                : Opacity(opacity: g, child: cocuk);
          },
          child: Container(
            height: ust + 62,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Renk.zemin, Renk.zemin, Color(0x000F131A)],
                stops: [0, .84, 1],
              ),
            ),
            padding: EdgeInsets.fromLTRB(68, ust + 4, 68, 14),
            alignment: Alignment.center,
            child: Text(
              context.sayi(ad),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: baslik(19),
            ),
          ),
        ),
      ),
    );
  }
}
