import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../l10n/app_localizations.dart';
import '../../providers/app_provider.dart';
import '../../utils/daily_plan.dart';
import '../../utils/haptics.dart';
import '../../utils/localized_data.dart';
import '../../utils/num_format.dart';
import '../eylem.dart';
import '../gun.dart';
import '../kilit.dart';
import '../parcalar.dart';
import '../tema.dart';
import '../yollar.dart';
import 'rapor_cizim.dart';
import 'rapor_direk.dart';
import 'rapor_paylas.dart';
import 'rapor_veri.dart';
import 'yapraklar.dart';
import 'ben_yazi.dart';

/// Haftalık rapor: ekranı boydan boya geçen direkte yedi bant, altında
/// haftanın boyu, hedefleri, suyu, uykusu ve antrenmanı.
class RaporEkrani extends StatefulWidget {
  const RaporEkrani({super.key});
  @override
  State<RaporEkrani> createState() => _RaporEkraniState();
}

class _RaporEkraniState extends State<RaporEkrani> {
  int _geri = 0;

  /// Bakılan gün; boşsa bugün, geçmiş haftada en iyi gün.
  int? _gun;

  void _hafta(int g) {
    if (g > 0 && !kapidanGec(context, Ozellik.haftalikRapor)) return;
    setState(() {
      _geri = g;
      _gun = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final p = context.watch<AppProvider>();
    final h = Hafta.oku(p, _geri);
    final enGeri = Hafta.enGeri(p);
    final pro = acikMi(context, Ozellik.haftalikRapor);
    final gun = _gun ?? (h.simdiki ? h.bugun : h.enIyi);
    void sec(int i) => setState(() => _gun = i);
    final aralik = haftaAraligi(context, h);
    final ozet = haftaOzeti(context, h);

    return AltSayfa(
      ad: aralik,
      alt: ozet,
      gorsel: 'assets/gokyuzu/gok-ikindi.webp',
      sag: h.bos
          ? null
          : YuvarlakDugme(
              Cizim.paylas,
              etiket: context.m('Haftayı paylaş', 'Share the week'),
              dokun: () =>
                  raporPaylas(context, hafta: h, aralik: aralik, ozet: ozet),
            ),
      ufukAlti: enGeri == 0
          ? null
          : _HaftaSec(geri: _geri, enGeri: enGeri, sec: _hafta),
      dilimler: [
        dilim(
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: HaftaDiregi(hafta: h, secili: gun, sec: sec),
          ),
        ),
        dilim(_Toplam(hafta: h, gun: gun, seri: p.streak, ayrinti: pro)),
        dilim(_Boy(hafta: h, p: p)),
        if (pro) ...[
          dilim(_Hedefler(hafta: h)),
          if (h.simdiki) dilim(_Odak(hafta: h)),
          if (!h.bos || h.simdiki)
            dilim(_Gunluk(hafta: h, p: p, gun: gun, sec: sec)),
          if (h.simdiki) dilim(_Seviye(p: p)),
          if (h.simdiki && p.activeChallenges.isNotEmpty)
            dilim(_Gorevler(liste: p.activeChallenges)),
        ] else
          dilim(_Kapali(hafta: h)),
      ],
    );
  }
}

/// "22 - 28 Aralık" / "December 22 - 28"; ay dönüyorsa iki ay da yazılır.
String haftaAraligi(BuildContext c, Hafta h) {
  final a = h.bas, z = h.son;
  final asya = switch (Localizations.localeOf(c).languageCode) {
    'ja' => '〜',
    'ko' => '~',
    'zh' => '至',
    _ => null,
  };
  if (asya != null) {
    // Ay aynıysa ikinci günde yalnız gün ve eki kalır: 12月21日〜27日.
    final son = gunAy(c, z);
    final ay = a.month == z.month ? son.indexOf(RegExp('[月월]')) + 1 : 0;
    return '${gunAy(c, a)}$asya${son.substring(ay).trim()}';
  }
  if (a.month == z.month) {
    return gunOnce(c)
        ? '${a.day} - ${gunAy(c, z)}'
        : '${gunAy(c, a)} - ${z.day}';
  }
  return '${gunAyKisa(c, a)} - ${gunAyKisa(c, z)}';
}

/// Haftanın tek cümlesi.
String haftaOzeti(BuildContext c, Hafta h) {
  if (h.bos) {
    return h.simdiki
        ? c.m(
            'Bu hafta henüz bir şey işaretlemedin',
            'Nothing checked off yet this week',
          )
        : c.m('Bu haftadan kayıt yok', 'No records from this week');
  }
  final bas = h.tamGun == 7
      ? c.m('Yedi gün de tam', 'All seven days full')
      : h.tamGun > 0
      ? c.m(
          '${h.tamGun} gün tam',
          h.tamGun == 1 ? '1 full day' : '{0} full days',
          [h.tamGun],
        )
      : c.m('Henüz tam biten gün yok', 'No full day yet');
  final o = h.oncekiOran;
  if (o == null) return bas;
  final f = (h.oran * 100).round() - (o * 100).round();
  final once = h.simdiki
      ? c.m('geçen haftadan', 'last week')
      : c.m('önceki haftadan', 'the week before');
  final son = f == 0
      ? c.m(
          h.simdiki ? 'geçen haftayla aynı' : 'önceki haftayla aynı',
          'same as {0}',
          [once],
        )
      : f > 0
      ? c.m('$once $f puan iyi', '{0} points up on {1}', [f, once])
      : c.m('$once ${-f} puan geride', '{0} points behind {1}', [-f, once]);
  return '$bas, $son';
}

class _HaftaSec extends StatelessWidget {
  final int geri, enGeri;
  final ValueChanged<int> sec;
  const _HaftaSec({
    required this.geri,
    required this.enGeri,
    required this.sec,
  });

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Opacity(
        opacity: geri >= enGeri ? .3 : 1,
        child: YuvarlakDugme(
          Cizim.geri,
          etiket: context.m('Önceki hafta', 'Previous week'),
          dokun: geri >= enGeri ? null : () => sec(geri + 1),
        ),
      ),
      Expanded(
        child: Text(
          switch (geri) {
            0 => context.m('Bu hafta', 'This week'),
            1 => context.m('Geçen hafta', 'Last week'),
            _ => context.m('$geri hafta önce', '{0} weeks ago', [geri]),
          },
          textAlign: TextAlign.center,
          style: yazi(16, k: 650),
        ),
      ),
      Opacity(
        opacity: geri == 0 ? .3 : 1,
        child: YuvarlakDugme(
          Cizim.ileri,
          etiket: context.m('Sonraki hafta', 'Next week'),
          dokun: geri == 0 ? null : () => sec(geri - 1),
        ),
      ),
    ],
  );
}

/// Seçili günün satırı, sonra haftanın yüzdesi.
class _Toplam extends StatelessWidget {
  final Hafta hafta;
  final int? gun;
  final int seri;
  final bool ayrinti;
  const _Toplam({
    required this.hafta,
    required this.gun,
    required this.seri,
    required this.ayrinti,
  });

  @override
  Widget build(BuildContext context) {
    final h = hafta;
    final u = context.read<AppProvider>().units;
    final g = gun == null ? null : h.gunler[gun!];
    final parca = [
      if (g != null) ...[
        if (g.hareket > 0)
          context.m(
            '${g.hareket}\u00A0hareket',
            g.hareket == 1 ? '1\u00A0move' : '{0}\u00A0moves',
            [g.hareket],
          ),
        if (g.su > 0) context.sayi('${u.waterValue(g.su)}\u00A0${u.waterUnit}'),
        if (g.uyku > 0)
          context
              .m('${sureYaz(context, g.uyku)} uyku', '{0} of sleep', [
                sureYaz(context, g.uyku),
              ])
              .replaceAll(' ', '\u00A0'),
      ],
    ];
    final yorum = h.oran >= .995
        ? h.simdiki && h.tamGun < 7
              ? context.m(
                  'Düne kadar planın hepsi bitti',
                  'Everything done through yesterday',
                )
              : context.m('Planın hepsi bitti', 'The whole plan is done')
        : h.oran >= .8
        ? context.m(
            'Planın neredeyse hepsi bitti',
            'Almost all of the plan is done',
          )
        : h.oran >= .6
        ? context.m('Planın çoğu bitti', 'Most of the plan is done')
        : h.oran >= .3
        ? context.m('Planın yarısı duruyor', 'Half of the plan is still open')
        : context.m('Planın çoğu duruyor', 'Most of the plan is still open');
    return Padding(
      padding: const EdgeInsets.fromLTRB(Olcu.kenar, 14, Olcu.kenar, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (g != null && ayrinti)
            AnimatedSwitcher(
              duration: Hareket.kisa,
              layoutBuilder: (a, b) => Stack(
                alignment: AlignmentDirectional.topStart,
                children: [...b, ?a],
              ),
              child: Text.rich(
                key: ValueKey(g.gun),
                TextSpan(
                  children: [
                    TextSpan(
                      text:
                          '${haftaGunu(context, g.gun.weekday).ilkBuyuk(context)}  ',
                      style: yazi(16, k: 700, sat: 1.4),
                    ),
                    TextSpan(
                      text: parca.isEmpty
                          ? context.m('Kayıt yok', 'No records')
                          : context.sayi(parca.join(virgul(context))),
                      style: yazi(15.5, renk: Renk.ikinci, sat: 1.4),
                    ),
                  ],
                ),
              ),
            ),
          if (!h.bos) ...[
            const SizedBox(height: 20),
            Row(
              children: [
                SayanSayi(
                  h.oran * 100,
                  bicim: (v) => v.round().pctL(),
                  stil: dar(76),
                ),
                const SizedBox(width: 18),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        context.sayi(yorum),
                        style: yazi(17, k: 640, sat: 1.25),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        [
                          if (h.enIyi != null)
                            context.m(
                              'En iyi gün ${haftaGunu(context, h.enIyi! + 1)}',
                              'Best day {0}',
                              [haftaGunu(context, h.enIyi! + 1)],
                            ),
                          if (h.simdiki && seri > 1)
                            context.m(
                              'serin $seri\u00A0gün',
                              '{0}\u00A0day streak',
                              [seri],
                            ),
                        ].join(virgul(context)),
                        style: ince(15),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _Boy extends StatelessWidget {
  final Hafta hafta;
  final AppProvider p;
  const _Boy({required this.hafta, required this.p});

  @override
  Widget build(BuildContext context) {
    final u = p.units;
    final h = hafta;
    final kayit = [...p.heightRecords]
      ..sort((a, b) => a.date.compareTo(b.date));
    final f = h.boyFarki;
    final baslik_ = h.boy == null
        ? h.simdiki
              ? context.m(
                  'Bu hafta henüz ölçmedin',
                  'Not measured yet this week',
                )
              : context.m('Bu hafta ölçüm yok', 'No reading this week')
        : f == null
        ? context.m('Bu hafta ilk ölçümün', 'Your first reading')
        : f > .04
        ? context.m(
            '${h.farkGun} günde ${boyFarkYaz(u, f)} uzadın',
            h.farkGun == 1 ? '{0} taller in 1 day' : '{0} taller in {1} days',
            [boyFarkYaz(u, f), h.farkGun],
          )
        : f < -.04
        ? context.m(
            'Son ölçüm ${boyFarkYaz(u, f)} kısa çıktı',
            'Latest reading is {0} shorter',
            [boyFarkYaz(u, f)],
          )
        : context.m('Boyun aynı kaldı', 'Your height held steady');
    // Geçmiş haftada cetvel o haftanın sonundaki boyu gösterir.
    final son = gunAnahtari(h.son);
    final simdi = h.simdiki
        ? p.latestHeight
        : kayit.where((r) => r.date.compareTo(son) <= 0).lastOrNull?.height ??
              0;
    if (simdi <= 0) return const SizedBox();
    final bas = kayit.isEmpty ? simdi : kayit.first.height;
    final tahmin = p.potentialHeight;
    final kalan = tahmin - simdi;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        BolumBasi(
          baslik_,
          alt: kalan > .05
              ? context.m(
                  'Tahmin edilen boyuna ${boyFarkYaz(u, kalan)} var',
                  '{0} to your estimate',
                  [boyFarkYaz(u, kalan)],
                )
              : context.m(
                  'Tahmin edilen boyuna ulaştın',
                  'You reached your estimated height',
                ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(Olcu.kenar, 18, Olcu.kenar, 0),
          child: BoyCetveli(
            key: ValueKey(h.geri),
            bas: bas,
            simdi: simdi,
            tahmin: tahmin,
            birim: u,
          ),
        ),
      ],
    );
  }
}

/// Kapalı antrenman haftanın hedefi olmaz; yapılmışsa yine sayılır.
bool _antrenmanSayilir(BuildContext context, Hafta h) =>
    !context.watch<AppProvider>().movesLocked || h.antrenman >= kWeeklyWorkouts;

class _Hedefler extends StatelessWidget {
  final Hafta hafta;
  const _Hedefler({required this.hafta});

  @override
  Widget build(BuildContext context) {
    final h = hafta;
    final antrenman = _antrenmanSayilir(context, h);
    final n = [
      h.tamGun >= kWeeklyPerfectDays,
      if (antrenman) h.antrenman >= kWeeklyWorkouts,
      h.olcum >= kWeeklyMeasurements,
    ].where((x) => x).length;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        BolumBasi(
          context.m('Haftanın hedefleri', 'Goals for the week'),
          alt: !antrenman
              ? n == 2
                    ? context.m('İkisi de tamam', 'Both done')
                    : context.m('2 hedeften $n tamam', '{0} of 2 done', [n])
              : n == 3
              ? context.m('Üçü de tamam', 'All three done')
              : context.m('3 hedeften $n tamam', '{0} of 3 done', [n]),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(Olcu.kenar, 8, Olcu.kenar, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              HedefSatiri(
                ad: context.m('Tam biten gün', 'Full days'),
                sonuc: h.tamGun > kWeeklyPerfectDays
                    ? context.m(
                        '${h.tamGun} gün, hedef $kWeeklyPerfectDays',
                        '{0} days, goal {1}',
                        [h.tamGun, kWeeklyPerfectDays],
                      )
                    : '${h.tamGun} / $kWeeklyPerfectDays',
                yapilan: h.tamGun,
                hedef: kWeeklyPerfectDays,
              ),
              if (antrenman)
                HedefSatiri(
                  ad: context.m('Antrenman günü', 'Workout days'),
                  sonuc: h.antrenman > kWeeklyWorkouts
                      ? context.m(
                          '${h.antrenman} gün, hedef $kWeeklyWorkouts',
                          '{0} days, goal {1}',
                          [h.antrenman, kWeeklyWorkouts],
                        )
                      : '${h.antrenman} / $kWeeklyWorkouts',
                  yapilan: h.antrenman,
                  hedef: kWeeklyWorkouts,
                ),
              HedefSatiri(
                ad: context.m('Boy ölçümü', 'Height reading'),
                sonuc: h.olcum > kWeeklyMeasurements
                    ? context.m(
                        '${h.olcum} yaptın, hedef $kWeeklyMeasurements',
                        '{0} done, goal {1}',
                        [h.olcum, kWeeklyMeasurements],
                      )
                    : '${h.olcum} / $kWeeklyMeasurements',
                yapilan: h.olcum,
                hedef: kWeeklyMeasurements,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// En geride kalan hedef gelecek haftanın odağı olur.
class _Odak extends StatelessWidget {
  final Hafta hafta;
  const _Odak({required this.hafta});

  @override
  Widget build(BuildContext context) {
    final h = hafta;
    final antrenman = _antrenmanSayilir(context, h);
    final sira = [
      (h.tamGun / kWeeklyPerfectDays, 0),
      if (antrenman) (h.antrenman / kWeeklyWorkouts, 1),
      (h.olcum / kWeeklyMeasurements, 2),
    ]..sort((a, b) => a.$1.compareTo(b.$1));
    final is_ = sira.first.$1 < 1 ? sira.first.$2 : 3;
    final zayif = h.enZayif;
    void plan() => sekmeyeGit(context, 2, plan: 0);
    final (ad, alt, dugme, git) = switch (is_) {
      0 => (
        context.m(
          '$kWeeklyPerfectDays günü tam bitir',
          'Finish {0} full days',
          [kWeeklyPerfectDays],
        ),
        context.m(
          'Bu hafta ${h.tamGun} gün tam bitti. O günkü planın hepsini işaretleyince gün tam sayılır.',
          '{0} full this week. A day is full once everything in its plan is checked.',
          [h.tamGun],
        ),
        context.m('Plana git', 'Go to the plan'),
        plan,
      ),
      1 => (
        context.m('$kWeeklyWorkouts gün antrenman yap', 'Train on {0} days', [
          kWeeklyWorkouts,
        ]),
        context.m(
          'Bu hafta ${h.antrenman} gün antrenman yaptın. Bugünkü antrenmandan başlayabilirsin.',
          'Workout days so far this week: {0}. You can start with today\'s workout.',
          [h.antrenman],
        ),
        context.m('Antrenmana başla', 'Start the workout'),
        () => antrenmanBaslat(context),
      ),
      2 => (
        context.m('Boyunu bir kez ölç', 'Measure once'),
        context.m(
          'Sabah, çıplak ayak, hep aynı yerde. Haftaları böyle karşılaştırırsın.',
          'Morning, barefoot, same spot. That way the weeks compare.',
        ),
        context.m('Boyumu ölç', 'Measure me'),
        () => olcAc(context),
      ),
      _ => (
        zayif == null
            ? context.m('Aynı planla devam', 'Keep the same plan')
            : context.m(
                '${haftaGunu(context, zayif + 1)} gününü de doldur',
                'Fill {0} too',
                [haftaGunu(context, zayif + 1)],
              ),
        !antrenman
            ? context.m(
                'Bu haftanın hedefleri tamam.',
                'You met this week\'s goals.',
              )
            : zayif == null
            ? context.m(
                'Üç hedef de tamam, bütün günler dolu.',
                'All three goals met and every day is full.',
              )
            : context.m(
                'Üç hedef de tamam. En boş günün ${(h.gunler[zayif].oran! * 100).round().pctL()} ile oydu.',
                'All three goals are met. That was your emptiest day, at {0}.',
                [(h.gunler[zayif].oran! * 100).round().pctL()],
              ),
        context.m('Plana git', 'Go to the plan'),
        plan,
      ),
    };
    return Kart(
      dis: const EdgeInsets.fromLTRB(Olcu.kenar, 22, Olcu.kenar, 0),
      ic: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            context.m('Gelecek hafta', 'Next week'),
            style: yazi(15, k: 560, renk: Renk.ikinci),
          ),
          const SizedBox(height: 6),
          Text(context.sayi(ad), style: baslik(26)),
          const SizedBox(height: 8),
          Text(context.sayi(alt), style: ince(15.5)),
          const SizedBox(height: 18),
          AnaDugme(dugme, dokun: git),
        ],
      ),
    );
  }
}

/// Su, uyku, antrenman: direğin bantlarıyla aynı hizada yedi sütun.
class _Gunluk extends StatelessWidget {
  final Hafta hafta;
  final AppProvider p;
  final int? gun;
  final ValueChanged<int> sec;
  const _Gunluk({
    required this.hafta,
    required this.p,
    required this.gun,
    required this.sec,
  });

  @override
  Widget build(BuildContext context) {
    final u = p.units;
    final g = hafta.gunler;
    final gelmedi = [for (final x in g) x.oran == null];
    final su = Hafta.ort([for (final x in g) x.su]);
    final uyku = Hafta.ort([for (final x in g) x.uyku]);
    final suHedef = p.waterGoal;
    final uykuHedef = p.dailyTargets?.sleepH.toDouble();
    final yok = context.m('Henüz kayıt yok', 'No records yet');
    final planli = [for (final x in g) x.planli];
    final yapilan = g.fold(0, (a, x) => a + x.hareket);
    final gunSayi = g.where((x) => x.hareket > 0).length;
    final simdi = hafta.simdiki;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        GrafikBasi(
          ad: context.m('Su', 'Water'),
          alt: su == null
              ? yok
              : context.m(
                  'Günde ${u.waterValue(su)}\u00A0${u.waterUnit}, hedef ${u.waterTargetValue(suHedef)}\u00A0${u.waterUnit}',
                  '{0}\u00A0{1} a day, goal {2}\u00A0{1}',
                  [u.waterValue(su), u.waterUnit, u.waterTargetValue(suHedef)],
                ),
          eylem: simdi ? context.m('Su ekle', 'Add water') : null,
          dokun: () => suYapragi(context),
        ),
        GunSutunlari(
          key: ValueKey('su${hafta.geri}'),
          degerler: [for (final x in g) x.su],
          hedef: suHedef,
          renk: Renk.mavi,
          bicim: u.waterValue,
          secili: gun,
          sec: sec,
          gelmedi: gelmedi,
        ),
        GrafikBasi(
          ad: context.m('Uyku', 'Sleep'),
          alt: uyku == null
              ? yok
              : [
                  context.m('Gecede ${sureYaz(context, uyku)}', '{0} a night', [
                    sureYaz(context, uyku),
                  ]),
                  if (uykuHedef != null)
                    context.m(
                      'hedef ${sureYaz(context, uykuHedef)}',
                      'goal {0}',
                      [sureYaz(context, uykuHedef)],
                    ),
                ].join(virgul(context)),
          eylem: simdi ? context.m('Uyku yaz', 'Log sleep') : null,
          dokun: () => uykuYapragi(context),
        ),
        GunSutunlari(
          key: ValueKey('uyku${hafta.geri}'),
          degerler: [for (final x in g) x.uyku],
          hedef: uykuHedef,
          renk: Renk.kemik,
          bicim: (v) => v.fixedL(1),
          secili: gun,
          sec: sec,
          gelmedi: gelmedi,
        ),
        GrafikBasi(
          ad: context.m('Antrenman', 'Workouts'),
          alt: yapilan == 0
              ? context.m('Henüz hareket yok', 'No moves yet')
              : context.m(
                  '$gunSayi günde $yapilan hareket',
                  gunSayi == 1 ? '{0} moves on 1 day' : '{0} moves on {1} days',
                  [yapilan, gunSayi],
                ),
          eylem: simdi ? context.m('Antrenmana git', 'Go to workout') : null,
          dokun: () => sekmeyeGit(context, 2, plan: 0),
        ),
        GunSutunlari(
          key: ValueKey('antrenman${hafta.geri}'),
          degerler: [for (final x in g) x.hareket.toDouble()],
          planli: planli,
          renk: Renk.toprak,
          bicim: (v) => '${v.round()}',
          secili: gun,
          sec: sec,
          gelmedi: gelmedi,
        ),
      ],
    );
  }
}

class _Seviye extends StatelessWidget {
  final AppProvider p;
  const _Seviye({required this.p});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final son = p.xpForNextLevel <= p.xpForCurrentLevel;
    final kalan = p.xpForNextLevel - p.totalXP;
    final sayi = p.totalXP.fixedL(0);
    return Kart(
      dis: const EdgeInsets.fromLTRB(Olcu.kenar, 30, Olcu.kenar, 0),
      dokun: () => basarimAc(context),
      etiket: context.m('Seviye ${p.level}', 'Level {0}', [p.level]),
      child: Row(
        children: [
          Text('${p.level}', style: dar(52)),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  context.sayi(localizedLevelTitle(l, p.levelTitle)),
                  style: baslik(19),
                ),
                const SizedBox(height: 4),
                Text(
                  son
                      ? context.m(
                          'Son seviye, $sayi\u00A0XP',
                          'Top level, {0}\u00A0XP',
                          [sayi],
                        )
                      : context.m(
                          '${p.level + 1}. seviyeye ${kalan.fixedL(0)}\u00A0XP',
                          '{0}\u00A0XP to level {1}',
                          [kalan.fixedL(0), p.level + 1],
                        ),
                  style: ince(15),
                ),
                const SizedBox(height: 10),
                CentikOlcek(oran: p.levelProgress, renk: Renk.kemik),
              ],
            ),
          ),
          const SizedBox(width: 12),
          const Simge(Cizim.ileri, boy: 20, renk: Renk.sonuk),
        ],
      ),
    );
  }
}

class _Gorevler extends StatelessWidget {
  final List<Map<String, dynamic>> liste;
  const _Gorevler({required this.liste});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final sirali = [
      ...liste.where((c) => c['type'] != 'weekly'),
      ...liste.where((c) => c['type'] == 'weekly'),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        BolumBasi(
          context.m('Süren görevler', 'Active challenges'),
          eylem: context.m('Hepsi', 'See all'),
          dokun: () => basarimAc(context),
        ),
        const SizedBox(height: 6),
        for (final (i, c) in sirali.indexed)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: Olcu.kenar),
            child: _gorev(context, l, c, i > 0),
          ),
      ],
    );
  }

  Widget _gorev(
    BuildContext context,
    AppLocalizations l,
    Map<String, dynamic> c,
    bool cizgi,
  ) {
    final hedef = (c['target'] as num? ?? 1).toInt();
    final bitti = c['completed'] == true;
    final n = bitti
        ? hedef
        : (c['progress'] as num? ?? 0).toInt().clamp(0, hedef);
    final odul = (c['xpReward'] as num? ?? 0).toInt();
    return Container(
      decoration: BoxDecoration(
        border: cizgi
            ? const Border(top: BorderSide(color: Color(0x17FFECD6)))
            : null,
      ),
      padding: const EdgeInsets.symmetric(vertical: 13),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.sayi(
                    localizedChallengeDesc(l, c['id'] as String? ?? ''),
                  ),
                  style: yazi(16, k: 600, sat: 1.3),
                ),
                const SizedBox(height: 3),
                Text(
                  [
                    c['type'] == 'weekly'
                        ? context.m('Haftalık', 'Weekly')
                        : context.m('Bugün', 'Today'),
                    if (odul > 0) context.sayi('$odul\u00A0XP'),
                  ].join(virgul(context)),
                  style: ince(14.5),
                ),
              ],
            ),
          ),
          const SizedBox(width: 14),
          Text(
            bitti ? context.m('Tamam', 'Done') : context.sayi('$n / $hedef'),
            style: bitti ? yazi(15, k: 650) : dar(20),
          ),
        ],
      ),
    );
  }
}

/// Ücretsizde ayrıntının yerinde: kendi haftasının su sütunları ve düğme.
class _Kapali extends StatelessWidget {
  final Hafta hafta;
  const _Kapali({required this.hafta});

  @override
  Widget build(BuildContext context) {
    final g = hafta.gunler;
    final p = context.read<AppProvider>();
    final u = p.units;
    final su = Hafta.ort([for (final x in g) x.su]);
    void ac() {
      Haptics.tap();
      kapidanGec(context, Ozellik.haftalikRapor);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        GrafikBasi(
          ad: context.m('Su', 'Water'),
          alt: su == null
              ? context.m('Henüz kayıt yok', 'No records yet')
              : context.m(
                  'Günde ${u.waterValue(su)}\u00A0${u.waterUnit}, hedef ${u.waterTargetValue(p.waterGoal)}\u00A0${u.waterUnit}',
                  '{0}\u00A0{1} a day, goal {2}\u00A0{1}',
                  [
                    u.waterValue(su),
                    u.waterUnit,
                    u.waterTargetValue(p.waterGoal),
                  ],
                ),
          eylem: context.m('Su ekle', 'Add water'),
          dokun: () => suYapragi(context),
        ),
        GunSutunlari(
          degerler: [for (final x in g) x.su],
          hedef: p.waterGoal,
          renk: Renk.mavi,
          bicim: u.waterValue,
          secili: null,
          sec: (_) => ac(),
          gelmedi: [for (final x in g) x.oran == null],
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(Olcu.kenar, 26, Olcu.kenar, 0),
          child: Text(
            context.m(
              'Uyku, antrenman, haftanın hedefleri ve önceki haftalar raporun devamında.',
              'Sleep, workouts, weekly goals and earlier weeks are in the rest of the report.',
            ),
            style: ince(15.5),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(Olcu.kenar, 16, Olcu.kenar, 0),
          child: IkinciDugme(
            context.m('Raporun tamamını aç', 'Open the full report'),
            genis: true,
            yuk: 52,
            punto: 16,
            dokun: ac,
          ),
        ),
      ],
    );
  }
}
