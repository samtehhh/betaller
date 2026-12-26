import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../l10n/app_localizations.dart';
import '../../providers/app_provider.dart';
import '../../utils/num_format.dart';
import '../../utils/haptics.dart';
import '../../utils/localized_data.dart';
import '../gun.dart';
import '../parcalar.dart';
import '../tema.dart';
import '../yollar.dart';
import 'ayar_tur.dart';
import 'basarim_levha.dart';

/// Rozetler: on altı emaye levha. En üstte kazanılmaya en yakın olan.
class BasarimEkrani extends StatelessWidget {
  const BasarimEkrani({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.watch<AppProvider>();
    final l = rozetleriOku(p);
    final kac = l.where((r) => r.kazanildi).length;
    final sirada = siradakiRozet(l);
    List<RozetBilgi> tur(RozetTuru t) => l.where((r) => r.tur == t).toList();
    final seri = [...tur(RozetTuru.tur), ...tur(RozetTuru.seri)];
    final buyume = p.totalGrowth;

    return AltSayfa(
      ad: context.m('Rozetler', 'Badges'),
      alt: context.m(
        '${l.length} rozetin $kac tanesi sende',
        'You have {0} of {1}',
        [kac, l.length],
      ),
      gorsel: 'assets/gokyuzu/ufuk-altin.webp',
      dilimler: [
        if (sirada != null) dilim(_Sirada(sirada)),
        dilim(
          _Grup(
            ad: context.m('Üst üste günler', 'Days in a row'),
            alt: p.bestStreak == 0
                ? context.m(
                    'Planı bitirdiğin ilk günle başlar',
                    'Starts the first day you finish the plan',
                  )
                : context.m(
                    'En uzun serin ${p.bestStreak} gün',
                    'Your longest run is {0} days',
                    [p.bestStreak],
                  ),
            l: seri,
          ),
        ),
        dilim(
          _Grup(
            ad: context.m('Ölçümler', 'Readings'),
            alt: context.m(
              'Şimdiye kadar ${p.heightRecords.length} ölçüm',
              '{0} readings so far',
              [p.heightRecords.length],
            ),
            l: tur(RozetTuru.olcum),
          ),
        ),
        dilim(
          _Grup(
            ad: context.m('Uzadıkların', 'Growth'),
            alt: buyume < .05
                ? context.m(
                    'İkinci ölçümünle saymaya başlar',
                    'Counts from your second reading',
                  )
                : context.m(
                    'İlk ölçümünden beri ${_b(p.formatHeightAmount(buyume))}',
                    '{0} since your first reading',
                    [_b(p.formatHeightAmount(buyume))],
                  ),
            l: tur(RozetTuru.boy),
          ),
        ),
      ],
    );
  }

  static String _b(String s) => s.replaceAll(' ', '\u00A0');
}

/// En yakın rozet: büyük levha, kalan ve ne yapınca geleceği.
class _Sirada extends StatelessWidget {
  final RozetBilgi r;
  const _Sirada(this.r);

  @override
  Widget build(BuildContext context) {
    final m = localizedAchievement(AppLocalizations.of(context)!, r.id);
    return Basilir(
      dokun: () => rozetAc(context, r),
      gomul: 1,
      etiket: m['title'],
      child: Padding(
        padding: const EdgeInsets.fromLTRB(Olcu.kenar, 10, Olcu.kenar, 0),
        child: Row(
          children: [
            Hero(tag: 'rozet_${r.id}', child: RozetLevha(r, boy: 132)),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.m('Sıradaki', 'Up next'),
                    style: yazi(15, k: 560, renk: Renk.ikinci),
                  ),
                  const SizedBox(height: 4),
                  Text(context.sayi(m['title'] ?? ''), style: baslik(26)),
                  const SizedBox(height: 8),
                  Text(
                    context.sayi(rozetKalan(context, r)),
                    style: yazi(16, k: 650),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Grup extends StatelessWidget {
  final String ad, alt;
  final List<RozetBilgi> l;
  const _Grup({required this.ad, required this.alt, required this.l});

  @override
  Widget build(BuildContext context) {
    final ceviri = AppLocalizations.of(context)!;
    final sirada = siradakiRozet(rozetleriOku(context.read<AppProvider>()));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        BolumBasi(ad, alt: alt),
        Padding(
          padding: const EdgeInsets.fromLTRB(14, 18, 14, 0),
          child: LayoutBuilder(
            builder: (context, c) {
              final en = c.maxWidth / 4;
              return Wrap(
                runSpacing: 16,
                children: [
                  for (final r in l)
                    SizedBox(
                      width: en,
                      child: _Hucre(
                        r,
                        ad: localizedAchievement(ceviri, r.id)['title'] ?? '',
                        boy: en - 18,
                        ucar: r.id != sirada?.id,
                      ),
                    ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}

class _Hucre extends StatelessWidget {
  final RozetBilgi r;
  final String ad;
  final double boy;
  final bool ucar;
  const _Hucre(
    this.r, {
    required this.ad,
    required this.boy,
    required this.ucar,
  });

  @override
  Widget build(BuildContext context) {
    final levha = RozetLevha(r, boy: boy);
    return Basilir(
      dokun: () => rozetAc(context, r),
      etiket: ad,
      child: Column(
        children: [
          ucar ? Hero(tag: 'rozet_${r.id}', child: levha) : levha,
          const SizedBox(height: 9),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 3),
            child: SiganYazi(
              ad,
              yazi(
                13,
                k: 600,
                sat: 1.18,
                renk: r.kazanildi ? Renk.kemik : Renk.sonuk,
              ),
              hiza: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}

/// Levha yerinden büyüyerek ortaya gelir.
Future<void> rozetAc(BuildContext context, RozetBilgi r) =>
    Navigator.of(context).push(
      PageRouteBuilder<void>(
        opaque: false,
        barrierColor: const Color(0xFA0B0E14),
        transitionDuration: Hareket.orta,
        reverseTransitionDuration: const Duration(milliseconds: 280),
        pageBuilder: (_, _, _) => _RozetSahnesi(r),
        transitionsBuilder: (_, a, _, c) => FadeTransition(
          opacity: CurvedAnimation(parent: a, curve: Curves.easeOut),
          child: c,
        ),
      ),
    );

class _RozetSahnesi extends StatelessWidget {
  final RozetBilgi r;
  const _RozetSahnesi(this.r);

  String _nezaman(BuildContext c) {
    final t = r.tarih;
    if (t == null) return c.m('Bu rozet sende', 'This badge is yours');
    final g = gunAyYil(c, t);
    return switch (r.tur) {
      RozetTuru.olcum => c.m('$g, ${r.hedef}. ölçümün', '{0}, reading {1}', [
        g,
        r.hedef,
      ]),
      _ => c.m('$g günü kazandın', 'Earned on {0}', [g]),
    };
  }

  String _nerede(BuildContext c) {
    final u = c.read<AppProvider>().units;
    return switch (r.tur) {
      RozetTuru.seri => c.m(
        '${r.deger.round()} / ${r.hedef} gün',
        '{0} / {1} days',
        [r.deger.round(), r.hedef],
      ),
      RozetTuru.olcum => c.m(
        '${r.deger.round()} / ${r.hedef} ölçüm',
        '{0} / {1} readings',
        [r.deger.round(), r.hedef],
      ),
      RozetTuru.boy => c.sayi(
        '${u.formatHeightAmount(r.deger)} / ${u.formatHeightAmount(r.hedef.toDouble())}',
      ),
      RozetTuru.tur => c.m('Tur henüz bitmedi', 'The tour isn\'t finished yet'),
    };
  }

  @override
  Widget build(BuildContext context) {
    final m = localizedAchievement(AppLocalizations.of(context)!, r.id);
    final (String is_, VoidCallback git) = switch (r.tur) {
      RozetTuru.seri => (
        context.m('Bugünün planına git', 'Open today\'s plan'),
        () => sekmeyeGit(context, 2, plan: 0),
      ),
      RozetTuru.olcum || RozetTuru.boy => (
        context.m('Şimdi ölç', 'Measure now'),
        () {
          final n = Navigator.of(context);
          n.pop();
          olcAc(n.context);
        },
      ),
      RozetTuru.tur => (
        context.m('Turu izle', 'Take the tour'),
        () => turuAc(context),
      ),
    };
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        Haptics.tap();
        Navigator.pop(context);
      },
      child: Material(
        type: MaterialType.transparency,
        child: SafeArea(
          child: Stack(
            children: [
              PositionedDirectional(
                end: 12,
                top: 4,
                child: YuvarlakDugme(
                  Cizim.kapat,
                  etiket: context.m('Kapat', 'Close'),
                  dokun: () => Navigator.pop(context),
                ),
              ),
              Center(
                child: SingleChildScrollView(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 340),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 56,
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Hero(
                            tag: 'rozet_${r.id}',
                            child: RozetLevha(r, boy: 236),
                          ),
                          const SizedBox(height: 36),
                          Text(
                            context.sayi(m['title'] ?? ''),
                            textAlign: TextAlign.center,
                            style: dar(38),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            context.sayi(m['description'] ?? ''),
                            textAlign: TextAlign.center,
                            style: ince(17),
                          ),
                          const SizedBox(height: 24),
                          if (r.kazanildi)
                            Text(
                              context.sayi(_nezaman(context)),
                              textAlign: TextAlign.center,
                              style: yazi(16, k: 650),
                            )
                          else ...[
                            if (r.tur != RozetTuru.tur) ...[
                              SizedBox(
                                width: 250,
                                child: CentikOlcek(
                                  oran: r.oran,
                                  renk: Renk.kemik,
                                  yuk: 20,
                                  bolme: r.tur == RozetTuru.boy
                                      ? r.hedef * 10 > 40
                                            ? r.hedef * 4
                                            : r.hedef * 10
                                      : r.hedef > 50
                                      ? r.hedef ~/ 2
                                      : r.hedef < 2
                                      ? 2
                                      : r.hedef,
                                ),
                              ),
                              const SizedBox(height: 12),
                            ],
                            Text(
                              context.sayi(
                                _nerede(context).replaceAll(
                                  ' ${birimL('cm')}',
                                  '\u00A0${birimL('cm')}',
                                ),
                              ),
                              style: yazi(16, k: 650),
                            ),
                            const SizedBox(height: 26),
                            AnaDugme(
                              is_,
                              genis: false,
                              yuk: 52,
                              punto: 17,
                              dokun: git,
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
