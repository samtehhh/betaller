import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../data/recipes.dart';
import '../../utils/haptics.dart';
import '../../utils/num_format.dart';
import '../../utils/saat.dart';
import '../ekranlar/bildirim_saat.dart' show GunGogu;
import '../ekranlar/fotolar.dart' show yemekFoto;
import '../ekranlar/olc_direk.dart';
import '../parcalar.dart';
import '../tema.dart';
import 'durum.dart';
import 'ortak.dart';
import 'sayfa_ritim_saat.dart';

/// Uygulamanın kendi tariflerinden tabaklar; ikinci değer tabağın fotoğraftaki
/// yeri.
const _tabaklar = <(String, Alignment, double)>[
  ('menemen', Alignment(.02, -.05), 1.25),
  ('turkey_meatballs', Alignment(-.05, 0), 1.1),
  ('protein_oatmeal', Alignment(.05, .1), 1.05),
  ('salmon_quinoa_bowl', Alignment(.75, 0), 1.0),
  ('cheese_omelette_mushroom', Alignment(0, .2), 1.05),
  ('beef_stir_fry', Alignment(.05, .2), 1.15),
  ('huevos_rancheros', Alignment(.1, -.1), 1.0),
  ('paneer_spinach', Alignment(-.05, .15), 1.1),
];

class _Tabak extends StatelessWidget {
  final int i;
  final double cap;
  final double saydam;
  const _Tabak(this.i, {required this.cap, this.saydam = 1});
  @override
  Widget build(BuildContext context) {
    final (id, yer, buyut) = _tabaklar[i];
    return ClipOval(
      child: SizedBox(
        width: cap,
        height: cap,
        child: Transform.scale(
          scale: buyut,
          child: Image.asset(
            yemekFoto(id),
            fit: BoxFit.cover,
            alignment: yer,
            cacheHeight: 260,
            opacity: saydam == 1 ? null : AlwaysStoppedAnimation(saydam),
            excludeFromSemantics: true,
          ),
        ),
      ),
    );
  }
}

/// "Bilmiyorum" denince kapanan alt bölüm; yerini karşılık alır.
class _Acilir extends StatelessWidget {
  final bool acik;
  final Widget child;
  const _Acilir({required this.acik, required this.child});
  @override
  Widget build(BuildContext context) => AnimatedSize(
    duration: MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : const Duration(milliseconds: 320),
    curve: Hareket.agir,
    alignment: Alignment.topCenter,
    child: acik ? child : const SizedBox(width: double.infinity),
  );
}

/// Kısa ekranda cetvelin altındaki boş pay kapansın.
class _Cetvel extends StatelessWidget {
  final Widget child;
  const _Cetvel({required this.child});
  @override
  Widget build(BuildContext context) => Align(
    heightFactor: kisaEkran(context) ? .8 : 1,
    alignment: Alignment.topCenter,
    child: child,
  );
}

/// Cevabı "Emin değilim" olan sorunun çizimi: yeri durur, sönük bekler.
class _Bekleyen extends StatelessWidget {
  final bool acik;
  final Widget child;
  const _Bekleyen(this.acik, {required this.child});
  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    excluding: acik,
    child: AnimatedOpacity(
      opacity: acik ? .26 : 1,
      duration: MediaQuery.disableAnimationsOf(context)
          ? Duration.zero
          : const Duration(milliseconds: 260),
      child: child,
    ),
  );
}

// ─────────────────────────────────────────────────────────────────────────
// Öğünler
// ─────────────────────────────────────────────────────────────────────────

/// Kaç öğün, günün neresinde, saat kaçta. Tabağa da saate de dokununca o
/// öğünün saati açılır.
class OgunSayfasi extends StatelessWidget {
  final BaslangicDurum d;
  const OgunSayfasi(this.d, {super.key});

  /// Eskisi gibi: yaprak nasıl kapanırsa kapansın seçilen saat yazılır.
  Future<void> _duzenle(BuildContext context, int i) async {
    final dk = ValueNotifier(d.ogunDk(i));
    await yaprakAc<void>(
      context,
      baslikYazi: d.l.obMealLabel('${i + 1}'),
      yap: (c) => ValueListenableBuilder<int>(
        valueListenable: dk,
        builder: (c, v, _) => Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SaatSirasi(dk: v, sec: (y) => dk.value = y, punto: 88),
            const SizedBox(height: 14),
            GunSeridi(dk: v, sec: (y) => dk.value = y, yuk: 132),
            const SizedBox(height: 20),
            AnaDugme(d.l.save, dokun: () => Navigator.pop(c)),
          ],
        ),
      ),
    );
    d.ogunSec(i, dk.value);
    // Kapanan yaprak son karelerinde hâlâ dinler.
    Future<void>.delayed(const Duration(seconds: 1), dk.dispose);
  }

  @override
  Widget build(BuildContext context) {
    final l = d.l;
    final n = d.ogunler.length;
    final kisa = kisaEkran(context);
    final sutun = n == 2 || n == 4 ? 2 : 3;
    return SoruSayfasi(
      baslik_: l.obMealsTitle,
      alt: l.obMealsSubtitle,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              for (final k in kOgunSaatleri.keys) ...[
                if (k != 2) const SizedBox(width: 8),
                Expanded(
                  child: _Kac(
                    k,
                    secili: k == n,
                    okunan: l.obMealsCount('$k'),
                    dokun: () => d.ogunSayisiSec(k),
                  ),
                ),
              ],
            ],
          ),
          SizedBox(height: kisa ? 10 : 16),
          _OgunGunu(d, dokun: (i) => _duzenle(context, i)),
          const SizedBox(height: 6),
          BilmiyorumSatiri(
            ad: l.obMealsUnknown,
            secili: d.ogunBilinmiyor,
            sec: d.ogunBilinmiyorSec,
          ),
          Karsilik(d.ogunBilinmiyor ? l.obMealsUnknownReply : null, ust: 8),
          _Acilir(
            acik: !d.ogunBilinmiyor,
            child: Padding(
              padding: const EdgeInsets.only(top: 6, bottom: 14),
              child: Column(
                children: [
                  for (var s = 0; s * sutun < n; s++)
                    Padding(
                      padding: EdgeInsets.only(top: s == 0 ? 0 : 8),
                      child: Row(
                        children: [
                          for (var k = 0; k < sutun; k++) ...[
                            if (k > 0) const SizedBox(width: 8),
                            Expanded(
                              child: s * sutun + k < n
                                  ? _OgunSaati(
                                      key: ValueKey('ogun-${s * sutun + k}'),
                                      iri: n < 5 && !kisa,
                                      genis: sutun == 2,
                                      ad: l.obMealLabel('${s * sutun + k + 1}'),
                                      saat: saatGosterMetin(
                                        d.ogunler[s * sutun + k],
                                      ),
                                      dokun: () =>
                                          _duzenle(context, s * sutun + k),
                                    )
                                  : const SizedBox(),
                            ),
                          ],
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Kac extends StatelessWidget {
  final int n;
  final bool secili;
  final String okunan;
  final VoidCallback dokun;
  const _Kac(
    this.n, {
    required this.secili,
    required this.okunan,
    required this.dokun,
  });

  @override
  Widget build(BuildContext context) => Basilir(
    key: ValueKey('ogun-sayisi-$n'),
    etiket: okunan,
    secili: secili,
    titre: false,
    dokun: () {
      Haptics.select();
      dokun();
    },
    child: TweenAnimationBuilder<double>(
      tween: Tween(end: secili ? 1 : 0),
      duration: MediaQuery.disableAnimationsOf(context)
          ? Duration.zero
          : const Duration(milliseconds: 260),
      curve: Hareket.agir,
      builder: (_, v, _) => CustomPaint(
        painter: YuzeyBoya(
          renkler: [
            Color.lerp(const Color(0xFF2A3240), const Color(0xFFFBF6EC), v)!,
            Color.lerp(const Color(0xFF212833), const Color(0xFFE9E0CF), v)!,
          ],
          duraklar: null,
          kose: 16,
          isik: .16 + .74 * v,
          golge: .3,
          altKoyu: .2,
        ),
        child: SizedBox(
          height: kisaEkran(context) ? 58 : 72,
          child: Center(
            child: ExcludeSemantics(
              child: Text(
                '$n',
                textScaler: TextScaler.noScaling,
                style: dar(
                  kisaEkran(context) ? 36 : 44,
                  k: 850,
                  renk: Color.lerp(Renk.kemik, Renk.murekkep, v)!,
                ),
              ),
            ),
          ),
        ),
      ),
    ),
  );
}

class _OgunSaati extends StatelessWidget {
  final String ad, saat;
  final VoidCallback dokun;

  /// Az öğünde karo büyür.
  final bool iri, genis;
  const _OgunSaati({
    super.key,
    required this.iri,
    required this.genis,
    required this.ad,
    required this.saat,
    required this.dokun,
  });

  @override
  Widget build(BuildContext context) => Basilir(
    etiket: '$ad, $saat',
    dokun: dokun,
    child: CustomPaint(
      painter: const YuzeyBoya(
        renkler: [Color(0xFF2E3643), Renk.tus],
        duraklar: null,
        kose: Olcu.dugmeKose,
        isik: .2,
        golge: .3,
        altKoyu: .2,
      ),
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(
          14,
          iri ? 12 : 8,
          10,
          iri ? 11 : 8,
        ),
        child: ExcludeSemantics(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  context.sayi(ad),
                  maxLines: 1,
                  style: ince(iri ? 15 : 14),
                ),
              ),
              Row(
                children: [
                  Expanded(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: AlignmentDirectional.centerStart,
                      child: Text(
                        context.sayi(saat),
                        style: dar(
                          iri ? (genis ? 34 : 30) : 28,
                          g: 72,
                          sat: 1.1,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 6),
                  const Simge(Cizim.kalem, boy: 17, renk: Renk.ikinci),
                ],
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

/// Bir günün göğü (02:00'den 02:00'ye) ve üstünde öğünler.
class _OgunGunu extends StatefulWidget {
  final BaslangicDurum d;
  final ValueChanged<int> dokun;
  const _OgunGunu(this.d, {required this.dokun});
  @override
  State<_OgunGunu> createState() => _OgunGunuState();
}

class _OgunGunuState extends State<_OgunGunu> {
  @override
  void initState() {
    super.initState();
    unawaited(GunGogu.yukle());
  }

  @override
  Widget build(BuildContext context) {
    final d = widget.d;
    final yuk = kisaEkran(context)
        ? 112.0
        : (MediaQuery.sizeOf(context).height * .195).clamp(128.0, 220.0);
    final cap = d.ogunler.length > 4 || kisaEkran(context) ? 38.0 : 46.0;
    final sure = MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : Hareket.orta;
    return LayoutBuilder(
      builder: (_, k) {
        double x(int dk) => (dk - _GunBoya.bas) % 1440 / 1440 * k.maxWidth;
        return SizedBox(
          height: yuk,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned.fill(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(18),
                  child: const RepaintBoundary(
                    child: CustomPaint(painter: _GunBoya()),
                  ),
                ),
              ),
              if (!d.ogunBilinmiyor)
                for (var i = 0; i < d.ogunler.length; i++)
                  AnimatedPositioned(
                    key: ValueKey('tabak-$i'),
                    duration: sure,
                    curve: Hareket.agir,
                    left: (x(d.ogunDk(i)) - cap / 2 - 2).clamp(
                      2.0,
                      k.maxWidth - cap - 6,
                    ),
                    top: yuk * .15,
                    bottom: 33,
                    width: cap + 4,
                    child: ExcludeSemantics(
                      child: GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: () {
                          Haptics.tap();
                          widget.dokun(i);
                        },
                        child: Column(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(2),
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: Renk.kemik,
                                boxShadow: [
                                  BoxShadow(
                                    color: Color(0x66000000),
                                    blurRadius: 8,
                                    offset: Offset(-2, 5),
                                  ),
                                ],
                              ),
                              child: _Tabak(i, cap: cap),
                            ),
                            const Expanded(
                              child: SizedBox(
                                width: 2.5,
                                child: ColoredBox(color: Renk.kemik),
                              ),
                            ),
                          ],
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
}

class _GunBoya extends CustomPainter {
  const _GunBoya();
  static const bas = 120;

  @override
  void addListener(VoidCallback f) => GunGogu.degisti.addListener(f);
  @override
  void removeListener(VoidCallback f) => GunGogu.degisti.removeListener(f);

  @override
  void paint(Canvas c, Size s) {
    final px = s.width / 1440;
    final r = Offset.zero & s;
    gokCiz(c, r, bas.toDouble(), px, GunGogu.gun());
    dipKoyulugu(c, r);
    final p = Paint();
    // Her çentik bir saat, sayı üç saatte bir.
    for (var h = 1; h < 24; h++) {
      final saat = (bas ~/ 60 + h) % 24;
      final uc = saat % 3 == 0;
      final x = h * 60 * px;
      p.color = Renk.kemik.withValues(alpha: uc ? .95 : .5);
      final b = uc ? 12.0 : 7.0;
      c.drawRect(Rect.fromLTWH(x - .8, s.height - b, 1.6, b), p);
      if (uc && h > 0) {
        metinCiz(
          c,
          saat12 ? saatBasi(saat) : '$saat',
          x,
          s.height - 17,
          yazi(14, k: 650, sat: 1),
          yan: .5,
        );
      }
    }
  }

  @override
  bool shouldRepaint(_GunBoya e) => false;
}

// ─────────────────────────────────────────────────────────────────────────
// Protein
// ─────────────────────────────────────────────────────────────────────────

/// Dev sayı ve cetvel; altında o kadar proteinin kaç tabak ettiği. Gramlar
/// uygulamanın tariflerinden, yazan sayılar toplanınca seçilen değer çıkar.
class ProteinSayfasi extends StatelessWidget {
  final BaslangicDurum d;
  const ProteinSayfasi(this.d, {super.key});

  @override
  Widget build(BuildContext context) {
    final l = d.l;
    final v = d.proteinGorunen, yok = d.proteinBilinmiyor;
    return SoruSayfasi(
      baslik_: l.obProteinTitle,
      alt: l.obProteinSubtitle,
      child: Column(
        children: [
          BuyukDeger(
            '$v',
            birim: birimL('g'),
            punto: kisaEkran(context) ? 76 : 104,
            sonuk: yok,
          ),
          const SizedBox(height: 10),
          _Cetvel(
            child: SayiCetveli(
              deger: v.toDouble(),
              enAz: kProtein.$1.toDouble(),
              enCok: kProtein.$2.toDouble(),
              adim: kProtein.$3.toDouble(),
              buyuk: 4,
              orta: 2,
              sonuk: yok,
              etiket: l.obProteinTitle,
              okunan: '$v ${birimL('g')}',
              yaz: (x) => '${x.round()}',
              sec: (x) {
                if (d.proteinBilinmiyor) d.proteinBilinmiyorSec(false);
                d.proteinSec(x.round());
              },
            ),
          ),
          BilmiyorumSatiri(
            ad: l.obNotSure,
            secili: yok,
            sec: d.proteinBilinmiyorSec,
          ),
          Karsilik(yok ? l.obReplyWeCalc : null, ust: 8),
          _Bekleyen(yok, child: ExcludeSemantics(child: _Sofra(v))),
        ],
      ),
    );
  }
}

class _Sofra extends StatelessWidget {
  final int gram;
  const _Sofra(this.gram);

  static final _g = [
    for (final (id, _, _) in _tabaklar)
      kRecipes.firstWhere((r) => r.id == id).protein,
  ];

  @override
  Widget build(BuildContext context) {
    final kisa = kisaEkran(context);
    final cap = math.min(
      (MediaQuery.sizeOf(context).height * (kisa ? .08 : .092)).clamp(
        52.0,
        92.0,
      ),
      (math.min(MediaQuery.sizeOf(context).width, Olcu.enGenis) - 40 - 36) / 4,
    );
    var once = 0;
    final pay = <int>[];
    for (final g in _g) {
      pay.add((gram - once).clamp(0, g));
      once += g;
    }
    Widget biri(int i) => Expanded(
      child: Column(
        children: [
          SizedBox(
            width: cap,
            height: cap,
            child: Stack(
              children: [
                const Positioned.fill(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Color(0xFF1B212B),
                    ),
                  ),
                ),
                _Tabak(i, cap: cap, saydam: .16),
                TweenAnimationBuilder<double>(
                  tween: Tween(end: pay[i] / _g[i]),
                  duration: MediaQuery.disableAnimationsOf(context)
                      ? Duration.zero
                      : const Duration(milliseconds: 340),
                  curve: Hareket.agir,
                  builder: (_, v, c) => v <= .001
                      ? const SizedBox()
                      : ClipPath(clipper: _Dilim(v), child: c),
                  child: _Tabak(i, cap: cap),
                ),
              ],
            ),
          ),
          const SizedBox(height: 4),
          Opacity(
            opacity: pay[i] == 0 ? 0 : 1,
            child: Text(
              context.sayi('${pay[i]}\u00A0${birimL('g')}'),
              textScaler: TextScaler.noScaling,
              style: dar(18, k: 720, g: 78, sat: 1.1),
            ),
          ),
        ],
      ),
    );
    return Padding(
      padding: EdgeInsets.only(top: kisa ? 2 : 8, bottom: 6),
      child: Column(
        children: [
          Row(children: [for (var i = 0; i < 4; i++) biri(i)]),
          SizedBox(height: kisa ? 4 : 10),
          Row(children: [for (var i = 4; i < 8; i++) biri(i)]),
        ],
      ),
    );
  }
}

/// Tabağın dolu dilimi: tepeden saat yönünde.
class _Dilim extends CustomClipper<Path> {
  final double v;
  const _Dilim(this.v);
  @override
  Path getClip(Size s) {
    final r = Offset.zero & s;
    if (v >= .999) return Path()..addOval(r);
    return Path()
      ..moveTo(r.center.dx, r.center.dy)
      ..arcTo(r, -math.pi / 2, 2 * math.pi * v, false)
      ..close();
  }

  @override
  bool shouldReclip(_Dilim e) => e.v != v;
}

// ─────────────────────────────────────────────────────────────────────────
// Kalori
// ─────────────────────────────────────────────────────────────────────────

/// Dev sayı ve cetvel; altında o kalorinin bir önceki sorudaki öğünlere
/// düşen payı, her öğün bir direk. Bir boya bandı 100 kcal.
class KaloriSayfasi extends StatelessWidget {
  final BaslangicDurum d;
  const KaloriSayfasi(this.d, {super.key});

  @override
  Widget build(BuildContext context) {
    final l = d.l;
    final v = d.kaloriGorunen, yok = d.kaloriBilinmiyor;
    final h = MediaQuery.sizeOf(context).height;
    return SoruSayfasi(
      baslik_: l.obCaloriesTitle,
      alt: l.obCaloriesSubtitle,
      child: Column(
        children: [
          BuyukDeger(
            v.fixedL(0),
            birim: birimL('kcal'),
            punto: kisaEkran(context) ? 76 : 104,
            sonuk: yok,
          ),
          const SizedBox(height: 10),
          _Cetvel(
            child: SayiCetveli(
              deger: v.toDouble(),
              enAz: kKalori.$1.toDouble(),
              enCok: kKalori.$2.toDouble(),
              adim: kKalori.$3.toDouble(),
              buyuk: 4,
              orta: 2,
              px: 13,
              sonuk: yok,
              etiket: l.obCaloriesTitle,
              okunan: '${v.fixedL(0)} ${birimL('kcal')}',
              yaz: (x) => x.fixedL(0),
              sec: (x) {
                if (d.kaloriBilinmiyor) d.kaloriBilinmiyorSec(false);
                d.kaloriSec(x.round());
              },
            ),
          ),
          BilmiyorumSatiri(
            ad: l.obNotSure,
            secili: yok,
            sec: d.kaloriBilinmiyorSec,
          ),
          Karsilik(yok ? l.obReplyWeCalc : null, ust: 8),
          _Bekleyen(
            yok,
            child: Semantics(
              label: l.obMealsCount('${d.ogunler.length}'),
              child: TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: v.toDouble()),
                duration: MediaQuery.disableAnimationsOf(context)
                    ? Duration.zero
                    : Hareket.uzun,
                curve: Hareket.agir,
                // Karşılık gelince direkler onun boyu kadar kısalır.
                builder: (_, x, _) => AnimatedContainer(
                  duration: d.hareketAz
                      ? Duration.zero
                      : const Duration(milliseconds: 260),
                  curve: Hareket.agir,
                  width: double.infinity,
                  height:
                      (h * (kisaEkran(context) ? .235 : .262)).clamp(130, 250) -
                      (yok ? 66 : 0),
                  child: CustomPaint(
                    painter: _DirekBoya(
                      kcal: x,
                      hedef: v,
                      ogun: [
                        for (var i = 0; i < d.ogunler.length; i++) d.ogunDk(i),
                      ],
                      saatli: !d.ogunBilinmiyor,
                      adlar: [
                        for (var i = 0; i < d.ogunler.length; i++)
                          l.obMealLabel('${i + 1}'),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DirekBoya extends CustomPainter {
  final double kcal;
  final int hedef;
  final List<int> ogun;

  /// false: saatler belli değil, altına öğünün adı yazılır.
  final bool saatli;
  final List<String> adlar;
  _DirekBoya({
    required this.kcal,
    required this.hedef,
    required this.ogun,
    required this.saatli,
    required this.adlar,
  }) : super(repaint: DirekResim.degisti);

  @override
  void paint(Canvas c, Size z) {
    final n = ogun.length;
    const yaziYuk = 28.0;
    final en = math.min(64.0, z.width / n * .68);
    final taban = z.height - yaziYuk;
    // 2.800'e kadar boyu uzar, sonrası sığsın diye bantlar sıklaşır.
    final px = (taban - 34) / (math.max(2800, kcal) / n);
    final pay = kcal / n;
    final yarim = z.width / n / 2;
    final x = [for (var i = 0; i < n; i++) yarim + i * 2 * yarim];
    c.drawRect(
      Rect.fromLTWH(0, taban, z.width, 1.5),
      Paint()..color = Renk.kemik.withValues(alpha: .3),
    );
    for (var i = 0; i < n; i++) {
      final r = Rect.fromLTRB(
        x[i] - en / 2,
        taban - pay * px,
        x[i] + en / 2,
        taban,
      );
      direkGolgesi(c, r.deflate(1), g: .4, bul: 7);
      direkCiz(c, r, ustDeger: pay, cm: px, bant: 100);
      metinCiz(
        c,
        (hedef / n).round().fixedL(0),
        x[i],
        r.top - 7,
        dar(n > 4 ? 20 : 28, k: 780, g: 74),
        yan: .5,
      );
      final st = yazi(n > 4 ? 14 : 15, k: 600, renk: Renk.ikinci, sat: 1);
      if (saatli) {
        metinCiz(c, saatGoster(ogun[i]), x[i], z.height - 6, st, yan: .5);
      } else {
        final t = metin(adlar[i], st);
        final k = math.min(1.0, (2 * yarim - 6) / t.width);
        c.save();
        c.translate(x[i], z.height - 6);
        c.scale(k);
        metinCiz(c, adlar[i], 0, 0, st, yan: .5);
        c.restore();
      }
    }
  }

  @override
  bool shouldRepaint(_DirekBoya e) =>
      e.kcal != kcal ||
      e.hedef != hedef ||
      e.saatli != saatli ||
      e.ogun.join() != ogun.join();
}
