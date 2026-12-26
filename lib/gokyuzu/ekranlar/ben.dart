import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../l10n/app_localizations.dart';
import '../../models/reminder.dart';
import '../../models/user_profile.dart';
import '../../providers/app_provider.dart';
import '../../utils/num_format.dart';
import '../../utils/app_languages.dart';
import '../../utils/dev_tools.dart';
import '../../utils/education_data.dart';
import '../../utils/localized_data.dart';
import '../../utils/saat.dart';
import '../../widgets/exercise_media.dart';
import '../eylem.dart';
import '../gun.dart';
import '../parcalar.dart';
import '../tema.dart';
import '../yollar.dart';
import 'ayar_deneme.dart';
import 'basarim.dart';
import 'basarim_levha.dart';
import 'ben_aile.dart';
import 'ben_seviye.dart';
import 'ben_yazi.dart';
import 'bildirim.dart';
import 'bildirim_duzenle.dart';

/// Ben: kişi ve ailesi, seviyesi, rozetleri; altında kendi ayarlarının
/// kapıları, her biri içinden bir parçayla.
class BenSayfa extends StatefulWidget {
  const BenSayfa({super.key});
  @override
  State<BenSayfa> createState() => _BenSayfaState();
}

class _BenSayfaState extends State<BenSayfa> {
  late final AileTaslak _aile = AileTaslak(context.read<AppProvider>(), () {
    if (mounted) unawaited(hatirlaticilariKur(context));
  });

  @override
  void dispose() {
    _aile.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = context.watch<AppProvider>();
    final pr = p.profile;
    return AltSayfa(
      ad: adOku(pr) ?? context.m('Ben', 'Me'),
      alt: pr == null ? null : yasYaz(context, pr),
      geriVar: false,
      sekmeli: true,
      sag: YuvarlakDugme(
        Cizim.ayar,
        etiket: context.m('Ayarlar', 'Settings'),
        dokun: () => ayarAc(context),
      ),
      ufukAlti: pr == null ? null : AileCizimi(_aile),
      dilimler: [
        if (kDevTools) dilim(const GiristenBaslatKarti()),
        if (pr != null) dilim(AileKarti(_aile)),
        dilim(const _OlcumSaati()),
        dilim(const SeviyeBolumu()),
        dilim(const SeriKarti()),
        dilim(const _RozetSeridi()),
        dilim(p.isPremium ? const _ProAcik() : const _ProKarti()),
        dilim(const _Girisler()),
      ],
    );
  }
}

/// Kullanıcının verdiği ad; hiç verilmediyse null.
String? adOku(UserProfile? p) {
  final n = p?.name.trim() ?? '';
  return n.isEmpty || n == 'User' ? null : n;
}

/// "15 yaş 4 ay"; 21'den sonra yalnız yaş.
String yasYaz(BuildContext c, UserProfile p) {
  final d = DateTime.tryParse(p.birthDate);
  final y = p.age;
  if (d == null || y >= 21) return c.m('$y yaşında', '{0} years old', [y]);
  final n = DateTime.now();
  var ay = (n.month - d.month) % 12;
  if (n.day < d.day) ay = (ay - 1) % 12;
  if (ay == 0) return c.m('$y yaşında', '{0} years old', [y]);
  return c.m(
    '$y yaş $ay ay',
    ay == 1 ? '{0} years, 1 month' : '{0} years, {1} months',
    [y, ay],
  );
}

/// Haftalık ölçüm hatırlatmasının günü ve saati, yerinde değişir.
class _OlcumSaati extends StatefulWidget {
  const _OlcumSaati();
  @override
  State<_OlcumSaati> createState() => _OlcumSaatiState();
}

class _OlcumSaatiState extends State<_OlcumSaati> {
  /// Basılı tutarken ekrandaki saat; parmak durunca kaydedilir.
  int? _dk;
  Timer? _t;

  @override
  void dispose() {
    _t?.cancel();
    super.dispose();
  }

  void _adim(Reminder r, int d) {
    final v = _dk ?? r.hour * 60 + r.minute;
    setState(() => _dk = (v + d + 1440) % 1440);
    _t?.cancel();
    _t = Timer(const Duration(milliseconds: 450), () {
      if (!mounted) return;
      final y = _dk!;
      unawaited(
        hatirlatmaYaz(context, r.copyWith(hour: y ~/ 60, minute: y % 60)),
      );
      setState(() => _dk = null);
    });
  }

  @override
  Widget build(BuildContext context) {
    final p = context.watch<AppProvider>();
    final r = hatirlatici(p, 'measurement');
    if (r == null) return const SizedBox.shrink();
    return ValueListenableBuilder<bool>(
      valueListenable: bildirimAcik,
      builder: (context, _, _) {
        final kurulu = hatirlaticiKurulu(p, 'measurement');
        return Kart(
          ic: const EdgeInsets.fromLTRB(18, 10, 18, 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      context.m('Ölçüm saatin', 'Your measuring time'),
                      style: baslik(22),
                    ),
                  ),
                  Anahtar(
                    acik: kurulu,
                    etiket: context.m(
                      'Ölçüm hatırlatması',
                      'Measuring reminder',
                    ),
                    degis: (v) => unawaited(
                      hatirlaticiDegistir(context, 'measurement', ac: v),
                    ),
                  ),
                ],
              ),
              Text(
                context.m(
                  'Sabah kalkar kalkmaz ölçersen sonuçlar birbirini tutar.',
                  'Measure right after waking up so your readings match.',
                ),
                style: ince(),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: Basilir(
                      gomul: 1,
                      dokun: () => hatirlatmaDuzenle(context, r),
                      child: SizedBox(
                        height: 48,
                        child: Align(
                          alignment: AlignmentDirectional.centerStart,
                          child: Text(
                            context.sayi(hatirlatmaGunleri(context, r)),
                            maxLines: 2,
                            style: yazi(16, k: 560, sat: 1.2),
                          ),
                        ),
                      ),
                    ),
                  ),
                  ArtiEksi(
                    deger: saatGoster(_dk ?? r.hour * 60 + r.minute),
                    en: 88,
                    yaz: () => hatirlatmaDuzenle(context, r),
                    azalt: () => _adim(r, -5),
                    artir: () => _adim(r, 5),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

/// Son kazanılan levhalar ve ucunda sıradaki, çıplak çelik hâliyle.
class _RozetSeridi extends StatelessWidget {
  const _RozetSeridi();

  @override
  Widget build(BuildContext context) {
    final p = context.watch<AppProvider>();
    final l = rozetleriOku(p);
    final son = sonKazanilanlar(l).take(6).toList();
    final sirada = siradakiRozet(l);
    final ceviri = AppLocalizations.of(context)!;
    final hepsi = [...son, ?sirada];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        BolumBasi(
          context.m('Rozetlerin', 'Your badges'),
          alt: sirada == null
              ? context.m('On altısı da sende', 'You have all sixteen')
              : context.m(
                  '${l.length} rozetin ${p.earnedAchievementCount} tanesi sende',
                  'You have {0} of {1}',
                  [p.earnedAchievementCount, l.length],
                ),
          eylem: context.m('Hepsi', 'See all'),
          dokun: () => basarimAc(context),
        ),
        SizedBox(
          height: 148,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.fromLTRB(Olcu.kenar, 16, Olcu.kenar, 0),
            itemCount: hepsi.length,
            separatorBuilder: (_, _) => const SizedBox(width: 14),
            itemBuilder: (context, i) {
              final r = hepsi[i];
              return Basilir(
                etiket: localizedAchievement(ceviri, r.id)['title'],
                dokun: () => rozetAc(context, r),
                child: SizedBox(
                  width: 88,
                  child: Column(
                    children: [
                      Hero(tag: 'rozet_${r.id}', child: RozetLevha(r, boy: 88)),
                      const SizedBox(height: 9),
                      SiganYazi(
                        r.kazanildi
                            ? localizedAchievement(ceviri, r.id)['title'] ?? ''
                            : rozetKalan(context, r),
                        yazi(
                          13,
                          k: 600,
                          sat: 1.18,
                          renk: r.kazanildi ? Renk.kemik : Renk.ikinci,
                        ),
                        hiza: TextAlign.center,
                        olcek: TextScaler.noScaling,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

/// Pro kapalıyken: programın bugünkü gününün gerçek hareketleri.
class _ProKarti extends StatelessWidget {
  const _ProKarti();

  @override
  Widget build(BuildContext context) {
    final p = context.watch<AppProvider>();
    final gun = p.weeklyPlan.programDay(p.currentProgramDay);
    final kapak = [
      for (final m in gun.moves)
        if (ExerciseMedia.hasClip(m.routineId)) m.routineId,
    ].take(4).toList();
    return Kart(
      dis: const EdgeInsets.fromLTRB(20, 24, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('BeTaller Pro', style: baslik(26)),
          const SizedBox(height: 5),
          Text(
            context.m(
              'Programının ${p.currentProgramDay + 1}. günü seni bekliyor: ${gun.moves.length}\u00A0hareket, ${gun.minutes}\u00A0dk',
              'Day {0} of your program is waiting: {1}\u00A0moves, {2}\u00A0min',
              [p.currentProgramDay + 1, gun.moves.length, gun.minutes],
            ),
            style: ince(16),
          ),
          if (kapak.isNotEmpty) ...[
            const SizedBox(height: 16),
            Row(
              children: [
                for (final (i, id) in kapak.indexed) ...[
                  if (i > 0) const SizedBox(width: 8),
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(Olcu.kucukKose),
                      child: Image.asset(
                        ExerciseMedia.posterFor(id),
                        height: 96,
                        cacheWidth: 260,
                        fit: BoxFit.cover,
                        alignment: const Alignment(0, -.1),
                        excludeFromSemantics: true,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ],
          const SizedBox(height: 16),
          AnaDugme(
            context.m('Pro\'yu gör', 'See Pro'),
            yuk: 52,
            dokun: () => proAc(context, kaynak: 'ben'),
          ),
        ],
      ),
    );
  }
}

class _ProAcik extends StatelessWidget {
  const _ProAcik();
  @override
  Widget build(BuildContext context) {
    final p = context.watch<AppProvider>();
    final bitti = p.completedProgramDays.length;
    return Kart(
      dis: const EdgeInsets.fromLTRB(20, 24, 20, 0),
      ic: const EdgeInsetsDirectional.fromSTEB(18, 14, 14, 14),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.m('BeTaller Pro açık', 'BeTaller Pro is on'),
                  style: baslik(21),
                ),
                const SizedBox(height: 3),
                Text(
                  bitti == 0
                      ? context.m(
                          'Program, beslenme ve bütün yazılar sende',
                          'Program, meals and every article are yours',
                        )
                      : context.m(
                          'Programda $bitti günü bitirdin',
                          '{0} program days finished',
                          [bitti],
                        ),
                  style: ince(),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          IkinciDugme(
            context.m('Planın', 'Your plan'),
            dokun: () => proAc(context, kaynak: 'ben_plan'),
          ),
        ],
      ),
    );
  }
}

/// Alt kapılar: sıradaki hatırlatma, sağlık, yazı; sonra üç sade satır.
class _Girisler extends StatelessWidget {
  const _Girisler();

  @override
  Widget build(BuildContext context) {
    final p = context.watch<AppProvider>();
    final pr = p.profile;
    final u = p.units;
    final dogum = pr == null ? null : DateTime.tryParse(pr.birthDate);
    final dil = appLanguageFor(p.effectiveLocale)?.nativeName ?? '';
    final siklik = p.weeklyWorkout;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ValueListenableBuilder<bool>(
          valueListenable: bildirimAcik,
          builder: (context, acik, _) =>
              _Hatirlatma(siradakiHatirlatma(p), acik),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Expanded(child: _Saglik()),
                const SizedBox(width: 12),
                const Expanded(child: _Yazilar()),
              ],
            ),
          ),
        ),
        Kart(
          ic: const EdgeInsetsDirectional.fromSTEB(18, 6, 14, 6),
          child: Column(
            children: [
              Satir(
                ad: context.m('Cevapların', 'Your answers'),
                alt: [
                  if (siklik.isNotEmpty)
                    context.m(
                      'Haftada $siklik antrenman',
                      '{0} workouts a week',
                      [siklik],
                    ),
                  p.trainPlace == 'gym'
                      ? context.m('salonda', 'at the gym')
                      : context.m('evde', 'at home'),
                ].join(virgul(context)).ilkBuyuk(context),
                ok: true,
                dokun: () => cevaplarAc(context),
              ),
              Satir(
                ad: context.m('Bilgilerin', 'Your details'),
                alt: pr == null
                    ? null
                    : [
                        if (dogum != null) tamTarih(context, dogum),
                        u.formatWeight(pr.weight),
                      ].join(virgul(context)),
                ok: true,
                cizgi: true,
                dokun: () => profilDuzenleAc(context),
              ),
              Satir(
                ad: context.m('Ayarlar', 'Settings'),
                alt:
                    '$dil, ${u.imperialHeight ? 'ft' : birimL('cm')}, '
                    '${u.weightLabelKisa}, ${u.flOz ? 'fl oz' : birimL('ml')}',
                ok: true,
                cizgi: true,
                dokun: () => ayarAc(context),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _Hatirlatma extends StatelessWidget {
  final ({Reminder reminder, DateTime at})? s;
  final bool acik;
  const _Hatirlatma(this.s, this.acik);

  @override
  Widget build(BuildContext context) {
    final p = context.watch<AppProvider>();
    final kac = p.reminders.where((r) => r.enabled && gonderilir(p, r)).length;
    final n = DateTime.now();
    final yarin = s != null && s!.at.day != n.day;
    return Kart(
      dokun: () => bildirimAc(context),
      etiket: context.m('Hatırlatmalar', 'Reminders'),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.m('Hatırlatmalar', 'Reminders'),
                  style: baslik(21),
                ),
                const SizedBox(height: 4),
                Text(
                  s != null
                      ? context.m(
                          'Sıradaki ${hatirlatmaAdi(context, s!.reminder).toLowerCase()}. Toplam $kac tane kurulu.',
                          'Next is {0}. {1} set in total.',
                          [
                            adKucuk(
                              context,
                              hatirlatmaAdi(context, s!.reminder),
                            ),
                            kac,
                          ],
                        )
                      : acik
                      ? context.m('Kurulu bir şey yok', 'Nothing set')
                      : context.m(
                          'Bildirimler kapalı, dokunup aç',
                          'Notifications are off, tap to turn on',
                        ),
                  style: ince(),
                ),
              ],
            ),
          ),
          const SizedBox(width: 14),
          if (s != null)
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(s!.reminder.timeLabel, style: dar(38)),
                if (yarin) ...[
                  const SizedBox(height: 4),
                  Text(
                    s!.at.difference(n).inHours < 24
                        ? context.m('yarın', 'tomorrow')
                        : adKucuk(context, haftaGunu(context, s!.at.weekday)),
                    style: yazi(13.5, k: 600, renk: Renk.ikinci),
                  ),
                ],
              ],
            )
          else
            const Simge(Cizim.ileri, boy: 20, renk: Renk.sonuk),
        ],
      ),
    );
  }
}

class _Saglik extends StatelessWidget {
  const _Saglik();
  @override
  Widget build(BuildContext context) {
    final p = context.watch<AppProvider>();
    final mg = p.todayCaffeine, sinir = p.caffeineLimit;
    return Kart(
      dis: EdgeInsets.zero,
      ic: const EdgeInsets.all(16),
      dokun: () => saglikAc(context),
      etiket: context.m('Sağlık takibi', 'Health log'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(context.m('Sağlık takibi', 'Health log'), style: baslik(19)),
          const SizedBox(height: 4),
          Text(context.m('Bugünkü kafein', 'Caffeine today'), style: ince(14)),
          const Spacer(),
          const SizedBox(height: 18),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Row(
              textDirection: TextDirection.ltr,
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Text('$mg', style: dar(36)),
                const SizedBox(width: 5),
                Text(
                  context.sayi('/ $sinir ${birimL('mg')}'),
                  style: yazi(14, k: 560, renk: Renk.ikinci),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          CentikOlcek(oran: mg / sinir, renk: Renk.toprak),
        ],
      ),
    );
  }
}

class _Yazilar extends StatelessWidget {
  const _Yazilar();
  @override
  Widget build(BuildContext context) {
    final l = getEducationArticles(context.dilKodu);
    final n = DateTime.now();
    // Her gün başka yazı; aynı gün aynı kalır.
    final y =
        l[DateTime(n.year, n.month, n.day).difference(DateTime(2024)).inDays %
            l.length];
    return Basilir(
      dokun: () => okumaAc(context),
      etiket: context.m('Yazılar', 'Articles'),
      child: Stack(
        children: [
          Positioned.fill(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(Olcu.kartKose),
              child: Image.asset(
                'assets/gokyuzu/ufuk-pota.webp',
                fit: BoxFit.cover,
                cacheWidth: 620,
                alignment: const Alignment(.55, 0),
                excludeFromSemantics: true,
              ),
            ),
          ),
          const Positioned.fill(
            child: CustomPaint(
              painter: YuzeyBoya(
                renkler: [
                  Color(0x73101520),
                  Color(0x59101520),
                  Color(0xF2101520),
                ],
                duraklar: [0, .35, .78],
                isik: .24,
                golge: 0,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(context.m('Yazılar', 'Articles'), style: baslik(19)),
                const Spacer(),
                const SizedBox(height: 40),
                Text(
                  context.sayi(y['title'] as String? ?? ''),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: yazi(15.5, k: 650, sat: 1.22),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
