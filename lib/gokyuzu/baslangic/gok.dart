import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../tema.dart';
import 'durum.dart';

/// Sorular ilerledikçe gün de ilerler: sabah başlar, son soruda akşamdır.
/// Sıradaki altı durak; görseller uygulamanın kendi gökleri.
const _gokler = [
  'gok-sabah',
  'levha-sabah',
  'gok-ogle',
  'levha-ikindi',
  'gok-ikindi',
  'aksam-gok',
];

/// Görsellerin 434 dp eninde kaç dp aşağıda durduğu: ufku hep aynı yere,
/// başlığın altına getirir.
const _kay = [0.0, -150.0, 0.0, -70.0, 0.0, 0.0];

/// Sorunun göğü. Durak değişen soru cetvelde uzun çentiktir.
int gokDuragi(Soru s) => switch (s) {
  Soru.intro ||
  Soru.painHook ||
  Soru.budget ||
  Soru.gender ||
  Soru.name ||
  Soru.birthDate => 0,
  Soru.whyTaller || Soru.triedApps => 1,
  Soru.heightWeight ||
  Soru.parents ||
  Soru.ethnicity ||
  Soru.footSize ||
  Soru.pastHeights ||
  Soru.dreamHeight ||
  Soru.goalDays ||
  Soru.blockers => 2,
  Soru.workout ||
  Soru.sleep ||
  Soru.bedtime ||
  Soru.dayPreview ||
  Soru.rate => 3,
  Soru.workoutTime || Soru.meals || Soru.protein || Soru.calories => 4,
  Soru.firstWhenTaller ||
  Soru.builtForYou ||
  Soru.notifications ||
  Soru.analyzing => 5,
};

/// Baş sahnenin (Bugün) yerleşimi: 393 genişlikte 434'lük görsel. Tablette
/// sahne ekranın enini doldurur ama üçte ikisinden fazlasını kaplamaz.
class GokYeri {
  final double s, sol, ust, yuk;
  const GokYeri._(this.s, this.sol, this.ust, this.yuk);
  factory GokYeri.icin(BuildContext c) {
    final Size(width: en, height: boy) = MediaQuery.sizeOf(c);
    final s = math.min(en, boy * .7) / 393;
    final k = MediaQuery.viewPaddingOf(c).top - 54 * s;
    return GokYeri._(s, (en - 434 * s) / 2, math.min(0, k - 6 * s), 470 * s);
  }
  double get en => 434 * s;
}

/// Durağın görseli, ekranın çizdiği genişlikle: önceden yüklenen ile çizilen
/// aynı kayıt olsun.
ImageProvider gokResmi(BuildContext c, int durak) {
  final en = GokYeri.icin(c).en;
  final k = math.max(1.0, MediaQuery.sizeOf(c).width / en);
  final px = (en * k * MediaQuery.devicePixelRatioOf(c)).round();
  return ResizeImage(
    AssetImage('assets/gokyuzu/${_gokler[durak]}.webp'),
    width: math.min(px, 1300),
  );
}

/// Görsel hazır değilken çizilen kare: gelince birden değil, belirerek gelir.
Widget belir(BuildContext _, Widget c, int? kare, bool hazirdi) => hazirdi
    ? c
    : AnimatedOpacity(
        opacity: kare == null ? 0 : 1,
        duration: const Duration(milliseconds: 320),
        curve: Curves.easeOut,
        child: c,
      );

/// Soruların arkasındaki gök. Yalnız durak değişirken iki görsel üst üste
/// çizilir; örtü düz geçiştir, kare başına katman açılmaz.
class Gok extends StatefulWidget {
  final int durak;
  const Gok(this.durak, {super.key});
  @override
  State<Gok> createState() => _GokState();
}

class _GokState extends State<Gok> with SingleTickerProviderStateMixin {
  late final _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1400),
    value: 1,
  );
  late final _e = CurvedAnimation(parent: _c, curve: Curves.easeInOut);
  late int _eski = widget.durak;

  @override
  void initState() {
    super.initState();
    _e.value; // İlk kullanım kapanışa kalmasın.
  }

  @override
  void didUpdateWidget(Gok e) {
    super.didUpdateWidget(e);
    if (e.durak == widget.durak) return;
    _eski = e.durak;
    if (MediaQuery.disableAnimationsOf(context)) {
      _c.value = 1;
      return;
    }
    _c.forward(from: 0).whenComplete(() {
      // Eski gök bellekte kalmasın.
      if (mounted) setState(() => _eski = widget.durak);
    });
  }

  @override
  void dispose() {
    _e.dispose();
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final y = GokYeri.icin(context);
    final ekran = MediaQuery.sizeOf(context).width;
    // Gök hep ekranın eninde; büyürse ufku yerinde kalır.
    final k = math.max(1.0, ekran / y.en);
    Widget resim(int i, Animation<double>? o) => Positioned(
      key: ValueKey(i),
      left: (ekran - y.en * k) / 2,
      top: y.ust + (_kay[i] - 274 * (k - 1)) * y.s,
      width: y.en * k,
      child: Image(
        image: gokResmi(context, i),
        frameBuilder: belir,
        fit: BoxFit.fitWidth,
        opacity: o,
        gaplessPlayback: true,
        excludeFromSemantics: true,
      ),
    );
    return RepaintBoundary(
      child: SizedBox(
        height: y.yuk,
        child: ClipRect(
          child: Stack(
            fit: StackFit.expand,
            children: [
              if (_eski != widget.durak) resim(_eski, null),
              resim(widget.durak, _eski != widget.durak ? _e : null),
              const DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Color(0x330F131A),
                      Color(0x260F131A),
                      Color(0xA60F131A),
                      Color(0xF00F131A),
                      Renk.zemin,
                    ],
                    stops: [0, .34, .62, .82, .9],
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
