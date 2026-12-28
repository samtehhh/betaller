import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../l10n/app_localizations.dart';
import '../../providers/app_provider.dart';
import '../../utils/daily_targets.dart';
import '../../widgets/discipline_widgets.dart';
import '../kilit.dart';
import '../parcalar.dart';
import '../tema.dart';
import 'plan_parca.dart';
import 'plan_program.dart';

/// On seviye, on bantlık direk. Biten bantlar boyalı, bulunduğun bant
/// günler geçtikçe doluyor. Banda dokununca o seviye solda açılır.
class SeviyeDiregi extends StatefulWidget {
  const SeviyeDiregi({super.key});
  @override
  State<SeviyeDiregi> createState() => _SeviyeDiregiState();
}

class _SeviyeDiregiState extends State<SeviyeDiregi>
    with SingleTickerProviderStateMixin {
  static bool _oynadi = false;
  static const _bant = 44.0;
  static const _yuk = _bant * kProgramLevelCount;
  late final _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1100),
    value: _oynadi ? 1 : 0,
  );
  int? _secili;

  @override
  void initState() {
    super.initState();
    if (!_oynadi) _c.forward();
    _oynadi = true;
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = context.watch<AppProvider>();
    final bitti = p.currentProgramDay >= kProgramDays;
    final gun = p.todayProgramDay;
    final simdi = bitti ? kProgramLevelCount - 1 : programLevelOf(gun);
    final g = p.weeklyPlan.programDay(gun);
    final icinde = p.completedProgramDays.contains(gun) || g.moves.isEmpty
        ? (p.completedProgramDays.contains(gun) ? 1.0 : 0.0)
        : p.programChecksFor(gun).length / g.moves.length;
    final gunler = programDaysOfLevel(simdi);
    final dolu = bitti
        ? 10.0
        : simdi + (gun - gunler.first + icinde) / gunler.length;
    final s = _secili ?? simdi;

    return SizedBox(
      height: _yuk + 62,
      child: Stack(
        children: [
          // Direk, sağda; ekranın üstünden gelir.
          Positioned(
            right: 0,
            top: 0,
            bottom: 0,
            width: 128,
            child: RepaintBoundary(
              child: TweenAnimationBuilder<double>(
                tween: Tween(end: dolu),
                duration: Hareket.uzun,
                curve: Hareket.agir,
                builder: (context, v, _) => CustomPaint(
                  painter: _SeviyeBoya(
                    v,
                    s,
                    _c,
                    MediaQuery.textScalerOf(context),
                    _bant,
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            right: 0,
            top: 24,
            width: 128,
            height: _yuk,
            child: Column(
              children: [
                for (var i = kProgramLevelCount - 1; i >= 0; i--)
                  Expanded(
                    child: Basilir(
                      gomul: 0,
                      secili: i == s,
                      etiket: context.m('Seviye ${i + 1}', 'Level {0}', [
                        i + 1,
                      ]),
                      dokun: () =>
                          setState(() => _secili = i == simdi ? null : i),
                      child: const SizedBox.expand(
                        child: ColoredBox(color: Color(0x00000000)),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          Positioned(
            left: Olcu.kenar,
            right: 136,
            top: 30,
            bottom: 20,
            child: AnimatedSwitcher(
              duration: Hareket.orta,
              switchInCurve: Curves.easeOut,
              layoutBuilder: (a, b) =>
                  Stack(fit: StackFit.expand, children: [...b, ?a]),
              child: _Pano(
                key: ValueKey(s),
                seviye: s,
                simdi: simdi,
                gun: gun,
                bitti: bitti,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Direğin solunda seçili seviyenin yazısı.
class _Pano extends StatelessWidget {
  final int seviye, simdi, gun;
  final bool bitti;
  const _Pano({
    super.key,
    required this.seviye,
    required this.simdi,
    required this.gun,
    required this.bitti,
  });

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final p = context.watch<AppProvider>();
    final bugun = seviye == simdi;
    final ilk = programDaysOfLevel(seviye).first + 1;
    final son = programDaysOfLevel(seviye).last + 1;
    final kalan =
        programDaysOfLevel(simdi).last + 1 - p.completedProgramDays.length;
    final buyuk = bugun ? '${gun + 1}' : '${seviye + 1}';
    final durum = bugun
        ? bitti
              ? context.m(
                  '$kProgramDays günün hepsi bitti',
                  'All {0} days done',
                  [kProgramDays],
                )
              : simdi == kProgramLevelCount - 1
              ? context.m(
                  'Programın bitmesine $kalan gün',
                  '{0} days to the finish',
                  [kalan],
                )
              : context.m(
                  '$kalan gün sonra seviye ${simdi + 2}',
                  kalan == 1 ? '1 day to level {0}' : '{1} days to level {0}',
                  [simdi + 2, kalan],
                )
        : seviye < simdi
        ? context.m('Bu seviyeyi bitirdin', 'You finished this level')
        : context.m(
            '${ilk - 1 - p.completedProgramDays.length} gün sonra buradasın',
            'You get here in {0} days',
            [ilk - 1 - p.completedProgramDays.length],
          );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          bugun
              ? context.m('Programın', 'Your program')
              : context.m('Seviye', 'Level'),
          style: yazi(17, k: 620, sat: 1.2),
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 112,
          child: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: AlignmentDirectional.bottomStart,
            child: Row(
              // "4 / 10" soldan sağa; "/ 70 gün" cümlenin yönünde.
              textDirection: bugun ? null : TextDirection.ltr,
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Transform.translate(
                  offset: Offset(bugun && context.sagdan ? 5 : -5, 0),
                  child: Text(
                    context.sayi(buyuk),
                    textScaler: TextScaler.noScaling,
                    style: yazi(152, k: 850, g: 64, sat: .74),
                  ),
                ),
                Transform.translate(
                  offset: Offset(
                    !bugun
                        ? 0
                        : context.turkce
                        ? -12
                        : context.sagdan
                        ? -8
                        : 0,
                    0,
                  ),
                  child: Text(
                    bugun
                        ? context.m('. gün', '/ {0} days', [kProgramDays])
                        : context.sayi('/ $kProgramLevelCount'),
                    textScaler: TextScaler.noScaling,
                    style: dar(27, g: 72),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          bugun
              ? context.m(
                  'Seviye ${simdi + 1}, ${programLevelName(l, simdi)}',
                  'Level {0}, {1}',
                  [simdi + 1, programLevelName(l, simdi)],
                )
              : programLevelName(l, seviye),
          style: yazi(23, k: 780, g: 76, sat: 1.12),
        ),
        const SizedBox(height: 5),
        Text(context.sayi(durum), style: yazi(16, k: 560, sat: 1.3)),
        if (!bugun) ...[
          const SizedBox(height: 3),
          Text(
            context.m('$ilk. ile $son. gün arası', 'Days {0} to {1}', [
              ilk,
              son,
            ]),
            style: ince(15, const Color(0xFFD2CDC4)),
          ),
        ],
        const SizedBox(height: 16),
        for (final id in const [
          'plank',
          'dead_hang_active',
          'jumping',
        ].take(MediaQuery.textScalerOf(context).scale(10) > 11.5 ? 2 : 3))
          if (moveDose(id, level: seviye) case final d?)
            Padding(
              padding: const EdgeInsets.only(bottom: 7),
              child: Text.rich(
                TextSpan(
                  children: [
                    if (acikMi(context, Ozellik.antrenman))
                      TextSpan(
                        text: context.sayi('${dozYaz(context, d)}  '),
                        style: yazi(16, k: 720, g: 88, sat: 1.25),
                      ),
                    TextSpan(text: hareketAdi(context, id)),
                  ],
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: ince(15, const Color(0xFFD2CDC4)),
              ),
            ),
        const Spacer(),
        IkinciDugme(
          context.m('Günlerini gör', 'See its days'),
          yuk: 46,
          punto: 15,
          dokun: () => seviyeYapragi(context, seviye),
        ),
      ],
    );
  }
}

/// Seviyenin yedi günü; güne dokununca hareketleri açılır.
Future<void> seviyeYapragi(BuildContext context, int seviye) {
  final l = AppLocalizations.of(context)!;
  final p = context.read<AppProvider>();
  final gunler = programDaysOfLevel(seviye);
  final ilk = gunler.first + 1, son = gunler.last + 1;
  return yaprakAc(
    context,
    baslikYazi: context.m(
      'Seviye ${seviye + 1}, ${programLevelName(l, seviye)}',
      'Level {0}, {1}',
      [seviye + 1, programLevelName(l, seviye)],
    ),
    altYazi: context.m('$ilk. ile $son. gün arası', 'Days {0} to {1}', [
      ilk,
      son,
    ]),
    yap: (c) => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final i in gunler)
          () {
            final d = p.weeklyPlan.programDay(i);
            final bitti = p.completedProgramDays.contains(i);
            return Satir(
              cizgi: i + 1 != ilk,
              enAz: 66,
              bas: SizedBox(
                width: 38,
                child: Text(context.sayi('${i + 1}'), style: dar(27, g: 70)),
              ),
              ad: planKindLabel(l, d.kind),
              alt: hareketDakika(c, d.moves),
              ok: !bitti,
              son: bitti ? const Tik(acik: true, boy: 24) : null,
              dokun: () => programGunuYapragi(c, d),
            );
          }(),
      ],
    ),
  );
}

class _SeviyeBoya extends CustomPainter {
  final double dolu;
  final int secili;
  final Animation<double> giris;
  final TextScaler olcek;
  final double bant;
  _SeviyeBoya(this.dolu, this.secili, this.giris, this.olcek, this.bant)
    : super(repaint: Listenable.merge([Doku.degisti, giris]));

  @override
  void paint(Canvas canvas, Size s) {
    const ust = 24.0, en = 54.0;
    final x = s.width - Olcu.kenar - en;
    final yuk = bant * kProgramLevelCount;
    final v = dolu * Hareket.agir.transform(giris.value);
    canvas.drawRect(
      Rect.fromLTWH(x - 6, ust, en, yuk + 10),
      Paint()
        ..color = const Color(0x73000000)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 9),
    );
    canvas.save();
    canvas.clipRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(x, ust, en, yuk),
        const Radius.circular(5),
      ),
    );
    for (var i = 0; i < kProgramLevelCount; i++) {
      final y = ust + yuk - (i + 1) * bant;
      dikeyBant(
        canvas,
        Rect.fromLTWH(x, y, en, bant + .5),
        i,
        boya: (v - i).clamp(0.0, 1.0),
      );
      if (i > 0) {
        canvas.drawRect(
          Rect.fromLTWH(x, y + bant - .75, en, 1.5),
          Paint()..color = const Color(0x730F131A),
        );
      }
    }
    canvas.restore();
    for (var i = 0; i < kProgramLevelCount; i++) {
      final y = ust + yuk - (i + .5) * bant;
      final sec = i == secili;
      final t = TextPainter(
        text: TextSpan(
          text: '${i + 1}',
          style: yazi(
            sec ? 21 : 15,
            k: sec ? 850 : 600,
            g: sec ? 74 : 100,
            sat: 1,
            renk: sec
                ? Renk.kemik
                : i < dolu
                ? const Color(0xFFE3DED4)
                : const Color(0xB3F3ECE0),
          ),
        ),
        textDirection: TextDirection.ltr,
        textScaler: olcek,
      )..layout();
      t.paint(canvas, Offset(x - 22 - t.width, y - t.height / 2));
      canvas.drawRect(
        Rect.fromLTWH(x - 14, y - .75, sec ? 14 : 8, sec ? 2.5 : 1.5),
        Paint()..color = Renk.kemik.withValues(alpha: sec ? 1 : .5),
      );
    }
    // Bugün: boyanın geldiği yer.
    if (dolu < kProgramLevelCount) {
      final y = ust + yuk - v * bant;
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(x - 8, y - 2, en + 8 + Olcu.kenar, 4),
          const Radius.circular(2),
        ),
        Paint()..color = Renk.mor2,
      );
    }
  }

  @override
  bool shouldRepaint(_SeviyeBoya e) =>
      e.dolu != dolu || e.secili != secili || e.bant != bant;
}
