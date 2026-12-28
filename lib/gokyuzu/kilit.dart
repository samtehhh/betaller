import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';

import '../providers/app_provider.dart';
import 'gun.dart';
import 'tema.dart';
import 'yollar.dart';

/// Ücretsiz ile Pro arasındaki sınır, tek yerde.
///
/// Ücretsiz: ölçüm ve çizgiler, yaşıtların arasındaki yer, tahmin, su ve
/// uyku kaydı, alışkanlıkların tikleri. Antrenmanlar, hareket sayfaları ve
/// günün öğünleri ilk 24 saat açık ([AppProvider.inFreeDay]). Gerisi Pro.
enum Ozellik {
  olcum,
  su,
  uyku,
  yasit,
  tahmin,
  antrenman,
  aliskanlikIsareti,
  program,
  bugunOgun,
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
  Ozellik.aliskanlikIsareti,
};

/// Kapı açık mı. Çizerken kilit göstermek için kullanılır.
bool acikMi(BuildContext context, Ozellik o, {bool dinle = true}) {
  final p = dinle ? context.watch<AppProvider>() : context.read<AppProvider>();
  if (p.isPremium || _ucretsiz.contains(o)) return true;
  if (o == Ozellik.antrenman || o == Ozellik.bugunOgun) return p.inFreeDay;
  return false;
}

/// Ücretsiz gün sürerken ne zaman biteceği; Pro'da ve gün bitince null.
String? ucretsizGunYazi(BuildContext c) {
  final p = c.watch<AppProvider>();
  final son = p.freeDayEnd;
  if (p.isPremium || son == null || !p.inFreeDay) return null;
  final s = saatteYaz(c, son.hour * 60 + son.minute);
  return son.day == DateTime.now().day
      ? c.m(
          'Ücretsiz günün bugün $s bitiyor. Sonrasında antrenmanlar ve öğünler Pro\'da.',
          'Your free day ends today {0}. After that, workouts and meals are part of Pro.',
          [s],
        )
      : c.m(
          'Ücretsiz günün yarın $s bitiyor. Sonrasında antrenmanlar ve öğünler Pro\'da.',
          'Your free day ends tomorrow {0}. After that, workouts and meals are part of Pro.',
          [s],
        );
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
    'Antrenmanlar Pro\'da. Her gün yenisi var.',
    'Workouts are part of Pro. There is a new one every day.',
  ),
  Ozellik.program => c.m(
    'Günlük program Pro\'da.',
    'The daily program is part of Pro.',
  ),
  Ozellik.beslenme || Ozellik.bugunOgun => c.m(
    'Yaşına göre yemek planı Pro\'da.',
    'The meal plan for your age is part of Pro.',
  ),
  Ozellik.hiz => c.m(
    'Büyüme hızın Pro\'da.',
    'Your growth speed is part of Pro.',
  ),
  Ozellik.aralik => c.m(
    'Ay ay daralan aralık Pro\'da.',
    'The range that narrows month by month is part of Pro.',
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
