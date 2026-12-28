import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../l10n/app_localizations.dart';
import '../../models/user_profile.dart';
import '../../providers/app_provider.dart';
import '../../utils/calculations.dart';
import '../../utils/daily_targets.dart';
import '../../utils/num_format.dart';
import '../../utils/saat.dart';
import '../depo.dart';
import '../eylem.dart';
import '../gun.dart';
import '../kilit.dart';
import '../parcalar.dart';
import '../sahne.dart';
import '../tema.dart';
import '../yollar.dart';
import 'bugun_alt.dart';
import 'tur.dart';
import 'yapraklar.dart';

/// Bugün: gökyüzü sahnesi, bugünün antrenmanı, yatış/su/protein ve altında
/// günün geri kalanı.
class BugunSayfa extends StatefulWidget {
  final VoidCallback turAc;
  const BugunSayfa({super.key, required this.turAc});
  @override
  State<BugunSayfa> createState() => _BugunSayfaState();
}

class _BugunSayfaState extends State<BugunSayfa> {
  final _k = ScrollController();
  final _y = ValueNotifier<double>(0);
  final _gir = !Depo.i.girisOynadi;

  @override
  void initState() {
    super.initState();
    Depo.i.girisOynadi = true;
    _k.addListener(() => _y.value = _k.offset);
  }

  @override
  void dispose() {
    _k.dispose();
    _y.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = context.watch<AppProvider>();
    final alt = MediaQuery.viewPaddingOf(context).bottom;
    return Stack(
      children: [
        CustomScrollView(
          controller: _k,
          slivers: [
            SliverToBoxAdapter(
              child: ListenableBuilder(
                listenable: Depo.i,
                builder: (context, _) =>
                    KeyedSubtree(key: TurYeri.rakam, child: _bas(context, p)),
              ),
            ),
            SliverToBoxAdapter(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: Olcu.enGenis),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      KeyedSubtree(
                        key: TurYeri.antrenman,
                        child: const AntrenmanKarti(),
                      ),
                      KeyedSubtree(key: TurYeri.uclu, child: const _Uclu()),
                      ...bugunAlt(context),
                    ],
                  ),
                ),
              ),
            ),
            SliverToBoxAdapter(child: SizedBox(height: Olcu.sekme + alt + 28)),
          ],
        ),
        _DurumPerdesi(_y),
      ],
    );
  }

  Widget _bas(BuildContext context, AppProvider p) {
    final u = p.units;
    // Sayı ile birimi satır sonunda ayrılmasın.
    String fark_(double cm) =>
        u.formatHeightAmount(cm).replaceAll(' ', '\u00A0');
    final son = p.heightRecords.lastOrNull;
    final sonGun = son == null ? null : DateTime.tryParse(son.date);
    final simdi = DateTime.now();
    final dk = son == null ? null : Depo.i.olcumSaati(son.date);
    final boy = p.latestHeight;

    // Akşam ölçülen boy sabaha çevrilir; saat bilinmiyorsa sabah sayılır.
    var gun = Gun.icin(p.profile, boy, simdi);
    if (dk != null) {
      final d = ((dk - gun.kalkis) % 1440).toDouble();
      if (d > 60 && d < 1200) {
        gun = Gun.icin(p.profile, boy + (boy - gun.boy(d)), simdi);
      }
    }

    final String ust;
    if (sonGun == null) {
      ust = context.m('Henüz ölçmedin', 'No reading yet');
    } else {
      final bugun = gunAnahtari(sonGun) == gunAnahtari(simdi);
      if (bugun && dk != null) {
        final s = saatteYaz(context, dk);
        ust = dk < 12 * 60
            ? context.m('Bu sabah $s ölçtün', 'Measured {0} this morning', [s])
            : context.m('Bugün $s ölçtün', 'Measured {0} today', [s]);
      } else {
        final n = kacGunOnce(context, sonGun, simdi);
        ust = context.m('$n ölçtün', 'Measured {0}', [kucukBas(n)]);
      }
    }

    final ilk = p.heightRecords.firstOrNull;
    final ilkGun = ilk == null ? null : DateTime.tryParse(ilk.date);
    final fark = p.totalGrowth;
    final yan = p.heightRecords.length < 2 || ilkGun == null
        ? context.m(
            'Sonraki ölçümünde farkı göreceksin',
            'Your next reading shows the change',
          )
        : fark < .05
        ? context.m(
            '${aydanBeri(context, ilkGun)} boyun aynı',
            'Same height {0}',
            [kucukBas(aydanBeri(context, ilkGun))],
          )
        : context.m(
            '${aydanBeri(context, ilkGun)} ${fark_(fark)} uzadın',
            '{0} you grew {1}',
            [aydanBeri(context, ilkGun), fark_(fark)],
          );

    return GokSahne(
      gun: gun,
      boy: boy,
      yaz: (cm) => u.imperialHeight
          ? u.formatHeight(cm)
          : ((cm * 10).round() / 10).fixedL(1),
      fark: fark_,
      birim: u.imperialHeight ? '' : birimL('cm'),
      ustYazi: ust,
      yanYazi: yan,
      olc: () => olcAc(context),
      olcYeri: TurYeri.olc,
      kaydir: _y,
      gir: _gir,
      kiz: p.profile?.gender == 'female',
      sag: SeriRozeti(p.streak),
    );
  }
}

/// Üstte üst üste gün sayısı; dokununca seri sayfası.
class SeriRozeti extends StatelessWidget {
  final int gun;
  const SeriRozeti(this.gun, {super.key});
  @override
  Widget build(BuildContext context) => Basilir(
    dokun: () => seriAc(context),
    etiket: context.m('$gun gün üst üste', '{0} days in a row', [gun]),
    child: SizedBox(
      height: 44,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          CustomPaint(size: const Size(17, 20), painter: _SeriBoya(gun)),
          const SizedBox(width: 7),
          Text('$gun', style: dar(23, k: 800, g: 72)),
          const SizedBox(width: 4),
          Text(
            context.m('gün', gun == 1 ? 'day' : 'days'),
            style: yazi(16, k: 600),
          ),
        ],
      ),
    ),
  );
}

/// Son günler kadar çentik: seri cetvel diliyle.
class _SeriBoya extends CustomPainter {
  final int gun;
  const _SeriBoya(this.gun);
  @override
  void paint(Canvas canvas, Size s) {
    final n = gun.clamp(0, 5);
    for (var i = 0; i < 5; i++) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(
            i % 2 == 0 ? 0 : 5,
            s.height - 3 - i * 4.2,
            i % 2 == 0 ? s.width : s.width - 5,
            2.4,
          ),
          const Radius.circular(1),
        ),
        Paint()..color = Renk.kemik.withValues(alpha: i < n ? 1 : .3),
      );
    }
  }

  @override
  bool shouldRepaint(_SeriBoya e) => e.gun != gun;
}

/// İçerik yukarı kayınca saat ve pil yazısının altına inen perde.
class _DurumPerdesi extends StatelessWidget {
  final ValueNotifier<double> y;
  const _DurumPerdesi(this.y);
  @override
  Widget build(BuildContext context) {
    final ust = MediaQuery.viewPaddingOf(context).top;
    final h = GokSahne.yukseklik(context);
    return IgnorePointer(
      child: ValueListenableBuilder<double>(
        valueListenable: y,
        builder: (_, v, _) => Opacity(
          opacity: yumusak(v, h - ust - 150, h - ust - 60),
          child: Container(
            height: ust + 14,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: const [Renk.zemin, Renk.zemin, Color(0x000F131A)],
                stops: [0, ust / (ust + 14), 1],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Bugünün antrenmanı. Dokununca Plan'ın listesi, düğmesi oynatıcı.
class AntrenmanKarti extends StatelessWidget {
  const AntrenmanKarti({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final p = context.watch<AppProvider>();
    final a = BugunAntrenman.oku(p);
    final kapanir = p.isPremium && p.canCompleteProgramDay(p.currentProgramDay);
    final alt = a.bitti
        ? context.m('${a.kac} hareketin hepsi bitti', 'All {0} moves done', [
            a.kac,
          ])
        : a.basladi
        ? context.m(
            '${a.kac} hareketten ${a.biten.length}\'${_i(a.biten.length)} bitti',
            '{0} of {1} moves done',
            [a.biten.length, a.kac],
          )
        : context.m('${a.kac} hareket, ${a.dakika} dk', '{0} moves, {1} min', [
            a.kac,
            a.dakika,
          ]);
    return Basilir(
      dokun: () => sekmeyeGit(context, 2, plan: 0),
      gomul: 1,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(Olcu.kenar, 14, Olcu.kenar, 0),
        child: Stack(
          children: [
            Positioned.fill(
              child: CustomPaint(
                painter: const YuzeyBoya(
                  renkler: [Color(0xFF14181F), Color(0xFF14181F)],
                  duraklar: null,
                  isik: 0,
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(Olcu.kartKose),
                  child: const _ElResmi(),
                ),
              ),
            ),
            const Positioned.fill(
              child: IgnorePointer(
                child: CustomPaint(
                  painter: YuzeyBoya(
                    renkler: [Color(0x00000000), Color(0x00000000)],
                    duraklar: null,
                    isik: .24,
                    golge: 0,
                    altKoyu: .3,
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  FractionallySizedBox(
                    widthFactor: .62,
                    child: SiganYazi(
                      planKindLabel(l, a.gun.kind),
                      yazi(27, k: 800, g: 75, sat: 1.04),
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    context.sayi(alt),
                    style: ince(15, const Color(0xFFD2CDC4)),
                  ),
                  const SizedBox(height: 26),
                  if (a.bitti && kapanir)
                    AnaDugme(
                      context.m('Günü kapat', 'Close the day'),
                      yuk: 48,
                      punto: 17,
                      genis: false,
                      dokun: () => gunuTamamla(context),
                    )
                  else if (a.bitti)
                    IkinciDugme(
                      context.m('Bitti, tekrar yap', 'Done, do it again'),
                      simge: acikMi(context, Ozellik.antrenman)
                          ? null
                          : const Simge(
                              Cizim.kilit,
                              boy: 17,
                              renk: Colors.white,
                            ),
                      yuk: 48,
                      punto: 15,
                      kose: Olcu.dugmeKose,
                      dokun: () => antrenmanBaslat(context),
                    )
                  else
                    AnaDugme(
                      a.basladi
                          ? context.m('Devam et', 'Continue')
                          : context.m('Başla', 'Start'),
                      yuk: 48,
                      punto: 17,
                      genis: false,
                      simge: acikMi(context, Ozellik.antrenman)
                          ? null
                          : const Simge(
                              Cizim.kilit,
                              boy: 17,
                              renk: Colors.white,
                            ),
                      dokun: () => antrenmanBaslat(context),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  static String _i(int n) =>
      const {
        1: 'i', 2: 'si', 3: 'ü', 4: 'ü', 5: 'i', 6: 'sı', 7: 'si', 8: 'i', //
        9: 'u', 10: 'u',
      }[n] ??
      'i';
}

/// Bara asılan eller; yazının olduğu yana doğru erir. Sağdan sola dilde
/// yazı sağda durur, resim aynalanıp sola geçer.
class _ElResmi extends StatelessWidget {
  const _ElResmi();
  @override
  Widget build(BuildContext context) => Ayna(
    child: LayoutBuilder(
      builder: (_, c) {
        final en = (c.maxWidth * 1.037).clamp(c.maxHeight * 1.9, 900.0);
        return Stack(
          clipBehavior: Clip.hardEdge,
          children: [
            Positioned(
              right: -16,
              top: -6,
              width: en,
              child: ShaderMask(
                shaderCallback: (r) => const LinearGradient(
                  colors: [
                    Color(0x00FFFFFF),
                    Color(0x0FFFFFFF),
                    Color(0x59FFFFFF),
                    Color(0xCCFFFFFF),
                    Colors.white,
                  ],
                  stops: [.37, .43, .5, .59, .67],
                ).createShader(r),
                blendMode: BlendMode.dstIn,
                child: Image.asset(
                  'assets/gokyuzu/antrenman-el.webp',
                  fit: BoxFit.fitWidth,
                  excludeFromSemantics: true,
                ),
              ),
            ),
          ],
        );
      },
    ),
  );
}

/// Yatış, su, protein: günün üç işi yan yana, her biri tek dokunuş.
class _Uclu extends StatelessWidget {
  const _Uclu();

  @override
  Widget build(BuildContext context) {
    final p = context.watch<AppProvider>();
    final u = p.units;
    final pr = profilOku(p);
    final y = UserProfile.parseTime(pr.bedtime) ?? (23, 0);
    final yatis = y.$1 * 60 + y.$2;
    final kalkis =
        (yatis + (Calculations.dailySleepNeed(pr.age) * 60).round()) % 1440;
    final suHedef = p.waterGoal;
    final suTamam = p.todayWater >= suHedef - .003;
    final menu = bugunMenu(context, p);
    final yenen = yenenProtein(p, menu);
    final hedef = hedefOku(p).proteinG;
    final kalanOgun = [
      for (var i = 0; i < menu.meals.length; i++)
        if (!ogunYendi(p, i)) i,
    ];
    final hizli = u.waterQuickAmounts.first;

    return Kart(
      ic: const EdgeInsets.fromLTRB(6, 16, 6, 14),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _Sutun(
              ad: context.m('Yatış', 'Bedtime'),
              deger: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: AlignmentDirectional.centerStart,
                child: Text(saatGoster(yatis), style: dar(32)),
              ),
              orta: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: AlignmentDirectional.centerStart,
                child: Text(
                  context.m('Kalkış ${saatGoster(kalkis)}', 'Wake {0}', [
                    saatGoster(kalkis),
                  ]),
                  maxLines: 1,
                  style: yazi(12.5, k: 560, renk: Renk.ikinci, sat: 1),
                ),
              ),
              ac: () => yatisYapragi(context),
              dugme: ValueListenableBuilder<bool>(
                valueListenable: bildirimAcik,
                builder: (context, _, _) {
                  final kurulu = hatirlaticiKurulu(p, 'sleep');
                  return IkinciDugme(
                    kurulu
                        ? context.m('Kuruldu', 'Set')
                        : context.m('Hatırlat', 'Remind'),
                    genis: true,
                    kurulu: kurulu,
                    dokun: () => unawaited(
                      hatirlaticiDegistir(context, 'sleep', ac: !kurulu),
                    ),
                  );
                },
              ),
            ),
            const _Cizgi(),
            _Sutun(
              ad: context.m('Su', 'Water'),
              deger: _Olculu(
                p.todayWater,
                (v) => u.waterValue(v),
                '/ ${u.waterTargetValue(suHedef)} ${u.waterUnit}',
              ),
              orta: CentikOlcek(oran: p.todayWater / suHedef, renk: Renk.mavi),
              ac: () => suYapragi(context),
              dugme: IkinciDugme(
                suTamam
                    ? context.m('Tamam', 'Done')
                    : u.flOz
                    ? context.sayi('+${u.waterValue(hizli)} oz')
                    : context.sayi(
                        '+${(hizli * 1000).round()} ${birimL('ml')}',
                      ),
                genis: true,
                tamam: suTamam,
                dokun: suTamam
                    ? () => suYapragi(context)
                    : () => suEkle(context, hizli),
              ),
            ),
            const _Cizgi(),
            _Sutun(
              ad: context.m('Protein', 'Protein'),
              deger: _Olculu(
                yenen,
                (v) => '${v.round()}',
                '/ $hedef ${birimL('g')}',
              ),
              orta: CentikOlcek(oran: yenen / hedef, renk: Renk.toprak),
              ac: () => ogunYapragi(context),
              dugme: IkinciDugme(
                kalanOgun.isEmpty
                    ? context.m('Tamam', 'Done')
                    : context.m('Öğün ekle', 'Add meal'),
                genis: true,
                tamam: kalanOgun.isEmpty,
                dokun: () => ogunYapragi(context),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Olculu extends StatelessWidget {
  final double v;
  final String Function(double) bicim;
  final String son;
  const _Olculu(this.v, this.bicim, this.son);
  @override
  Widget build(BuildContext context) => FittedBox(
    fit: BoxFit.scaleDown,
    alignment: AlignmentDirectional.centerStart,
    child: Row(
      textDirection: TextDirection.ltr,
      crossAxisAlignment: CrossAxisAlignment.baseline,
      textBaseline: TextBaseline.alphabetic,
      children: [
        SayanSayi(v, bicim: bicim, stil: dar(32)),
        const SizedBox(width: 4),
        Text(
          context.sayi(son),
          textDirection: TextDirection.ltr,
          style: yazi(13, k: 560, renk: Renk.ikinci, sat: 1),
        ),
      ],
    ),
  );
}

class _Cizgi extends StatelessWidget {
  const _Cizgi();
  @override
  Widget build(BuildContext context) => Container(
    width: 1.5,
    margin: const EdgeInsets.symmetric(vertical: 4),
    decoration: const BoxDecoration(
      gradient: LinearGradient(colors: [Color(0x0DFFECD6), Color(0x57000000)]),
    ),
  );
}

class _Sutun extends StatelessWidget {
  final String ad;
  final Widget deger, orta, dugme;
  final VoidCallback ac;
  const _Sutun({
    required this.ad,
    required this.deger,
    required this.orta,
    required this.dugme,
    required this.ac,
  });
  @override
  Widget build(BuildContext context) => Expanded(
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 11),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Basilir(
            dokun: ac,
            gomul: 1,
            etiket: ad,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: AlignmentDirectional.centerStart,
                  child: Text(
                    context.sayi(ad),
                    maxLines: 1,
                    style: yazi(14, k: 560, renk: Renk.ikinci, sat: 1.2),
                  ),
                ),
                const SizedBox(height: 6),
                SizedBox(
                  height: 32,
                  child: Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: deger,
                  ),
                ),
                const SizedBox(height: 8),
                SizedBox(height: 16, child: orta),
                const SizedBox(height: 10),
              ],
            ),
          ),
          dugme,
        ],
      ),
    ),
  );
}
