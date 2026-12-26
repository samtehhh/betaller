import 'package:flutter/material.dart';

import '../../models/onboarding_answers.dart';
import '../../l10n/app_localizations.dart';
import 'durum.dart';
import 'ortak.dart';
import 'sayfa_neden_bildirim.dart';
import 'sayfa_neden_gun.dart';
import 'sayfa_neden_plan.dart';
import 'sayfa_neden_puan.dart';
import 'sayfa_neden_simge.dart';

/// Neden, denenen uygulamalar, engeller, ilk iş, sana özel plan, bugünden bir
/// gün, puan, hatırlatmalar.
Widget nedenSayfasi(Soru s, BaslangicDurum d) => switch (s) {
  Soru.whyTaller => _Neden(d),
  Soru.triedApps => _Denenen(d),
  Soru.blockers => _Engel(d),
  Soru.firstWhenTaller => _IlkIs(d),
  Soru.dayPreview => GunSayfasi(d),
  Soru.builtForYou => PlanSayfasi(d),
  Soru.rate => PuanSayfasi(d),
  _ => BildirimSayfasi(d),
};

String nedenAdi(AppLocalizations l, String id) => switch (id) {
  'confidence' => l.obWhyConfidence,
  'impression' => l.obWhyImpression,
  'sports' => l.obWhySports,
  'clothes' => l.obWhyClothes,
  'photos' => l.obWhyPhotos,
  _ => l.obWhyPotential,
};

String engelAdi(AppLocalizations l, String id) => switch (id) {
  'forget' => l.obBlockForget,
  'time' => l.obBlockTime,
  'exercises' => l.obBlockExercises,
  'motivation' => l.obBlockMotivation,
  'bedtime' => l.obBlockBedtime,
  _ => l.obBlockMeals,
};

/// Uygulamanın o engele karşılığı.
String engelCozumu(AppLocalizations l, String id) => switch (id) {
  'forget' => l.obFixForget,
  'time' => l.obFixTime,
  'exercises' => l.obFixExercises,
  'motivation' => l.obFixMotivation,
  'bedtime' => l.obFixBedtime,
  _ => l.obFixMeals,
};

String ilkIsAdi(AppLocalizations l, String id) => switch (id) {
  'wardrobe' => l.obFirstWardrobe,
  'muscle' => l.obFirstMuscle,
  'photos' => l.obFirstPhotos,
  'team' => l.obFirstTeam,
  _ => l.obFirstFeelGood,
};

/// Başlık, simgeli cevaplar ve BeTaller'ın karşılığı.
class _Liste extends StatelessWidget {
  final String ad, alt;
  final List<String> kimlikler;
  final String Function(String id) yaz;
  final bool Function(String id) secili;
  final ValueChanged<String> sec;
  final String? karsilik;
  const _Liste({
    required this.ad,
    required this.alt,
    required this.kimlikler,
    required this.yaz,
    required this.secili,
    required this.sec,
    required this.karsilik,
  });

  @override
  Widget build(BuildContext context) => SoruSayfasi(
    baslik_: ad,
    alt: alt,
    child: Column(
      children: [
        SecenekListesi(
          secenekler: [
            for (final id in kimlikler)
              (
                id: id,
                ad: yaz(id),
                alt: null,
                simge: (renk) => nedenSimgesi(id, renk: renk),
              ),
          ],
          secili: secili,
          sec: sec,
        ),
        Karsilik(karsilik),
      ],
    ),
  );
}

class _Neden extends StatelessWidget {
  final BaslangicDurum d;
  const _Neden(this.d);
  @override
  Widget build(BuildContext context) {
    final l = d.l;
    return _Liste(
      ad: l.obWhyTitle,
      alt: l.obWhySubtitle,
      kimlikler: OnboardingIds.whyTaller,
      yaz: (id) => nedenAdi(l, id),
      secili: d.nedenler.contains,
      sec: d.nedenSec,
      karsilik: switch (d.sonNeden) {
        null => null,
        'confidence' => l.obReplyWhyConfidence,
        'impression' => l.obReplyWhyImpression,
        'sports' => l.obReplyWhySports,
        'clothes' => l.obReplyWhyClothes,
        'photos' => l.obReplyWhyPhotos,
        _ => l.obReplyWhyPotential,
      },
    );
  }
}

class _Denenen extends StatelessWidget {
  final BaslangicDurum d;
  const _Denenen(this.d);
  @override
  Widget build(BuildContext context) {
    final l = d.l;
    return _Liste(
      ad: l.obTriedTitle,
      alt: l.obTriedSubtitle,
      kimlikler: OnboardingIds.triedApps,
      yaz: (id) => switch (id) {
        'stopped' => l.obTriedStopped,
        'still' => l.obTriedStill,
        _ => l.obTriedFirst,
      },
      secili: (id) => d.denenen == id,
      sec: d.denenenSec,
      karsilik: switch (d.denenen) {
        '' => null,
        'stopped' => l.obReplyTriedStopped,
        'still' => l.obReplyTriedStill,
        _ => l.obReplyTriedFirst,
      },
    );
  }
}

class _Engel extends StatelessWidget {
  final BaslangicDurum d;
  const _Engel(this.d);
  @override
  Widget build(BuildContext context) {
    final l = d.l, son = d.sonEngel;
    return _Liste(
      ad: l.obBlockTitle,
      alt: l.obBlockSubtitle,
      kimlikler: OnboardingIds.blockers,
      yaz: (id) => engelAdi(l, id),
      secili: d.engeller.contains,
      sec: d.engelSec,
      karsilik: son == null ? null : engelCozumu(l, son),
    );
  }
}

class _IlkIs extends StatelessWidget {
  final BaslangicDurum d;
  const _IlkIs(this.d);
  @override
  Widget build(BuildContext context) {
    final l = d.l;
    return _Liste(
      ad: l.obFirstTitle,
      alt: l.obFirstSubtitle,
      kimlikler: OnboardingIds.firstWhenTaller,
      yaz: (id) => ilkIsAdi(l, id),
      secili: (id) => d.ilkIs == id,
      sec: d.ilkIsSec,
      karsilik: switch (d.ilkIs) {
        '' => null,
        'wardrobe' => l.obReplyFirstWardrobe,
        'muscle' => l.obReplyFirstMuscle,
        'photos' => l.obReplyFirstPhotos,
        'team' => l.obReplyFirstTeam,
        _ => l.obReplyFirstFeelGood,
      },
    );
  }
}
