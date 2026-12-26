import 'dart:async';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import '../../utils/haptics.dart';
import '../../utils/num_format.dart';
import '../../utils/units.dart';
import '../gun.dart';
import '../parcalar.dart';
import '../tema.dart';
import 'boyum_hesap.dart';
import 'olc_direk.dart';

/// Boyum'un baş sahnesi: ölçülmüş yol, 21 yaşa giden tahmin ve sağda aynı
/// ölçekte boyalı direk. İki görünüm aynı çizimin iki yakınlığıdır; parmak
/// yana sürününce o günkü boy büyük sayıda yazar.
class YolGrafik extends StatefulWidget {
  final BoyVeri v;
  final bool aralikAcik;
  final VoidCallback gecmisAc;
  final VoidCallback olc;
  const YolGrafik({
    super.key,
    required this.v,
    required this.aralikAcik,
    required this.gecmisAc,
    required this.olc,
  });

  static double olcek(BuildContext c) =>
      math.min(MediaQuery.sizeOf(c).width, Olcu.enGenis) / 393;

  static double yukseklik(BuildContext c) {
    final s = olcek(c);
    return 448 * s + MediaQuery.viewPaddingOf(c).top - 54 * s;
  }

  @override
  State<YolGrafik> createState() => _YolGrafikState();
}

class _YolGrafikState extends State<YolGrafik> with TickerProviderStateMixin {
  late final AnimationController _yakin;
  late final AnimationController _gir;
  final _gez = ValueNotifier<double?>(null);
  Timer? _birak;
  int _gorunum = 0;
  int _sonDurak = -999;

  @override
  void initState() {
    super.initState();
    _yakin = AnimationController(vsync: this, duration: Hareket.uzun);
    _gir = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    )..forward();
    unawaited(DirekResim.yukle());
  }

  @override
  void didUpdateWidget(YolGrafik e) {
    super.didUpdateWidget(e);
    if (e.v.boy != widget.v.boy ||
        e.v.kayit.length != widget.v.kayit.length ||
        e.v.gecmis.length != widget.v.gecmis.length) {
      _gir.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _birak?.cancel();
    _yakin.dispose();
    _gir.dispose();
    _gez.dispose();
    super.dispose();
  }

  void _gorunumSec(int i) {
    setState(() => _gorunum = i);
    _gez.value = null;
    i == 1 ? _yakin.forward() : _yakin.reverse();
  }

  void _oku(double x, YolOlcek o) {
    _birak?.cancel();
    final v = widget.v;
    var a = o.yasX(x).clamp(o.enSol, o.enSag);
    // Ölçüm noktasına yaklaşınca tam ona oturur.
    var durak = (a * 2).floor();
    final n = v.noktalar;
    for (var i = 0; i < n.length; i++) {
      if ((o.x(n[i].$1) - x).abs() < 7) {
        a = n[i].$1;
        durak = 1000 + i;
        break;
      }
    }
    if (durak != _sonDurak) {
      _sonDurak = durak;
      Haptics.select();
    }
    _gez.value = a;
  }

  void _bitir({int bekle = 350}) {
    _birak?.cancel();
    _birak = Timer(Duration(milliseconds: bekle), () {
      if (mounted) _gez.value = null;
      _sonDurak = -999;
    });
  }

  @override
  Widget build(BuildContext context) {
    final v = widget.v;
    final s = YolGrafik.olcek(context);
    final kay = MediaQuery.viewPaddingOf(context).top - 54 * s;
    final en = MediaQuery.sizeOf(context).width;
    final sol = math.max(0.0, (en - 393 * s) / 2);
    final diller = YolYazi.kur(context, v);
    YolOlcek olcek() => YolOlcek(v, _egrisi(_yakin.value));
    double yerel(Offset o) => (o.dx - sol) / s;

    return SizedBox(
      height: YolGrafik.yukseklik(context),
      child: Stack(
        clipBehavior: Clip.hardEdge,
        children: [
          Positioned(
            left: 0,
            right: 0,
            top: 0,
            height: math.max(520 * s, en / 1179 * 1560),
            child: Image.asset(
              'assets/gokyuzu/levha-boyum.webp',
              fit: BoxFit.cover,
              alignment: Alignment.topCenter,
              gaplessPlayback: true,
              excludeFromSemantics: true,
            ),
          ),
          const Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0x000F131A), Color(0x000F131A), Renk.zemin],
                  stops: [0, .74, .99],
                ),
              ),
            ),
          ),
          Positioned.fill(
            child: Semantics(
              label: diller.anlat,
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTapUp: (e) {
                  _oku(yerel(e.localPosition), olcek());
                  _bitir(bekle: 2200);
                },
                onHorizontalDragStart: (e) =>
                    _oku(yerel(e.localPosition), olcek()),
                onHorizontalDragUpdate: (e) =>
                    _oku(yerel(e.localPosition), olcek()),
                onHorizontalDragEnd: (_) => _bitir(),
                onHorizontalDragCancel: _bitir,
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: RepaintBoundary(
                        child: CustomPaint(
                          painter: YolBoya(
                            v: v,
                            yz: diller,
                            aralik: widget.aralikAcik,
                            t: _yakin,
                            gir: _gir,
                            s: s,
                            kay: kay,
                            sol: sol,
                          ),
                        ),
                      ),
                    ),
                    Positioned.fill(
                      child: RepaintBoundary(
                        child: CustomPaint(
                          painter: _GezBoya(
                            v: v,
                            gez: _gez,
                            t: _yakin,
                            s: s,
                            kay: kay,
                            sol: sol,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            left: sol + 20 * s,
            right: sol + 20 * s,
            top: 54 * s + kay + 6,
            // Yol sağa yükselir, boş köşe her dilde sol üsttür.
            child: Row(
              textDirection: TextDirection.ltr,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: IgnorePointer(
                    child: ValueListenableBuilder<double?>(
                      valueListenable: _gez,
                      builder: (context, a, _) => _Baslik(v: v, a: a, s: s),
                    ),
                  ),
                ),
                Parcali(
                  secenekler: [
                    v.yetiskin
                        ? context.m('Hepsi', 'All')
                        : context.m('21 yaşına', 'To 21'),
                    context.m('6 ay', '6 months'),
                  ],
                  secili: _gorunum,
                  sec: _gorunumSec,
                ),
              ],
            ),
          ),
          // Ölç, sayının hemen altında: yolun boş bıraktığı köşede.
          Positioned(
            left: sol + 20 * s,
            top: 166 * s + kay,
            child: AnaDugme(
              context.m('Ölç', 'Measure'),
              simge: const Simge(
                Cizim.boyum,
                boy: 20,
                kalin: 2,
                renk: Colors.white,
              ),
              genis: false,
              yuk: 48,
              punto: 17,
              dokun: widget.olc,
            ),
          ),
          if (v.gecmis.isEmpty && v.yas > 8.5)
            Positioned(
              left: sol + 20 * s,
              top: 344 * s + kay,
              child: AnimatedBuilder(
                animation: _yakin,
                builder: (_, c) => IgnorePointer(
                  ignoring: _yakin.value > .3,
                  child: Opacity(
                    opacity: (1 - _yakin.value * 2.6).clamp(0, 1),
                    child: c,
                  ),
                ),
                child: IkinciDugme(
                  context.m('Eski boylarını ekle', 'Add your past heights'),
                  simge: const Simge(Cizim.arti, boy: 16, kalin: 2.4),
                  yuz: const Color(0xD91C2430),
                  dokun: widget.gecmisAc,
                ),
              ),
            ),
        ],
      ),
    );
  }

  static double _egrisi(double t) => t * t * (3 - 2 * t);
}

class _Baslik extends StatelessWidget {
  final BoyVeri v;
  final double? a;
  final double s;
  const _Baslik({required this.v, required this.a, required this.s});

  @override
  Widget build(BuildContext context) {
    final u = v.p.units;
    final String sayi, alt;
    final a = this.a;
    if (a == null) {
      sayi = _sayi(u, v.boy);
      final ilk = v.kayit.firstOrNull;
      final f = v.p.totalGrowth;
      if (ilk == null) {
        alt = context.m('Henüz ölçüm yok', 'No readings yet');
      } else if (v.kayit.length < 2) {
        alt = context.m(
          'İlk ölçümün, ${gunAy(context, ilk.$1)}',
          'Your first reading, {0}',
          [gunAy(context, ilk.$1)],
        );
      } else {
        final beri = aydanBeri(context, ilk.$1);
        final cm = u.formatHeightAmount(f.abs()).replaceAll(' ', '\u00A0');
        alt = f >= .05
            ? context.m('$beri $cm', '{0} {1}', [cm, kucukBas(beri)])
            : f <= -.05
            ? context.m('$beri $cm az', '{0} less {1}', [cm, kucukBas(beri)])
            : context.m('$beri aynı', 'Same {0}', [kucukBas(beri)]);
      }
    } else {
      sayi = _sayi(u, v.boyda(a) ?? v.boy);
      final t = v.simdi.add(
        Duration(hours: ((a - v.yas) * 365.25 * 24).round()),
      );
      final kesin = v.kayit
          .where((k) => (v.yasta(k.$1) - a).abs() < .002)
          .firstOrNull;
      final gun = kesin != null
          ? gunAy(context, kesin.$1)
          : '${ayAdi(context, t)} ${t.year}';
      alt = '${yasYaz(context, a)}, $gun';
    }
    return Column(
      textDirection: TextDirection.ltr,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: Text(context.sayi(sayi), style: dar(76 * s, k: 850, g: 64)),
        ),
        const SizedBox(height: 5),
        Text(
          context.sayi(alt),
          maxLines: 2,
          textAlign: TextAlign.left,
          style: yazi(16, k: 580, sat: 1.25),
        ),
      ],
    );
  }

  static String _sayi(UnitPrefs u, double cm) =>
      u.imperialHeight ? u.formatHeight(cm) : cm.fixedL(1);
}

/// "Kasım" / "November"
String ayAdi(BuildContext c, DateTime t) =>
    gunAy(c, t).replaceAll(RegExp(r'[\d ]'), '');

/// Yaş ve boydan ekrandaki yere: iki görünümün ortak ölçeği.
class YolOlcek {
  final BoyVeri v;
  final double t;
  late final double cm, yil, _yb, _xb, enSol, enSag;

  static const alt = 398.0, px = 343.0, pw = 30.0;

  /// Hayal boyu çizilsin mi; aile raporunda yazılmaz.
  final bool hayalli;

  YolOlcek(this.v, this.t, {this.hayalli = true}) {
    double ar(double a, double b) => a + (b - a) * t;
    double us(double a, double b) => a * math.pow(b / a, t).toDouble();
    final n = v.noktalar;

    // 21 yaşına
    final ilkYas = n.isEmpty ? v.yas : n.first.$1;
    var bas = ilkYas.floorToDouble();
    if (v.gecmis.isEmpty) {
      // Yetişkinin yolu aylarla ölçülür, çocuğunki yıllarla.
      bas = v.yetiskin
          ? math.min(ilkYas, v.yas - .3)
          : math.min(bas, v.yas.floor() - 1.0);
    }
    final son = v.yetiskin
        ? (v.egri.isEmpty ? v.yas + .25 : v.egri.last.$1)
        : 21.0;
    final yil0 = (px - 4 - 26) / (son - bas);
    var az = v.boy - (v.gecmis.isEmpty ? 10 : 3);
    var cok = math.max(v.ust, v.pot);
    for (final (_, h) in n) {
      az = math.min(az, h);
      cok = math.max(cok, h);
    }
    final h = hayal;
    if (h != null) cok = math.max(cok, h);
    final cm0 = math.min(12.0, 222 / math.max(4, cok - az));

    // son 6 ay
    const yil1 = 500.0;
    final sinir = v.yas - .5;
    var az1 = v.boy, cok1 = v.boy;
    for (final (a, h) in n) {
      if (a < sinir - .02) continue;
      az1 = math.min(az1, h);
      cok1 = math.max(cok1, h);
    }
    final cm1 = math.min(62.0, 200 / math.max(1.6, cok1 - az1 + .5));

    cm = us(cm0, cm1);
    yil = us(yil0, yil1);
    _yb = ar(alt - (v.boy - az) * cm0, alt - (v.boy - az1 + .5) * cm1);
    _xb = ar(26 + (v.yas - bas) * yil0, 284);
    enSol = t > .5 ? math.max(ilkYas, v.yas - .52) : ilkYas;
    enSag = t > .5 ? v.yas : (v.egri.isEmpty ? v.yas : v.egri.last.$1);
  }

  /// Hayal boyu tahminin çok üstündeyse çizginin dışında kalır.
  double? get hayal {
    final h = v.p.dreamHeight;
    if (!hayalli || h == null || h <= v.boy || h > v.ust + 12) return null;
    return h;
  }

  double y(double h) => _yb - (h - v.boy) * cm;
  double x(double a) => _xb + (a - v.yas) * yil;
  double yasX(double px) => v.yas + (px - _xb) / yil;
  double get ustDeger => v.boy + _yb / cm;
}

/// Boyada kullanılan, dile bağlı metinler.
class YolYazi {
  final String tahmin, aralik, hayal, sonYas, son, bosluk, anlat;
  final List<String> gunler;
  final String Function(double) sayi;
  const YolYazi({
    required this.tahmin,
    required this.aralik,
    required this.hayal,
    required this.sonYas,
    required this.son,
    required this.bosluk,
    required this.anlat,
    required this.gunler,
    required this.sayi,
  });

  static YolYazi kur(BuildContext c, BoyVeri v) {
    final u = v.p.units;
    String sayi(double x) => u.imperialHeight ? u.formatHeight(x) : x.fixedL(1);
    final h = v.p.dreamHeight;
    final bugunMu =
        v.kayit.isNotEmpty && v.simdi.difference(v.kayit.last.$1).inHours < 24;
    return YolYazi(
      tahmin: sayi(v.pot),
      aralik: c.m(
        '${sayi(v.alt)} ile ${sayi(v.ust)} arası',
        '{0} to {1}§range',
        [sayi(v.alt), sayi(v.ust)],
      ),
      hayal: h == null
          ? ''
          : c.m('Hayalin ${u.formatHeight(h)}', 'Your goal {0}', [
              u.formatHeight(h),
            ]),
      sonYas: v.yetiskin
          ? c.m('3 ay sonra', 'In 3 months')
          : c.m('21 yaş', 'Age 21'),
      son: bugunMu || v.kayit.isEmpty
          ? c.m('Bugün', 'Today')
          : c.m('Son ölçüm', 'Last reading'),
      bosluk: c.m(
        'Sonraki ölçümünde çizgi buradan başlar',
        'Your next reading starts the line here',
      ),
      anlat: c.m(
        'Boyun ${u.formatHeight(v.boy)}, tahminin ${u.formatHeight(v.pot)}',
        'Your height {0}, estimate {1}',
        [u.formatHeight(v.boy), u.formatHeight(v.pot)],
      ),
      gunler: [
        for (final (t, _) in v.kayit)
          v.simdi.difference(t).inHours < 24
              ? c.m('Bugün', 'Today')
              : '${t.day} ${ayKisa(c, t)}',
      ],
      sayi: sayi,
    );
  }
}

class YolBoya extends CustomPainter {
  final BoyVeri v;
  final YolYazi yz;
  final bool aralik, hayalli;
  final Animation<double> t, gir;
  final double s, kay, sol;

  YolBoya({
    required this.v,
    required this.yz,
    required this.aralik,
    required this.t,
    required this.gir,
    required this.s,
    required this.kay,
    required this.sol,
    this.hayalli = true,
  }) : super(repaint: Listenable.merge([t, gir, DirekResim.degisti]));

  /// Aile raporu da aynı çizimi kullanır.
  static YolYazi yazilar(BuildContext c, BoyVeri v) => YolYazi.kur(c, v);

  static final _p = Paint();

  @override
  void paint(Canvas canvas, Size z) {
    canvas.save();
    canvas.translate(sol, kay);
    canvas.scale(s);
    _ciz(canvas, yz);
    canvas.restore();
  }

  void _ciz(Canvas c, YolYazi yz) {
    final tt = t.value * t.value * (3 - 2 * t.value);
    final o = YolOlcek(v, tt, hayalli: hayalli);
    final a0 = 1 - tt; // geniş görünümün görünürlüğü
    final a1 = (1 - tt * 2.6).clamp(0.0, 1.0);
    final t1 = yumusak(tt, .62, 1);
    final g = gir.value;
    final cizgiG = Hareket.agir.transform((g / .72).clamp(0.0, 1.0));
    final yolG = Hareket.agir.transform(((g - .3) / .7).clamp(0.0, 1.0));
    const xs = YolOlcek.px - 3;

    // sağdaki direk, çizgiyle aynı ölçekte
    final dUst = 150 + 18 * tt;
    final d = Rect.fromLTRB(YolOlcek.px, dUst, YolOlcek.px + YolOlcek.pw, 430);
    direkGolgesi(c, d, g: .4, bul: 8);
    direkCiz(
      c,
      d,
      ustDeger: v.boy + (o.y(v.boy) - dUst) / o.cm,
      cm: o.cm,
      bant: o.cm > 24 ? 1 : 5,
    );

    final dolu = <Rect>[];
    final n = v.noktalar;
    final gN = v.gecmis.length;
    final sonY = n.isEmpty ? v.yas : n.last.$1;

    // tahmin yolu
    if (a1 > 0 && v.egri.length > 1) {
      c.save();
      final bas = o.x(sonY);
      c.clipRect(Rect.fromLTRB(0, 0, bas + (xs - bas) * yolG, 430));
      final pay = v.pot - v.boy;
      double oran(double h) => pay < .01 ? 0 : (h - v.boy) / pay;
      Path yol(double hedef) {
        final y = Path()..moveTo(o.x(sonY), o.y(v.boy));
        for (final (a, h) in v.egri) {
          y.lineTo(o.x(a), o.y(v.boy + (hedef - v.boy) * oran(h)));
        }
        return y;
      }

      if (aralik && v.ust - v.alt > .05) {
        final kapali = Path()..moveTo(o.x(sonY), o.y(v.boy));
        for (final (a, h) in v.egri) {
          kapali.lineTo(o.x(a), o.y(v.boy + (v.ust - v.boy) * oran(h)));
        }
        for (final (a, h) in v.egri.reversed) {
          kapali.lineTo(o.x(a), o.y(v.boy + (v.alt - v.boy) * oran(h)));
        }
        c.drawPath(
          kapali..close(),
          Paint()..color = Renk.kemik.withValues(alpha: .18 * a1),
        );
        final ince_ = Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.4
          ..color = Renk.kemik.withValues(alpha: .7 * a1);
        c.drawPath(yol(v.ust), ince_);
        c.drawPath(yol(v.alt), ince_);
      }
      _kesik(
        c,
        yol(v.pot),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeCap = StrokeCap.round
          ..strokeWidth = 2.8
          ..color = Renk.kemik.withValues(alpha: a1),
        2,
        6.4,
      );
      c.restore();

      final yg = a1 * yumusak(g, .6, 1);
      final h = o.hayal;
      if (h != null) {
        final y = o.y(h);
        _kesik(
          c,
          Path()
            ..moveTo(o.x(sonY) + 10, y)
            ..lineTo(xs + YolOlcek.pw + 3, y),
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1.8
            ..color = Renk.toprak.withValues(alpha: yg),
          6,
          5,
        );
        if (h > v.ust + .2) {
          dolu.add(
            metinCiz(
              c,
              yz.hayal,
              xs - 6,
              y - 8,
              yazi(13, k: 680, renk: const Color(0xFFF0C49B)),
              yan: 1,
              saydam: yg,
            ),
          );
        }
      }
      // Yolun üstünde yer varsa (başlığa değmeden) orada, yoksa altında;
      // altta, yazının sol ucunda alçalan yolun altından geçer.
      final acikAralik = aralik && v.ust - v.alt > .05;
      final altta = h != null || !hayalli || o.y(v.ust) < 236;
      final altCizgi = acikAralik ? v.alt : v.pot;
      double yolY(double en) {
        final yh = BoyVeri.aradaOku(v.egri, o.yasX(xs - 6 - en)) ?? v.pot;
        return o.y(v.boy + (altCizgi - v.boy) * oran(yh));
      }

      final stT = dar(42, k: 850, g: 66), stA = yazi(13, k: 650);
      final double ny;
      if (altta) {
        final yt = yolY(metin(yz.tahmin, stT).width);
        final ya = acikAralik ? yolY(metin(yz.aralik, stA).width) : 0.0;
        ny = math.min(
          YolOlcek.alt - (acikAralik ? 24 : 4),
          math.max(o.y(altCizgi) + 45, math.max(yt + 42, ya - 2)),
        );
      } else {
        ny = o.y(acikAralik ? v.ust : v.pot) - (acikAralik ? 28 : 12);
      }
      dolu.add(metinCiz(c, yz.tahmin, xs - 6, ny, stT, yan: 1, saydam: yg));
      if (acikAralik) {
        dolu.add(
          metinCiz(c, yz.aralik, xs - 6, ny + 19, stA, yan: 1, saydam: yg),
        );
      }
      // yaş ekseni
      final son = v.yetiskin ? v.egri.last.$1 : 21.0;
      final sr = metinCiz(
        c,
        yz.sonYas,
        xs - 6,
        YolOlcek.alt + 24,
        yazi(12.5, k: 620),
        yan: 1,
        saydam: a1,
      );
      if (v.yetiskin && v.gecmis.isEmpty && v.kayit.isNotEmpty) {
        final gs = yazi(12.5, k: 620);
        final x = math.max(20.0, o.x(sonY) - 20);
        metinCiz(c, yz.gunler.last, x, YolOlcek.alt + 24, gs, saydam: a1);
        if (o.x(sonY) - o.x(n.first.$1) > 90) {
          metinCiz(
            c,
            yz.gunler.first,
            math.max(20, o.x(n.first.$1) - 20),
            YolOlcek.alt + 24,
            gs,
            saydam: a1,
          );
        }
      }
      for (
        var a = (n.isEmpty ? v.yas : n.first.$1).floor();
        a < son && !(v.yetiskin && v.gecmis.isEmpty);
        a += o.yil >= 23 ? 1 : 2
      ) {
        final x = o.x(a.toDouble());
        if (x < 14 || x > sr.left - 14) continue;
        metinCiz(
          c,
          '$a',
          x,
          YolOlcek.alt + 24,
          yazi(12.5, k: 620),
          yan: .5,
          saydam: a1,
        );
      }
    }

    // ölçülmüş yol: kalın, altı gölgeli
    if (n.length > 1) {
      final yol = Path();
      var ilk = true;
      for (final (a, h) in n) {
        ilk ? yol.moveTo(o.x(a), o.y(h)) : yol.lineTo(o.x(a), o.y(h));
        ilk = false;
      }
      var ciz = yol;
      if (cizgiG < 1) {
        ciz = Path();
        for (final m in yol.computeMetrics()) {
          ciz.addPath(m.extractPath(0, m.length * cizgiG), Offset.zero);
        }
      }
      final f = Paint()
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..strokeWidth = 5;
      c.save();
      c.clipRect(const Rect.fromLTRB(0, 0, xs, 440));
      c.drawPath(
        ciz.shift(const Offset(-4, 10)),
        Paint.from(f)
          ..color = const Color(0x80080C18)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6),
      );
      c.drawPath(ciz, f..color = Renk.kemik);
      c.restore();
    }

    // noktalar ve değerleri
    final ng = yumusak(g, .35, .8);
    for (var i = 0; i < gN; i++) {
      final (a, h) = v.gecmis[i];
      final q = Offset(o.x(a), o.y(h));
      if (a0 <= .02 || q.dx < -20) continue;
      c.drawCircle(q, 5, _p..color = Renk.kemik.withValues(alpha: a0 * ng));
    }
    // Değerler sondan başa yazılır; üst üste gelen atlanır.
    final uc = Offset(o.x(sonY), o.y(v.boy));
    if (a1 > 0) {
      // Çizgi sol alttan gelir, noktanın sol üstü hep boş.
      final solda = uc.dx > 96;
      dolu
        ..add(
          metinCiz(
            c,
            yz.son,
            uc.dx + (solda ? -15 : 16),
            uc.dy + (solda ? -8 : 22),
            yazi(13, k: 680),
            yan: solda ? 1 : 0,
            saydam: a1 * ng,
          ),
        )
        ..add(Rect.fromCircle(center: uc, radius: 11));
      for (var i = gN - 1; i >= 0; i--) {
        final (a, h) = v.gecmis[i];
        final x = o.x(a) + 13, y = o.y(h) + 6;
        final st = yazi(14, k: 700);
        final w = metin(yz.sayi(h), st).width;
        final k = Rect.fromLTWH(x, y - 13, w, 16);
        if (dolu.any((r) => r.overlaps(k))) {
          continue;
        }
        dolu.add(k.inflate(2));
        metinCiz(c, yz.sayi(h), x, y, st, saydam: a1 * ng);
      }
    }
    final eksen = <Rect>[], deger = <Rect>[];
    for (var i = v.kayit.length - 1; i >= 0; i--) {
      final (tarih, h) = v.kayit[i];
      final a = v.yasta(tarih);
      final q = Offset(o.x(a), o.y(h));
      final son = i == v.kayit.length - 1;
      if (q.dx < 4) continue;
      if (!son && tt > 0) {
        c.drawCircle(q, 5, _p..color = Renk.kemik.withValues(alpha: tt));
      }
      if (t1 <= 0) continue;
      final st = yazi(14, k: 700);
      final yazi_ = yz.sayi(h);
      final w = metin(yazi_, st).width;
      final ilkMi = q.dx - w < 6;
      final dx = son
          ? -w / 2
          : ilkMi
          ? 9.0
          : -w - 8;
      final dy = son
          ? -18.0
          : ilkMi
          ? 20.0
          : -9.0;
      final k = Rect.fromLTWH(q.dx + dx, q.dy + dy - 12, w, 15);
      if (!deger.any((r) => r.inflate(3).overlaps(k))) {
        deger.add(k);
        metinCiz(c, yazi_, q.dx + dx, q.dy + dy, st, saydam: t1);
      }
      final gs = yazi(12.5, k: 620);
      final gw = metin(yz.gunler[i], gs).width;
      final gx = (q.dx - gw / 2).clamp(8.0, xs - gw - 4);
      final gk = Rect.fromLTWH(gx, 0, gw, 10);
      if (!eksen.any((r) => r.inflate(16).overlaps(gk))) {
        eksen.add(gk);
        metinCiz(c, yz.gunler[i], gx, YolOlcek.alt + 24, gs, saydam: t1);
      }
    }
    if (v.kayit.length < 2 && t1 > 0) {
      final tp = metin(yz.bosluk, yazi(15, k: 560, sat: 1.3), enCok: 190);
      if (t1 > .5) tp.paint(c, Offset(20, uc.dy + 26));
    }

    // bugün: mor nokta ve direkteki çizgisi
    c.drawCircle(uc.translate(-1, 3), 11, _p..color = const Color(0x40080C18));
    c.drawCircle(uc, 9.6, _p..color = Renk.kemik);
    c.drawCircle(uc, 6.6, _p..color = Renk.mor2);
    _p.color = Renk.mor2;
    c.drawRect(
      Rect.fromLTWH(YolOlcek.px - 3, o.y(v.boy) - 1.6, YolOlcek.pw + 3, 3.2),
      _p,
    );
  }

  static void _kesik(Canvas c, Path y, Paint p, double dolu, double bos) {
    for (final ui.PathMetric m in y.computeMetrics()) {
      for (var d = 0.0; d < m.length; d += dolu + bos) {
        c.drawPath(m.extractPath(d, math.min(d + dolu, m.length)), p);
      }
    }
  }

  @override
  bool shouldRepaint(YolBoya e) =>
      e.v.boy != v.boy ||
      e.v.pot != v.pot ||
      e.v.kayit.length != v.kayit.length ||
      e.v.gecmis != v.gecmis ||
      e.aralik != aralik ||
      e.s != s ||
      e.kay != kay;
}

/// Parmağın altındaki gün: ince çizgi ve çizginin üstünde nokta.
class _GezBoya extends CustomPainter {
  final BoyVeri v;
  final ValueNotifier<double?> gez;
  final Animation<double> t;
  final double s, kay, sol;
  _GezBoya({
    required this.v,
    required this.gez,
    required this.t,
    required this.s,
    required this.kay,
    required this.sol,
  }) : super(repaint: gez);

  @override
  void paint(Canvas c, Size z) {
    final a = gez.value;
    if (a == null) return;
    final h = v.boyda(a);
    if (h == null) return;
    c.save();
    c.translate(sol, kay);
    c.scale(s);
    final o = YolOlcek(v, t.value * t.value * (3 - 2 * t.value));
    final q = Offset(o.x(a), o.y(h));
    final p = Paint()..color = Renk.kemik.withValues(alpha: .55);
    c.drawRect(Rect.fromLTRB(q.dx - .7, 162, q.dx + .7, YolOlcek.alt + 6), p);
    // direkteki karşılığı
    c.drawRect(
      Rect.fromLTRB(q.dx, q.dy - .6, YolOlcek.px, q.dy + .6),
      p..color = Renk.kemik.withValues(alpha: .3),
    );
    c.drawRect(
      Rect.fromLTWH(YolOlcek.px - 3, q.dy - 1.4, YolOlcek.pw + 3, 2.8),
      p..color = Renk.murekkep,
    );
    c.drawCircle(q, 9, p..color = Renk.murekkep);
    c.drawCircle(q, 6.4, p..color = Renk.kemik);
    c.restore();
  }

  @override
  bool shouldRepaint(_GezBoya e) => e.v != v || e.s != s;
}
