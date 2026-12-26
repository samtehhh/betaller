import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';

import '../providers/app_provider.dart';
import 'depo.dart';
import 'tema.dart';
import 'yollar.dart';

/// Ücretsiz ile Pro arasındaki sınır, tek yerde.
///
/// Ücretsiz: ölçüm ve çizgiler, yaşıtların arasındaki yer, tahmin, su ve
/// uyku kaydı, haftada bir antrenman. Gerisi Pro.
enum Ozellik {
  olcum,
  su,
  uyku,
  yasit,
  tahmin,
  antrenman,
  hareketIsareti,
  program,
  beslenme,
  hiz,
  aralik,
  durus,
  fotografKarsilastir,
  haftalikRapor,
  aileRaporu,
  skorAyrintisi,
  makale,
  kendiRutinin,
  saglik,
  hatirlatma,
}

const _ucretsiz = {
  Ozellik.olcum,
  Ozellik.su,
  Ozellik.uyku,
  Ozellik.yasit,
  Ozellik.tahmin,
  Ozellik.hareketIsareti,
};

/// Kapı açık mı. Çizerken kilit göstermek için kullanılır.
bool acikMi(BuildContext context, Ozellik o, {bool dinle = true}) {
  final p = dinle ? context.watch<AppProvider>() : context.read<AppProvider>();
  if (p.isPremium || _ucretsiz.contains(o)) return true;
  if (o == Ozellik.antrenman) return Depo.i.haftalikAntrenmanDurur;
  return false;
}

/// Eylemden önce: açıksa true, değilse Pro sayfasını nedeniyle açar.
bool kapidanGec(BuildContext context, Ozellik o) {
  if (acikMi(context, o, dinle: false)) return true;
  proAc(context, neden: kilitNedeni(context, o), kaynak: 'ozellik_${o.name}');
  return false;
}

/// Pro sayfasının başında yazan tek cümle.
String kilitNedeni(BuildContext c, Ozellik o) => switch (o) {
  Ozellik.antrenman => c.m(
    'Bu haftanın ücretsiz antrenmanı bitti. Pro\'da her gün yenisi var.',
    'This week\'s free workout is done. Pro has a new one every day.',
  ),
  Ozellik.program => c.m(
    'Günlük program Pro\'da.',
    'The daily program is part of Pro.',
  ),
  Ozellik.beslenme => c.m(
    'Yaşına göre yemek planı Pro\'da.',
    'The meal plan for your age is part of Pro.',
  ),
  Ozellik.hiz => c.m(
    'Büyüme hızın Pro\'da.',
    'Your growth speed is part of Pro.',
  ),
  Ozellik.aralik => c.m(
    'Her ölçümde daralan aralık Pro\'da.',
    'The range that narrows with every reading is part of Pro.',
  ),
  Ozellik.durus => c.m(
    'Duruş kontrolü Pro\'da.',
    'The posture check is part of Pro.',
  ),
  Ozellik.fotografKarsilastir => c.m(
    'Fotoğrafları yan yana koymak Pro\'da.',
    'Side by side photos are part of Pro.',
  ),
  Ozellik.haftalikRapor => c.m(
    'Haftalık rapor Pro\'da.',
    'The weekly report is part of Pro.',
  ),
  Ozellik.aileRaporu => c.m(
    'Ailene göndereceğin rapor Pro\'da.',
    'The report for your family is part of Pro.',
  ),
  Ozellik.skorAyrintisi => c.m(
    'Puanının ayrıntısı Pro\'da.',
    'The details of your score are part of Pro.',
  ),
  Ozellik.makale => c.m(
    'Bütün yazılar Pro\'da.',
    'All articles are part of Pro.',
  ),
  Ozellik.kendiRutinin => c.m(
    'Kendi hareketlerini eklemek Pro\'da.',
    'Adding your own moves is part of Pro.',
  ),
  Ozellik.saglik => c.m(
    'Kafein, stres ve günlük kaydı Pro\'da.',
    'Caffeine, stress and journal logs are part of Pro.',
  ),
  Ozellik.hatirlatma => c.m(
    'Gününe göre gelen hatırlatmalar Pro\'da.',
    'Reminders built around your day are part of Pro.',
  ),
  _ => c.m('Bu bölüm Pro\'da.', 'This part belongs to Pro.'),
};
