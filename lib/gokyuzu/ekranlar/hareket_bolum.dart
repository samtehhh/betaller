import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../l10n/app_localizations.dart';
import '../../models/routine.dart';
import '../../providers/app_provider.dart';
import '../../utils/daily_targets.dart';
import '../../utils/haptics.dart';
import '../../utils/localized_data.dart';
import '../parcalar.dart';
import '../tema.dart';
import 'hareket_alet.dart';
import 'hareket_ortak.dart';

/// Dozun ölçüleri yan yana: süre, dinlenme, zorluk.
class Kunye extends StatelessWidget {
  final Routine r;
  final MoveDose? doz;
  final SetOlcusu? olcu;
  const Kunye({
    super.key,
    required this.r,
    required this.doz,
    required this.olcu,
  });

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final d = doz;
    final hepsi = <(String, String)>[
      if (d != null) ...[
        (
          context.m('Toplam', 'Total'),
          '${d.minutes}\u00A0${context.m('dk', 'min')}',
        ),
        if (d.sets > 1)
          (
            context.m('Set arası', 'Between sets'),
            '${d.restSeconds}\u00A0${context.m('sn', 's')}',
          ),
      ] else if (r.duration.isNotEmpty)
        (context.m('Süre', 'Time'), localizedDuration(l, r.duration)),
      (context.m('Zorluk', 'Difficulty'), zorlukAdi(l, r.difficulty)),
    ];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: Olcu.kenar),
      child: Row(
        children: [
          for (var i = 0; i < hepsi.length; i++) ...[
            if (i > 0)
              Container(
                width: 1,
                height: 46,
                margin: const EdgeInsetsDirectional.only(end: 14),
                color: const Color(0x24FFECD6),
              ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsetsDirectional.only(end: 8),
                    child: TekSatir(
                      hepsi[i].$1,
                      yazi(14, k: 560, renk: Renk.ikinci, sat: 1.2),
                    ),
                  ),
                  const SizedBox(height: 5),
                  Padding(
                    padding: const EdgeInsetsDirectional.only(end: 8),
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: AlignmentDirectional.centerStart,
                      child: Text(
                        context.sayi(hepsi[i].$2),
                        style: dar(27, g: 72),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Yapılış adımları. Dokunulan adım büyür, ötekiler geri çekilir.
class Adimlar extends StatefulWidget {
  final List<String> adimlar;
  const Adimlar(this.adimlar, {super.key});
  @override
  State<Adimlar> createState() => _AdimlarState();
}

class _AdimlarState extends State<Adimlar> {
  int _acik = 0;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(Olcu.kenar, 10, Olcu.kenar, 0),
    child: Column(
      children: [
        for (var i = 0; i < widget.adimlar.length; i++)
          Semantics(
            button: true,
            selected: i == _acik,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () {
                if (i == _acik) return;
                Haptics.select();
                setState(() => _acik = i);
              },
              child: _adim(i),
            ),
          ),
      ],
    ),
  );

  Widget _adim(int i) => TweenAnimationBuilder<double>(
    tween: Tween(end: i == _acik ? 1 : 0),
    duration: Hareket.orta,
    curve: Hareket.agir,
    builder: (_, v, _) {
      final renk = Color.lerp(const Color(0xFFA5A6A8), Renk.kemik, v)!;
      return Container(
        constraints: const BoxConstraints(minHeight: 52),
        padding: EdgeInsets.symmetric(vertical: 8 + 5 * v),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 48,
              child: Text(
                context.sayi('${i + 1}'),
                style: dar(28 + 22 * v, renk: renk, sat: .92),
              ),
            ),
            Expanded(
              child: Padding(
                padding: EdgeInsets.only(top: 3 + 2 * v),
                child: Text(
                  context.sayi(widget.adimlar[i]),
                  style: yazi(
                    16 + 4 * v,
                    k: 440 + 160 * v,
                    renk: renk,
                    sat: 1.32,
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    },
  );
}

class Hatalar extends StatelessWidget {
  final String ad;
  final List<String> l;
  const Hatalar(this.ad, this.l, {super.key});
  @override
  Widget build(BuildContext context) => l.isEmpty
      ? const SizedBox()
      : Kart(
          dis: const EdgeInsets.fromLTRB(Olcu.kenar, 24, Olcu.kenar, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(context.sayi(ad), style: baslik(22)),
              for (final m in l)
                Padding(
                  padding: const EdgeInsets.only(top: 14),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Padding(
                        padding: EdgeInsets.only(top: 1),
                        child: Simge(
                          Cizim.kapat,
                          boy: 20,
                          kalin: 2.4,
                          renk: Renk.toprak,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          context.sayi(m),
                          style: yazi(16, sat: 1.36),
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        );
}

class Ipucu extends StatelessWidget {
  final String ad, metin;
  const Ipucu(this.ad, this.metin, {super.key});
  @override
  Widget build(BuildContext context) => metin.isEmpty
      ? const SizedBox()
      : Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            BolumBasi(ad),
            Paragraf(metin, boy: 18, renk: Renk.kemik),
          ],
        );
}

class Paragraf extends StatelessWidget {
  final String metin;
  final double boy;
  final Color renk;
  const Paragraf(
    this.metin, {
    super.key,
    this.boy = 16,
    this.renk = Renk.ikinci,
  });
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(Olcu.kenar, 10, Olcu.kenar, 0),
    child: Text(context.sayi(metin), style: yazi(boy, renk: renk, sat: 1.45)),
  );
}

class Kaslar extends StatelessWidget {
  final List<String> l;
  const Kaslar(this.l, {super.key});
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(Olcu.kenar, 12, Olcu.kenar, 0),
    child: Wrap(
      spacing: 22,
      runSpacing: 8,
      children: [
        for (final k in l)
          Text(context.sayi(k), style: dar(27, g: 72, renk: Renk.toprak)),
      ],
    ),
  );
}

/// Bu hareketin 10 seviyedeki yükü: her bandın boyu o seviyenin toplam
/// tekrarı ya da saniyesi. Bulunduğun seviye mor, geçtiklerin boyalı.
class DozArtisi extends StatelessWidget {
  final String id;
  const DozArtisi(this.id, {super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.watch<AppProvider>();
    final l = [for (var i = 0; i < 10; i++) moveDose(id, level: i)!];
    if (l.first.volume == l.last.volume) return const SizedBox();
    final simdi = currentProgramLevel(p.completedProgramDays);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        BolumBasi(
          context.m('Seviyen arttıkça', 'As you level up'),
          alt: context.m(
            '${simdi + 1}. seviyedesin: ${dozKisa(context, l[simdi])}',
            'You are on level {0}: {1}',
            [simdi + 1, dozKisa(context, l[simdi])],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(Olcu.kenar, 16, Olcu.kenar, 0),
          child: TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: 1),
            duration: const Duration(milliseconds: 800),
            curve: Hareket.agir,
            builder: (_, v, _) => Ayna(
              child: CustomPaint(
                size: const Size(double.infinity, 92),
                painter: _ArtisBoya(
                  [for (final d in l) d.volume / l.last.volume],
                  simdi,
                  v,
                ),
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(Olcu.kenar, 9, Olcu.kenar, 0),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  context.m(
                    '1. seviye ${dozKisa(context, l.first)}',
                    'Level 1 {0}',
                    [dozKisa(context, l.first)],
                  ),
                  style: yazi(14, k: 560, renk: Renk.ikinci, sat: 1.2),
                ),
              ),
              Text(
                context.m(
                  '10. seviye ${dozKisa(context, l.last)}',
                  'Level 10 {0}',
                  [dozKisa(context, l.last)],
                ),
                style: yazi(14, k: 560, renk: Renk.ikinci, sat: 1.2),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ArtisBoya extends CustomPainter {
  final List<double> o;
  final int simdi;
  final double v;
  const _ArtisBoya(this.o, this.simdi, this.v);

  @override
  void paint(Canvas canvas, Size z) {
    const ara = 5.0;
    final en = (z.width - ara * (o.length - 1)) / o.length;
    for (var i = 0; i < o.length; i++) {
      final g = ((v * 1.5) - i * .05).clamp(0.0, 1.0);
      final h = z.height * o[i] * g;
      final r = Rect.fromLTWH(i * (en + ara), z.height - h, en, h);
      final (a, b) = i == simdi
          ? (const Color(0xFF8A4BF2), Renk.mor)
          : i < simdi
          ? i.isEven
                ? (const Color(0xFF2F6FCB), const Color(0xFF1F55A8))
                : (const Color(0xFFF6F0E4), const Color(0xFFD9CFBC))
          : (const Color(0xFF333C4A), const Color(0xFF28303C));
      canvas.drawRRect(
        RRect.fromRectAndCorners(
          r,
          topLeft: const Radius.circular(3),
          topRight: const Radius.circular(3),
        ),
        Paint()
          ..shader = LinearGradient(
            begin: Alignment.topRight,
            end: Alignment.bottomLeft,
            colors: [a, b],
          ).createShader(r),
      );
    }
  }

  @override
  bool shouldRepaint(_ArtisBoya e) => e.v != v || e.simdi != simdi;
}
