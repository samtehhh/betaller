import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/height_record.dart';
import '../../providers/app_provider.dart';
import '../../utils/num_format.dart';
import '../../utils/units.dart';
import '../eylem.dart';
import '../gun.dart';
import '../ilk_gun_veri.dart';
import '../parcalar.dart';
import '../tema.dart';
import '../yollar.dart';
import 'ilk_gun.dart';

/// Kaydın ardından gösterilen farklar. Hepsi kişinin kendi kayıtlarından.
class OlcSonucu {
  final double cm;
  final DateTime gun;
  final bool bugun;

  /// (fark cm, kaç gün önce, ilk ölçüm mü, o ölçümün günü)
  final List<(double, int, bool, DateTime)> farklar;
  final double tahminFarki;
  final double tahmin;
  final bool ilk;

  const OlcSonucu({
    required this.cm,
    required this.gun,
    required this.bugun,
    required this.farklar,
    required this.tahminFarki,
    required this.tahmin,
    required this.ilk,
  });

  factory OlcSonucu.hesapla({
    required double cm,
    required DateTime gun,
    required bool bugun,
    required List<HeightRecord> once,
    required double eskiTahmin,
    required double yeniTahmin,
  }) {
    final l = <(DateTime, double)>[];
    for (final r in once) {
      final t = DateTime.tryParse(r.date);
      if (t != null && t.isBefore(gun)) l.add((t, r.height));
    }
    int gunFark(DateTime t) => (gun.difference(t).inHours / 24).round();
    double fark(double h) => ((cm - h) * 10).round() / 10;
    final f = <(double, int, bool, DateTime)>[];
    if (l.isNotEmpty) {
      final son = l.last;
      f.add((fark(son.$2), gunFark(son.$1), false, son.$1));
      // Son ölçüm çok yeniyse geçen ay, yoksa ilk ölçüm yanına gelir.
      final ay = l
          .where((e) => gunFark(e.$1) >= 25 && gunFark(e.$1) <= 45)
          .lastOrNull;
      if (gunFark(son.$1) < 20 && ay != null && ay != l.first) {
        f.add((fark(ay.$2), gunFark(ay.$1), false, ay.$1));
      } else if (l.length > 1) {
        f.add((fark(l.first.$2), gunFark(l.first.$1), true, l.first.$1));
      }
    }
    return OlcSonucu(
      cm: cm,
      gun: gun,
      bugun: bugun,
      farklar: f,
      tahminFarki: yeniTahmin - eskiTahmin,
      tahmin: yeniTahmin,
      ilk: l.isEmpty && bugun,
    );
  }
}

class OlcSonucPaneli extends StatelessWidget {
  final OlcSonucu s;
  const OlcSonucPaneli(this.s, {super.key});

  String _goreYaz(BuildContext c, (double, int, bool, DateTime) f) {
    final n = f.$2;
    if (f.$3) {
      final b = aydanBeri(c, f.$4, s.gun);
      return c.turkce ? b : kucukBas(b);
    }
    if (n == 1) return c.m('düne göre', 'vs yesterday');
    if (n < 14) return c.m('$n gün öncesine göre', 'vs {0} days ago', [n]);
    if (n < 25) {
      final h = (n / 7).round();
      return c.m('$h hafta öncesine göre', 'vs {0} weeks ago', [h]);
    }
    if (n <= 45) return c.m('geçen aya göre', 'vs last month');
    final a = (n / 30.4).round();
    return c.m('$a ay öncesine göre', 'vs {0} months ago', [a]);
  }

  @override
  Widget build(BuildContext context) {
    final p = context.watch<AppProvider>();
    final u = p.units;
    final yetiskin = (p.profile?.age ?? 16) >= 21;

    final kutular = <Widget>[
      if (s.ilk) ...[
        _Kutu(
          deger: p.peerPercentile.toDouble(),
          bicim: (v) => '${v.round()}${context.m('.', '')}',
          alt: context.m(
            'sıradasın, 100 yaşıtının arasında',
            'out of 100 people your age, shortest to tallest',
          ),
        ),
        _Kutu(
          deger: s.tahmin,
          bicim: (v) => u.imperialHeight ? u.formatHeight(v) : v.fixedL(1),
          alt: yetiskin
              ? context.m(
                  'cm, ulaşabileceğin boy',
                  u.imperialHeight
                      ? 'the height you can reach'
                      : 'cm, the height you can reach',
                )
              : u.imperialHeight
              ? context.m('21 yaşındaki tahminin', 'your estimate at 21')
              : context.m(
                  'cm, 21 yaşındaki tahminin',
                  'cm, your estimate at 21',
                ),
        ),
      ] else
        for (final f in s.farklar)
          _Kutu(
            deger: u.heightNumber(f.$1),
            bicim: (v) => isaretli(v),
            alt: '${u.heightLabel}, ${_goreYaz(context, f)}',
          ),
    ];

    String? not;
    if (!s.bugun) {
      not = context.m(
        '${gunAy(context, s.gun)} gününe ${u.formatHeight(s.cm)} yazıldı.',
        '{0} saved for {1}.',
        [u.formatHeight(s.cm), gunAy(context, s.gun)],
      );
    } else if (!s.ilk && s.tahminFarki >= .05) {
      final f = u.formatHeightAmount(s.tahminFarki);
      final t = u.formatHeight(s.tahmin);
      not = yetiskin
          ? context.m(
              'Ulaşabileceğin boy $f arttı, şimdi $t.',
              'The height you can reach went up {0} to {1}.',
              [f, t],
            )
          : context.m(
              '21 yaş tahminin $f arttı, şimdi $t.',
              'Your estimate at 21 went up {0} to {1}.',
              [f, t],
            );
    } else if (!s.ilk && s.tahminFarki <= -.05 && DateTime.now().hour < 12) {
      final t = u.formatHeight(s.tahmin);
      not = yetiskin
          ? context.m(
              'Bu ölçümle ulaşabileceğin boy $t oldu.',
              'With this reading the height you can reach is {0}.',
              [t],
            )
          : context.m(
              'Bu ölçümle 21 yaş tahminin $t oldu.',
              'With this reading your estimate at 21 is {0}.',
              [t],
            );
    } else if (s.farklar.isNotEmpty &&
        s.farklar.first.$1 < 0 &&
        DateTime.now().hour >= 12) {
      not = context.m(
        'Boy akşama doğru biraz kısalır. Sabah ölçersen farkı görürsün.',
        'Height drops a little by evening. Measure in the morning to compare.',
      );
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (kutular.isNotEmpty)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (var i = 0; i < kutular.length; i++) ...[
                if (i > 0) const SizedBox(width: 16),
                Expanded(child: kutular[i]),
              ],
            ],
          ),
        if (not != null) ...[
          const SizedBox(height: 12),
          Text(
            context.sayi(
              not.replaceAll(' ${birimL('cm')}', '\u00A0${birimL('cm')}'),
            ),
            style: ince(15.5),
          ),
        ],
        const SizedBox(height: 20),
        const _Dugmeler(),
      ],
    );
  }
}

class _Dugmeler extends StatelessWidget {
  const _Dugmeler();
  @override
  Widget build(BuildContext context) => Row(
    children: [
      IkinciDugme(
        context.m('Bitti', 'Done'),
        yuk: 56,
        en: 104,
        punto: 17,
        kose: Olcu.dugmeKose,
        dokun: () => Navigator.maybePop(context),
      ),
      const SizedBox(width: 10),
      Expanded(
        child: AnaDugme(
          context.m('Boyuma bak', 'See my height'),
          dokun: () => sekmeyeGit(context, 1),
        ),
      ),
    ],
  );
}

/// İlk günün deneyinde kaydedilen ölçüm.
class DeneySonucu {
  final double aksam;

  /// Akşam ölçümünde null.
  final double? sabah;

  /// Akşamdan sonra yeniden ölçeceği saat.
  final DateTime? kalkis;

  /// Sabahtan sonraki haftalık ölçümün günü.
  final DateTime? sonraki;

  const DeneySonucu.aksam({required this.aksam, required this.kalkis})
    : sabah = null,
      sonraki = null;
  const DeneySonucu.sabah({
    required this.aksam,
    required double this.sabah,
    required DateTime this.sonraki,
  }) : kalkis = null;
}

class DeneySonucPaneli extends StatelessWidget {
  final DeneySonucu s;
  const DeneySonucPaneli(this.s, {super.key});

  @override
  Widget build(BuildContext context) {
    final u = context.watch<AppProvider>().units;
    final sabah = s.sabah;
    final onda = sabah == null ? 0 : geceOnda(u, s.aksam, sabah);
    final n = s.sonraki;
    final hafta = n == null
        ? ''
        : context.m(
            'Sıradaki ölçümün ${gunAyHafta(context, n)} sabahı.',
            'Your next reading is on the morning of {0}.',
            [gunAyHafta(context, n)],
          );

    Widget sayi(String ad, double cm) => MediaQuery.withClampedTextScaling(
      maxScaleFactor: 1.1,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.baseline,
        textBaseline: TextBaseline.alphabetic,
        children: [
          Text(
            context.sayi(ad),
            style: yazi(15, renk: const Color(0xFFD2CDC4)),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: AlignmentDirectional.bottomEnd,
              child: Text(context.sayi(boyInce(u, cm)), style: dar(26)),
            ),
          ),
        ],
      ),
    );

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (sabah == null) ...[
          Text(
            context
                .m(
                  'Akşam boyun ${boyInceBirim(u, s.aksam)}',
                  'You\'re {0} at bedtime',
                  [boyInceBirim(u, s.aksam)],
                )
                .replaceAll(' ${birimL('cm')}', '\u00A0${birimL('cm')}'),
            style: baslik(26),
          ),
          const SizedBox(height: 6),
          Text(
            context.m(
              'Sabah kalkar kalkmaz yeniden ölç, uykunda ne kadar uzadığını göreceksin.',
              'Measure again as soon as you get up and see how much you grew in your sleep.',
            ),
            style: ince(16),
          ),
        ] else if (onda <= 0) ...[
          Text(context.sayi(farkYokSozu(context, u, onda)), style: baslik(26)),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(child: sayi(context.m('Akşam', 'Evening'), s.aksam)),
              const SizedBox(width: 28),
              Expanded(child: sayi(context.m('Sabah', 'Morning'), sabah)),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            context.sayi('${ilkDakikaSozu(context)} $hafta'),
            style: ince(15.5),
          ),
        ] else ...[
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                flex: 9,
                child: _Kutu(
                  deger: onda / 10,
                  bicim: (v) => ondaYaz(u, (v * 10).round()),
                  alt: context.m(
                    'dün gece uykunda geri geldi',
                    'came back in your sleep',
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                flex: 7,
                child: Column(
                  children: [
                    sayi(context.m('Akşam', 'Evening'), s.aksam),
                    const SizedBox(height: 8),
                    sayi(context.m('Sabah', 'Morning'), sabah),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(context.sayi(hafta), style: ince(15.5)),
        ],
        const SizedBox(height: 20),
        if (sabah == null)
          ValueListenableBuilder(
            valueListenable: bildirimAcik,
            builder: (context, acik, _) {
              final k = s.kalkis;
              final bitti = context.m('Bitti', 'Done');
              if (acik || k == null) {
                return AnaDugme(
                  bitti,
                  dokun: () => Navigator.maybePop(context),
                );
              }
              return Row(
                children: [
                  IkinciDugme(
                    bitti,
                    yuk: 56,
                    en: 104,
                    punto: 17,
                    kose: Olcu.dugmeKose,
                    dokun: () => Navigator.maybePop(context),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: AnaDugme(
                      context.m('Sabah hatırlat', 'Remind me'),
                      dokun: () => ilkGunHatirlat(context),
                    ),
                  ),
                ],
              );
            },
          )
        else
          const _Dugmeler(),
      ],
    );
  }
}

/// "+0,4" / "−0,3" / "0,0"
String isaretli(double v) {
  final y = (v * 10).round() / 10;
  final s = y.abs().fixedL(1);
  return y > 0
      ? '+$s'
      : y < 0
      ? '−$s'
      : s;
}

/// Boyu yalnız sayı olarak yazar: "167,4" ya da 5'5½".
String boySayi(UnitPrefs u, double cm) =>
    u.imperialHeight ? u.formatHeight(cm) : cm.fixedL(1);

class _Kutu extends StatelessWidget {
  final double deger;
  final String Function(double) bicim;
  final String alt;
  const _Kutu({required this.deger, required this.bicim, required this.alt});

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      FittedBox(
        fit: BoxFit.scaleDown,
        child: TweenAnimationBuilder<double>(
          tween: Tween(begin: 0, end: 1),
          duration: const Duration(milliseconds: 900),
          curve: const Interval(.2, 1, curve: Hareket.agir),
          builder: (_, t, _) => Text(
            bicim(deger > 20 ? deger - 6 * (1 - t) : deger * t),
            maxLines: 1,
            textDirection: TextDirection.ltr,
            style: dar(54, k: 850, g: 64),
          ),
        ),
      ),
      const SizedBox(height: 3),
      Text(
        context.sayi(alt),
        style: yazi(15, renk: const Color(0xFFD2CDC4), sat: 1.25),
      ),
    ],
  );
}
