import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/app_provider.dart';
import '../gun.dart';
import '../parcalar.dart';
import '../tema.dart';
import 'fotograf_parca.dart';
import 'fotograf_ustuste.dart';

/// "25 Aralık, 121. gün"; yılı bu yıl değilse yılıyla.
String kareAlti(BuildContext c, Map<String, dynamic> f, DateTime? ilk) {
  final t = kayitGun(f);
  if (t == null) return '';
  final g = gunAyYil(c, t);
  if (ilk == null) return g;
  final n = gunFarki(ilk, t) + 1;
  return c.m('$g, $n. gün', '{0}, day {1}', [g, n]);
}

/// İki fotoğrafın arası: boy farkı büyük, gün farkı ve tek cümle.
class FarkSatiri extends StatelessWidget {
  final Map<String, dynamic> once, sonra;
  const FarkSatiri({super.key, required this.once, required this.sonra});

  @override
  Widget build(BuildContext context) {
    final u = context.watch<AppProvider>().units;
    final fark = kayitBoy(sonra) - kayitBoy(once);
    final a = kayitGun(once), b = kayitGun(sonra);
    final gun = a == null || b == null ? 0 : gunFarki(a, b).abs();
    final String cumle;
    if (gun == 0) {
      cumle = context.m('İkisi de aynı günden.', 'Both are from the same day.');
    } else if (fark > .04) {
      cumle = context.m(
        '$gun günde bu kadar uzadın.',
        'That is how much you grew in {0} days.',
        [gun],
      );
    } else {
      cumle = context.m(
        'Aralarında $gun gün var, boyun aynı. Duruşun boyundan önce değişir, omuzlarına bak.',
        '{0} days apart, same height. Posture changes before height does, so look at your shoulders.',
        [gun],
      );
    }
    return Padding(
      padding: const EdgeInsets.fromLTRB(Olcu.kenar, 14, Olcu.kenar, 0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SayanSayi(
            u.heightNumber(fark),
            bicim: (v) =>
                boyMiktar(u, u.heightFromNumber(v), isaretli: v > .04),
            stil: dar(50),
            sure: Hareket.uzun,
          ),
          const SizedBox(width: 18),
          Expanded(
            child: Text(
              context.sayi(cumle),
              style: yazi(16, k: 540, sat: 1.32),
            ),
          ),
        ],
      ),
    );
  }
}

/// Hangi iki fotoğraf: 1. ve 2. düğmeleri, altında tarihli şerit. Şeridin
/// sonunda sıradaki fotoğrafın boş karesi durur.
class CiftSerit extends StatefulWidget {
  final List<Map<String, dynamic>> hepsi;
  final int a, b, etkin;
  final ValueChanged<int> etkinSec, sec;
  final DateTime sonraki;
  final VoidCallback ekle;
  const CiftSerit({
    super.key,
    required this.hepsi,
    required this.a,
    required this.b,
    required this.etkin,
    required this.etkinSec,
    required this.sec,
    required this.sonraki,
    required this.ekle,
  });
  @override
  State<CiftSerit> createState() => _CiftSeritState();
}

class _CiftSeritState extends State<CiftSerit> {
  final _k = ScrollController();

  @override
  void initState() {
    super.initState();
    // Son fotoğraflar görünür başlasın.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_k.hasClients) _k.jumpTo(_k.position.maxScrollExtent);
    });
  }

  @override
  void dispose() {
    _k.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final w = widget;
    final olcek = MediaQuery.textScalerOf(context).scale(14) / 14;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(Olcu.kenar, 26, Olcu.kenar, 0),
          // Üstteki iki fotoğrafla aynı sırada: soldaki, sağdaki.
          child: Row(
            textDirection: TextDirection.ltr,
            children: [
              for (var y = 0; y < 2; y++) ...[
                if (y == 1) const SizedBox(width: 10),
                Expanded(
                  child: _YanSec(
                    yan: y,
                    gun: kayitGun(w.hepsi[y == 0 ? w.a : w.b]),
                    secili: w.etkin == y,
                    dokun: () => w.etkinSec(y),
                  ),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 14),
        SizedBox(
          height: 118 + 24 * olcek,
          child: ListView.separated(
            controller: _k,
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: Olcu.kenar),
            itemCount: w.hepsi.length + 1,
            separatorBuilder: (_, _) => const SizedBox(width: 10),
            itemBuilder: (c, i) {
              if (i == w.hepsi.length) {
                return _Kare(
                  alt: gunKisa(c, w.sonraki),
                  etiket: c.m('Yeni fotoğraf', 'New photo'),
                  dokun: w.ekle,
                  child: const CustomPaint(
                    painter: YuzeyBoya(
                      renkler: [Color(0xFF12161D), Color(0xFF181D26)],
                      duraklar: null,
                      kose: 12,
                      golge: 0,
                    ),
                    child: Center(child: Simge(Cizim.arti, renk: Renk.ikinci)),
                  ),
                );
              }
              final f = w.hepsi[i];
              final t = kayitGun(f);
              return _Kare(
                alt: t == null ? '' : gunKisa(c, t),
                etiket: t == null ? '' : gunAy(c, t),
                yan: i == w.a
                    ? 0
                    : i == w.b
                    ? 1
                    : null,
                dokun: () => w.sec(i),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: FotoResim(kayitYol(f), en: 90),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

/// "27 Ağu" / "Aug 27"
String gunKisa(BuildContext c, DateTime t) => gunAyKisa(c, t);

class _YanSec extends StatelessWidget {
  final int yan;
  final DateTime? gun;
  final bool secili;
  final VoidCallback dokun;
  const _YanSec({
    required this.yan,
    required this.gun,
    required this.secili,
    required this.dokun,
  });

  @override
  Widget build(BuildContext context) {
    final t = gun;
    return Basilir(
      dokun: dokun,
      secili: secili,
      etiket: yan == 0
          ? context.m('Soldaki fotoğraf', 'Left photo')
          : context.m('Sağdaki fotoğraf', 'Right photo'),
      child: CustomPaint(
        painter: YuzeyBoya(
          renkler: secili
              ? const [Color(0xFF333C4A), Color(0xFF2C3440)]
              : const [Color(0xFF181D26), Color(0xFF161B23)],
          duraklar: null,
          kose: Olcu.kucukKose,
          isik: secili ? .34 : .1,
          golge: 0,
        ),
        child: SizedBox(
          height: 48,
          child: Row(
            children: [
              const SizedBox(width: 12),
              AnimatedContainer(
                duration: Hareket.kisa,
                width: 5,
                height: secili ? 26 : 14,
                decoration: BoxDecoration(
                  color: yanRenk[yan].withValues(alpha: secili ? 1 : .55),
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  context.sayi(t == null ? '' : gunAy(context, t)),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: yazi(
                    15.5,
                    k: 640,
                    renk: secili ? Renk.kemik : Renk.ikinci,
                    sat: 1.1,
                  ),
                ),
              ),
              const SizedBox(width: 8),
            ],
          ),
        ),
      ),
    );
  }
}

class _Kare extends StatelessWidget {
  final Widget child;
  final String alt, etiket;
  final int? yan;
  final VoidCallback dokun;
  const _Kare({
    required this.child,
    required this.alt,
    required this.etiket,
    required this.dokun,
    this.yan,
  });

  @override
  Widget build(BuildContext context) => Basilir(
    dokun: dokun,
    titre: false,
    etiket: etiket,
    secili: yan != null,
    child: SizedBox(
      width: 82,
      child: Column(
        children: [
          SizedBox(
            height: 110,
            width: 82,
            child: AnimatedContainer(
              duration: Hareket.kisa,
              padding: EdgeInsets.all(yan == null ? 0 : 4),
              foregroundDecoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                border: Border.all(
                  color: yan == null ? const Color(0x00000000) : yanRenk[yan!],
                  width: 2.5,
                ),
              ),
              child: child,
            ),
          ),
          const SizedBox(height: 7),
          Text(
            context.sayi(alt),
            maxLines: 1,
            style: yazi(
              13.5,
              k: 580,
              renk: yan == null ? Renk.ikinci : Renk.kemik,
              sat: 1.1,
            ),
          ),
        ],
      ),
    ),
  );
}

/// Son fotoğraftan bu yana geçen gün, 14 çentikli ölçekte.
class SonrakiFoto extends StatelessWidget {
  final DateTime son, sonraki;
  const SonrakiFoto({super.key, required this.son, required this.sonraki});

  @override
  Widget build(BuildContext context) {
    final gecen = gunFarki(son, DateTime.now());
    final kalan = 14 - gecen;
    final zamani = kalan <= 0;
    return Padding(
      padding: const EdgeInsets.fromLTRB(Olcu.kenar, 24, Olcu.kenar, 0),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  zamani
                      ? context.m(
                          'Yeni fotoğraf zamanı',
                          'Time for a new photo',
                        )
                      : context.m(
                          'Sıradaki fotoğraf ${gunAy(context, sonraki)}',
                          'Next photo on {0}',
                          [gunAy(context, sonraki)],
                        ),
                  style: yazi(16.5, k: 640, sat: 1.25),
                ),
                const SizedBox(height: 3),
                Text(
                  zamani
                      ? context.m(
                          'Sonuncusunun üstünden $gecen gün geçti',
                          'It has been {0} days since the last one',
                          [gecen],
                        )
                      : context.m(
                          kalan == 1 ? 'Yarın' : '$kalan gün kaldı',
                          kalan == 1 ? 'Tomorrow' : '{0} days left',
                          [kalan],
                        ),
                  style: ince(14.5),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          SizedBox(
            width: 112,
            child: CentikOlcek(
              oran: gecen / 14,
              renk: Renk.mavi,
              bolme: 14,
              yuk: 20,
            ),
          ),
        ],
      ),
    );
  }
}

/// Fotoğraf listesinin satırı: direğin yanında tarih, boy, ilk fotoğraftan
/// farkı ve fotoğrafın kendisi. Basılı tutunca siler.
class FotoSatiri extends StatelessWidget {
  final Map<String, dynamic> foto, ilk;
  final int sira;
  final bool sonSira;
  final VoidCallback bak, sil;
  const FotoSatiri({
    super.key,
    required this.foto,
    required this.ilk,
    required this.sira,
    required this.sonSira,
    required this.bak,
    required this.sil,
  });

  static const _yuk = 156.0;

  @override
  Widget build(BuildContext context) {
    final u = context.watch<AppProvider>().units;
    final fark = kayitBoy(foto) - kayitBoy(ilk);
    final ilkMi = foto['id'] == ilk['id'];
    return GestureDetector(
      onLongPress: sil,
      child: Basilir(
        dokun: bak,
        gomul: 1,
        etiket: kareAlti(context, foto, kayitGun(ilk)),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: Olcu.kenar),
          child: CustomPaint(
            painter: _DirekYani(sira * _yuk, sonSira),
            child: Container(
              constraints: const BoxConstraints(minHeight: _yuk),
              padding: const EdgeInsetsDirectional.only(start: 40),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          child: BoyYazi(u, kayitBoy(foto), boy: 40),
                        ),
                        const SizedBox(height: 7),
                        Text(
                          context.sayi(kareAlti(context, foto, kayitGun(ilk))),
                          style: yazi(15, k: 580, sat: 1.3),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          ilkMi
                              ? context.m('İlk fotoğrafın', 'Your first photo')
                              : fark.abs() < .05
                              ? context.m(
                                  'İlkiyle aynı boy',
                                  'Same height as the first',
                                )
                              : context.m(
                                  'İlkinden ${boyMiktar(u, fark, isaretli: true)}',
                                  '{0} from the first',
                                  [boyMiktar(u, fark, isaretli: true)],
                                ),
                          style: ince(14.5),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 14),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: SizedBox(
                      width: 104,
                      height: 136,
                      child: FotoResim(kayitYol(foto), en: 120),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _DirekYani extends CustomPainter {
  final double kay;
  final bool son;
  _DirekYani(this.kay, this.son) : super(repaint: Dokular.degisti);
  @override
  void paint(Canvas canvas, Size s) {
    direkCiz(
      canvas,
      9,
      0,
      son ? s.height - 10 : s.height + .5,
      en: 14,
      kay: kay,
      golge: false,
    );
    // Fotoğrafın direkteki yeri.
    canvas.drawRRect(
      RRect.fromLTRBR(
        0,
        s.height / 2 - 2,
        28,
        s.height / 2 + 2,
        const Radius.circular(2),
      ),
      Paint()..color = Renk.kemik,
    );
  }

  @override
  bool shouldRepaint(_DirekYani e) => e.kay != kay || e.son != son;
}
