import 'dart:async';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

import '../../utils/haptics.dart';
import '../../utils/num_format.dart';
import '../../utils/units.dart';
import '../sahne.dart' show SahneResimleri;
import '../tema.dart';
import 'olc_direk.dart';

// Ölç sahnesi: gök, gerçek ölçekli boyalı direk, başa inen kol.

/// Direğin ölçeği: santim ya da inç. Bir birim 120 piksel, onda biri çentik.
class OlcBirim {
  final bool inc;
  const OlcBirim(this.inc);

  double get cm => inc ? UnitPrefs.cmPerInch : 1;
  double birime(double c) => c / cm;
  double cmye(double b) => b * cm;

  /// Sınırlar eski ölçüm sayfasındaki gibi 50 ile 250 cm arası.
  double get enAz => birime(inc ? 50.8 : 50.1);
  double get enCok => birime(249.9);

  /// Direğin üstündeki tam sayı.
  String etiket(int tam) => inc ? "${tam ~/ 12}'${tam % 12}\"" : '$tam';

  /// [adim]: onda bir birim.
  String yaz(int adim) => inc
      ? "${adim ~/ 120}'${((adim % 120) / 10).fixedL(1)}\""
      : (adim / 10).fixedL(1);
}

/// Direkte duran eski bir ölçüm çizgisi.
class OlcIzi {
  final double deger;
  final String ad;

  /// Adı hep yazılır; üstünden geçtiği sayı çekilir.
  final bool one;
  const OlcIzi(this.deger, this.ad, {this.one = false});
}

/// Direğin ve kolun hareketi. Değerler [OlcBirim] cinsinden.
class OlcDenetci extends ChangeNotifier {
  OlcDenetci(TickerProvider v, this.birim, double ilk) : _v = ilk, _h = ilk {
    _t = v.createTicker(_adim);
    _sonAdim = (ilk * 10).round();
  }

  final OlcBirim birim;
  late final Ticker _t;
  Duration _son = Duration.zero;

  double _v, _h; // görünen ve hedef değer
  double _hiz = 0; // birim/sn
  bool _tut = false;
  int _yon = 1;
  double _basY = 0, _basH = 0;
  double kal = 0; // kolun baştan kalkışı, px
  double _kalHedef = 0;
  int _sonAdim = 0;
  DateTime _sonTitre = DateTime(2000);

  /// Kullanıcı elledi mi; ellemediyse kayıtlı değer olduğu gibi kalır.
  bool oynadi = false;
  bool kilitli = false;

  /// Kayıt canlandırması: 0..1 (basış), çizgi 0..1.
  double basis = 0;
  double cizgi = 0;
  double acilis = 1;

  double get v => _v;

  /// Oturacağı durak, onda bir birim.
  int get adim => (_h * 10).round();

  static const px = 120.0;

  void haber() => notifyListeners();

  void _basla() {
    if (_t.isActive) return;
    _son = Duration.zero;
    _t.start();
  }

  void git(double deger) {
    if (kilitli) return;
    oynadi = true;
    _hiz = 0;
    _h = ((deger * 10).round() / 10).clamp(birim.enAz, birim.enCok);
    _basla();
  }

  void kaydirAdim(int n) => git((adim + n) / 10);

  /// Kayıtlı değere döner; "ellendi" saymaz.
  void yerlestir(double deger) {
    _hiz = 0;
    _h = deger;
    oynadi = false;
    _basla();
  }

  void durdur() => _hiz = 0;

  /// Kayıttan önce en yakın durağa oturur; kilitliyken de çalışır.
  void oturt() {
    _tut = false;
    _hiz = 0;
    _h = (_h * 10).round() / 10;
    _basla();
  }

  void tut(double y, {required bool direkte}) {
    if (kilitli) return;
    oynadi = true;
    _tut = true;
    _hiz = 0;
    _yon = direkte ? 1 : -1;
    _basY = y;
    _basH = _h = _v;
    _basla();
  }

  void surukle(double y, double olcek) {
    if (!_tut) return;
    final d = (y - _basY) / olcek;
    _h = (_basH + _yon * d / px).clamp(birim.enAz, birim.enCok);
    double tanh(double x) => (math.exp(2 * x) - 1) / (math.exp(2 * x) + 1);
    _kalHedef = _yon < 0 ? 14 * tanh(math.max(0, -d) / 50) : 0;
  }

  void birak(double pikselSn, double olcek) {
    if (!_tut) return;
    _tut = false;
    _hiz = (_yon * pikselSn / olcek / px).clamp(-4.2, 4.2);
    if (_hiz.abs() < .3) _hiz = 0;
    _basla();
  }

  void _adim(Duration g) {
    final sn = _son == Duration.zero
        ? 1 / 60
        : ((g - _son).inMicroseconds / 1e6).clamp(0.0, .05);
    _son = g;
    if (!_tut) {
      _kalHedef = 0;
      if (_hiz.abs() > .24) {
        _h = (_h + _hiz * sn).clamp(birim.enAz, birim.enCok);
        _hiz *= math.pow(.94, sn * 60).toDouble();
      } else {
        _hiz = 0;
        if (oynadi) _h = (_h * 10).round() / 10;
      }
    }
    if (!kilitli) {
      kal += (_kalHedef - kal) * takip(_tut ? .2 : .13, sn);
      if (!_tut && kal < .05) kal = 0;
    }
    _v += (_h - _v) * takip(.16, sn);
    if (!_tut && _hiz == 0 && (_h - _v).abs() < .002) {
      _v = _h;
      if (kal == 0 || kilitli) _t.stop();
    }
    _titre();
    notifyListeners();
  }

  /// Her çentikte ince, her tam sayıda belirgin.
  void _titre() {
    final a = (_v * 10).round();
    if (a == _sonAdim) return;
    final tam = (a ~/ 10) != (_sonAdim ~/ 10);
    _sonAdim = a;
    if (!oynadi) return;
    final n = DateTime.now();
    if (!tam && n.difference(_sonTitre).inMilliseconds < 28) return;
    _sonTitre = n;
    tam ? Haptics.success() : Haptics.select();
  }

  @override
  void dispose() {
    _t.dispose();
    super.dispose();
  }
}

/// Sahnenin yerleşimi; bütün ölçüler 393 genişliğe göre.
class OlcYeri {
  final double s, kay, sol;
  const OlcYeri(this.s, this.kay, this.sol);

  factory OlcYeri.icin(Size z, double ustPay) {
    final s = math.min(z.width, 560) / 393;
    // Uzun ekranda omuzların altı boş kalmasın.
    final kay = math.max(ustPay - 54 * s, z.height - 690 * s);
    return OlcYeri(s, kay, math.max(0, (z.width - 393 * s) / 2));
  }

  double x(double v) => sol + v * s;
  double y(double v) => kay + v * s;
}

/// Göğü, direği, kolu, genci ve sayıyı çizer; dikey sürüklemeyi taşır.
class OlcSahne extends StatefulWidget {
  final OlcDenetci d;
  final List<OlcIzi> izler;

  /// 0 sabah, 1 ikindi, 2 akşam.
  final int vakit;
  final List<Widget> Function(OlcYeri y) ustu;
  const OlcSahne({
    super.key,
    required this.d,
    required this.izler,
    required this.vakit,
    required this.ustu,
  });

  @override
  State<OlcSahne> createState() => _OlcSahneState();
}

class _OlcSahneState extends State<OlcSahne> {
  static ui.Image? _profil, _temas;
  static final _gok = <int, ui.Image>{};
  static final _serit = <int, ui.Image>{};

  @override
  void initState() {
    super.initState();
    unawaited(_yukle());
  }

  @override
  void didUpdateWidget(OlcSahne e) {
    super.didUpdateWidget(e);
    if (e.vakit != widget.vakit) unawaited(_yukle());
  }

  Future<void> _yukle() async {
    try {
      final v = widget.vakit;
      await Future.wait([
        DirekResim.yukle(),
        if (_profil == null) ...[
          SahneResimleri.coz(
            'assets/gokyuzu/profil.webp',
            1110,
          ).then((i) => _profil = i),
          SahneResimleri.coz(
            'assets/gokyuzu/temas.webp',
            1110,
          ).then((i) => _temas = i),
        ],
        if (!_gok.containsKey(v))
          SahneResimleri.coz(
            'assets/gokyuzu/${const ['levha-sabah', 'levha-ikindi', 'levha-boyum'][v]}.webp',
            1080,
          ).then((i) => _gok[v] = i),
      ]);
      if (mounted) setState(() {});
    } catch (e) {
      debugPrint('Ölç görselleri açılmadı: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final ust = MediaQuery.viewPaddingOf(context).top;
    return LayoutBuilder(
      builder: (context, k) {
        final z = k.biggest;
        final yer = OlcYeri.icin(z, ust);
        final d = widget.d;
        return Stack(
          clipBehavior: Clip.hardEdge,
          children: [
            Positioned.fill(
              child: Semantics(
                slider: true,
                value: d.birim.yaz(d.adim),
                increasedValue: d.birim.yaz(d.adim + 1),
                decreasedValue: d.birim.yaz(d.adim - 1),
                onIncrease: () => d.kaydirAdim(1),
                onDecrease: () => d.kaydirAdim(-1),
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onVerticalDragDown: (_) => d.durdur(),
                  onVerticalDragStart: (e) {
                    final x = (e.localPosition.dx - yer.sol) / yer.s;
                    final y = (e.localPosition.dy - yer.kay) / yer.s;
                    d.tut(
                      e.localPosition.dy,
                      direkte: x >= 0 && x <= 146 && (y < 266 || y > 328),
                    );
                  },
                  onVerticalDragUpdate: (e) =>
                      d.surukle(e.localPosition.dy, yer.s),
                  onVerticalDragEnd: (e) =>
                      d.birak(e.velocity.pixelsPerSecond.dy, yer.s),
                  onVerticalDragCancel: () => d.birak(0, yer.s),
                  child: RepaintBoundary(
                    child: CustomPaint(
                      painter: _SahneBoya(
                        d: d,
                        yer: yer,
                        izler: widget.izler,
                        gok: _gok[widget.vakit] ?? _gok.values.firstOrNull,
                        serit: _gokSeridi(widget.vakit, z, yer),
                        profil: _profil,
                        temas: _temas,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            ...widget.ustu(yer),
          ],
        );
      },
    );
  }

  /// Direğin tepesini göğe eriten hazır gök parçası; her karede katman
  /// açmamak için bir kez üretilir.
  ui.Image? _gokSeridi(int v, Size z, OlcYeri yer) {
    final g = _gok[v];
    if (g == null) return null;
    final k = Object.hash(v, z.width.round(), z.height.round() ~/ 40);
    final eski = _serit[k];
    if (eski != null) return eski;
    if (_serit.length > 12) _serit.clear();
    final r = ui.PictureRecorder();
    final c = Canvas(r)..scale(1.5);
    final kutu = Rect.fromLTWH(0, 0, 160 * yer.s, 124 * yer.s);
    c.saveLayer(kutu, Paint());
    c.translate(-yer.sol, 0);
    _gokCiz(c, g, z);
    c.translate(yer.sol, 0);
    // Kutudan taşırılır: tam sınırda biterse son piksel sırası yarım silinir
    // ve direğin üstünde kıl gibi bir çizgi kalır.
    c.drawRect(
      kutu.inflate(4),
      Paint()
        ..blendMode = BlendMode.dstIn
        ..shader = ui.Gradient.linear(
          Offset(0, 20 * yer.s),
          Offset(0, 122 * yer.s),
          const [Colors.white, Color(0x00FFFFFF)],
        ),
    );
    c.restore();
    return _serit[k] = r.endRecording().toImageSync(
      (kutu.width * 1.5).ceil(),
      (kutu.height * 1.5).ceil(),
    );
  }
}

/// Göğü üstten hizalı, kutuyu dolduracak biçimde çizer.
void _gokCiz(Canvas c, ui.Image g, Size z) {
  final o = math.max(z.width / g.width, z.height / g.height);
  final w = g.width * o, h = g.height * o;
  resimCiz(c, g, Rect.fromLTWH((z.width - w) / 2, 0, w, h));
}

class _SahneBoya extends CustomPainter {
  final OlcDenetci d;
  final OlcYeri yer;
  final List<OlcIzi> izler;
  final ui.Image? gok, serit, profil, temas;

  _SahneBoya({
    required this.d,
    required this.yer,
    required this.izler,
    required this.gok,
    required this.serit,
    required this.profil,
    required this.temas,
  }) : super(repaint: d);

  static const _bas = 304.0; // başın tepesi
  static const _w = 116.0;
  static final _p = Paint();

  @override
  void paint(Canvas canvas, Size z) {
    // Kenar yumuşatılırsa kesirli yükseklikte en alt sıradan gök sızar ve açık
    // bir çizgi kalır.
    canvas.clipRect(Offset.zero & z, doAntiAlias: false);
    canvas.drawRect(Offset.zero & z, _p..color = Renk.zemin);
    if (gok != null) _gokCiz(canvas, gok!, z);

    canvas.save();
    canvas.translate(yer.sol, yer.kay);
    canvas.scale(yer.s);
    final tepe = -yer.kay / yer.s;
    final dip = (z.height - yer.kay) / yer.s;
    canvas.save();
    canvas.translate(20, 0);
    _direk(canvas, tepe, dip);
    canvas.restore();
    canvas.restore();

    if (serit != null) {
      canvas.drawImageRect(
        serit!,
        Rect.fromLTWH(0, 0, serit!.width.toDouble(), serit!.height.toDouble()),
        Rect.fromLTWH(yer.sol, 0, 160 * yer.s, 124 * yer.s),
        Paint()..filterQuality = FilterQuality.low,
      );
    }

    canvas.save();
    canvas.translate(yer.sol, yer.kay);
    canvas.scale(yer.s);
    final gir = d.acilis;
    if (profil != null) {
      resimCiz(
        canvas,
        profil!,
        Rect.fromLTWH(24, 280 + d.basis * 2.4, 372, 372 * 1400 / 1304),
      );
    }
    final kal = d.kal + 150 * (1 - gir);
    if (temas != null) {
      final t = Rect.fromLTWH(24, 280 + d.basis * 2.4, 372, 372 * 154 / 1304);
      final g = 1 - (kal / 9).clamp(0.0, 1.0);
      if (g > 0) resimCiz(canvas, temas!, t, saydam: g);
      if (d.basis > 0) resimCiz(canvas, temas!, t, saydam: d.basis);
    }
    _kol(canvas, kal - d.basis * 2.4);
    Makara(
      yaz: d.birim.yaz,
      punto: 119,
      hane: 50.5,
    ).ciz(canvas, const Offset(148, 108), d.v * 10, enCok: 225);
    canvas.restore();

    final r = Rect.fromLTRB(0, z.height - 190 * yer.s, z.width, z.height);
    canvas.drawRect(
      Rect.fromLTRB(r.left, r.top, r.right, r.bottom + 1),
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0x000F131A), Color(0xB30F131A), Renk.zemin],
          stops: [0, .62, .97],
        ).createShader(r),
    );
  }

  void _direk(Canvas c, double tepe, double dip) {
    const px = OlcDenetci.px;
    final v = d.v;
    final kal = d.kal + 150 * (1 - d.acilis);
    // Kol başta dururken direk onun arkasından kayar.
    double yv(double n) => _bas - (n - v) * px;
    final kutu = Rect.fromLTRB(0, tepe, _w, dip);
    direkGolgesi(c, kutu, g: .3, bul: 12);
    final ust = v + (_bas - tepe) / px;
    direkCiz(c, kutu, ustDeger: ust, cm: px);
    c.save();
    c.clipRect(kutu);
    final tutUst = 270 - kal, tutAlt = tutUst + 54;
    final oneIz = izler.where((i) => i.one).firstOrNull;
    final one = oneIz == null ? null : yv(oneIz.deger);
    for (var k = (ust * 10).ceil(); ; k--) {
      final y = yv(k / 10);
      if (y > dip + 46) break;
      final tam = k % 10 == 0, yarim = k % 5 == 0;
      final renk = maviBant(k ~/ 10) ? Renk.kemik : const Color(0xFF1A2230);
      if (!tam) {
        final u = yarim ? 32.0 : 19.0;
        c.drawRect(
          Rect.fromLTWH(_w - u, y - .8, u, 1.6),
          _p..color = renk.withValues(alpha: .94),
        );
      } else {
        // Sayı tutamağın altına girerken söner.
        final su = y - 43, sa = y - 12;
        final g = ((math.max(tutUst - sa, su - tutAlt) - 3) / 16).clamp(
          0.0,
          1.0,
        );
        // Yeni çizginin üstüne geldiği sayı, çizgi boyanırken silinir.
        final alt_ = one != null && su < one + 5 && sa > one - 5
            ? 0.0
            : su < _bas + 5 && sa > _bas - 5
            ? 1 - d.cizgi
            : 1.0;
        final yz = d.birim.etiket(k ~/ 10);
        metinCiz(
          c,
          yz,
          14,
          y - 13,
          dar(d.birim.inc ? 34 : 40, g: 62, renk: renk),
          saydam: .94 * g * alt_,
        );
      }
    }
    final yazili = <double>[];
    void tarih(String s, double y, TextStyle st) {
      if (yazili.any((q) => (q - y).abs() < 13)) return;
      yazili.add(y);
      metinCiz(c, s, 14, y, st, saydam: .95);
    }

    for (final i in izler) {
      final y = yv(i.deger);
      if (y < tepe - 20 || y > dip + 20) continue;
      final mavi = maviBant(i.deger.floor());
      final renk = mavi ? Renk.kemik : const Color(0xFF1A2230);
      final f = (i.deger - i.deger.floor()) * px;
      // Sayının ortasına düşen çizgi onu çizmez, sağından başlar.
      final bas = !i.one && f > 11 && f < 44 ? 80.0 : 0.0;
      fircaCizgisi(
        c,
        bas,
        _w,
        y,
        renk: renk.withValues(alpha: .92),
        kalin: 2.6,
      );
      // Tarih, tam sayının yazısına değmiyorsa yazılır.
      // Öne çıkan çizginin adı sayı çekildiği için hep yazılır; çok alttaysa
      // sayının dibine değil çizginin altına.
      final alta = f >= 60 || (i.one && f < 7), ustte = f >= 40 || i.one;
      final st = yazi(11.5, k: 700, renk: renk);
      if (alta) {
        tarih(i.ad, y + 13, st);
      } else if (ustte) {
        tarih(i.ad, y - 6, st);
      }
    }
    if (d.cizgi > 0) {
      fircaCizgisi(c, 0, _w, _bas, renk: Renk.mor2, kalin: 5, f: d.cizgi);
    }
    final gs = Rect.fromLTWH(0, tutAlt - 6, _w, 26);
    c.drawRect(
      gs,
      Paint()
        ..shader = ui.Gradient.linear(
          gs.topLeft,
          gs.bottomLeft,
          const [Color(0xB8060816), Color(0x4D060816), Color(0x00060816)],
          const [0, .45, 1],
        ),
    );
    c.restore();
  }

  void _kol(Canvas c, double kal) {
    c.save();
    c.translate(0, -kal);
    // çubuk
    final i = Rect.fromLTWH(72, 289, 262, 15);
    final rr = RRect.fromRectAndCorners(
      i,
      topRight: const Radius.circular(5),
      bottomRight: const Radius.circular(5),
    );
    c.drawRRect(
      rr,
      Paint()
        ..shader = ui.Gradient.linear(
          i.topLeft,
          i.bottomLeft,
          const [
            Color(0xFFA77BFF),
            Color(0xFF7F43F0),
            Color(0xFF6D28D9),
            Color(0xFF4A169E),
          ],
          const [0, .14, .52, 1],
        ),
    );
    // tutamak
    final b = Rect.fromLTWH(12, 270, 132, 54);
    final br = RRect.fromRectAndRadius(b, const Radius.circular(9));
    c.drawRRect(
      br.shift(const Offset(-3, 7)),
      Paint()
        ..color = const Color(0x59000000)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6),
    );
    c.drawRRect(
      br,
      Paint()
        ..shader = ui.Gradient.linear(
          b.centerLeft,
          b.centerRight,
          const [
            Color(0xFF2B0D62),
            Color(0xFF4A179F),
            Color(0xFF6325C7),
            Color(0xFF8A54F5),
            Color(0xFF9B6BFA),
            Color(0xFF7436E4),
            Color(0xFF4B1A9C),
          ],
          const [0, .14, .38, .7, .76, .86, 1],
        ),
    );
    c.save();
    c.clipRRect(br);
    c.drawRect(
      Rect.fromLTWH(b.left, b.top, b.width, 1.5),
      _p..color = const Color(0x6BFFEEE1),
    );
    c.drawRect(
      Rect.fromLTWH(b.left, b.bottom - 2, b.width, 2),
      _p..color = const Color(0x8014023C),
    );
    c.restore();
    final ok = Paint()
      ..color = Renk.kemik.withValues(alpha: 1 - d.cizgi)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.4
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    for (final y in [-1, 1]) {
      c.drawPath(
        Path()
          ..moveTo(72.6, 297 + y * 5.5)
          ..relativeLineTo(5.4, y * 5.4)
          ..relativeLineTo(5.4, -y * 5.4),
        ok,
      );
    }
    c.restore();
  }

  @override
  bool shouldRepaint(_SahneBoya e) =>
      e.gok != gok ||
      e.serit != serit ||
      e.profil != profil ||
      e.yer.s != yer.s ||
      e.yer.kay != yer.kay ||
      e.izler != izler;
}
