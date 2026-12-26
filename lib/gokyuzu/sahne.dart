import 'dart:async';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';

import '../utils/haptics.dart';
import '../utils/saat.dart';
import 'gun.dart';
import 'parcalar.dart';
import 'tema.dart';

/// Baş sahne: dört göğün önünde dev boy rakamı, onun önünde bara asılan
/// kişi. Altta günün cetveli. Yana sürükleyince gün akar: gök değişir,
/// rakam o saatteki boya döner, bırakınca ağırca şimdiye geri gelir.
class GokSahne extends StatefulWidget {
  final Gun gun;

  /// Durağan hâlde yazan boy (son ölçüm), cm.
  final double boy;

  /// Rakamın kullanıcının biriminde yazılışı.
  final String Function(double cm) yaz;

  /// Farkların yazılışı ("1,3 cm").
  final String Function(double cm) fark;
  final String birim;
  final String ustYazi;
  final String yanYazi;
  final VoidCallback olc;
  final ValueNotifier<double> kaydir;
  final DateTime Function()? saat;

  /// Açılışta sabahtan şimdiye bir kez süzülür.
  final bool gir;
  final Widget? sag;

  /// Bardaki sporcu kız mı.
  final bool kiz;

  /// Turun Ölç düğmesini bulduğu anahtar.
  final Key? olcYeri;

  const GokSahne({
    super.key,
    required this.gun,
    required this.boy,
    required this.yaz,
    required this.fark,
    required this.birim,
    required this.ustYazi,
    required this.yanYazi,
    required this.olc,
    required this.kaydir,
    this.saat,
    this.gir = true,
    this.sag,
    this.kiz = false,
    this.olcYeri,
  });

  /// Sahnenin 393 genişlikte, 54 çentikteki boyu.
  static const yuk = 402.0;

  static double yukseklik(BuildContext c) {
    final s = olcek(c);
    return yuk * s + (MediaQuery.viewPaddingOf(c).top - 54 * s);
  }

  static double olcek(BuildContext c) => _olcek(MediaQuery.sizeOf(c).width);
  static double _olcek(double en) => math.min(en, 620) / 393;

  @override
  State<GokSahne> createState() => _GokSahneState();
}

/// Göğün ve kişinin çözülmüş resimleri. Uygulama boyunca bir kez yüklenir.
class SahneResimleri {
  SahneResimleri._();
  static const _ad = ['sabah', 'ogle', 'ikindi', 'gece'];
  static final gok = List<ui.Image?>.filled(4, null);
  static final kisi = List<ui.Image?>.filled(4, null);
  static final degisti = ValueNotifier<int>(0);
  static int _en = 0;
  static bool _kiz = false;
  static Future<void>? _ilk;

  /// Bardaki sporcunun [vakit]teki resmi; kızda ve erkekte ayrı kişi.
  static String kisiYolu(String vakit, {required bool kiz}) =>
      'assets/gokyuzu/kisi-${kiz ? 'kiz-' : ''}$vakit.webp';

  /// Uygulama açılmadan ilk katmanı çözer: ana ekran ilk karede dolu gelir.
  /// Yavaş cihazda beklemez, resimler o zaman arkadan belirir.
  static Future<void> hazirla(Gun gun, {bool kiz = false}) async {
    final v = ui.PlatformDispatcher.instance.implicitView;
    if (v == null || v.physicalSize.isEmpty) return;
    final en = v.physicalSize.width / v.devicePixelRatio;
    final (a, b, f) = gun.gok(gun.dakika(DateTime.now()));
    yukle(
      math.min(1300, (434 * GokSahne._olcek(en) * v.devicePixelRatio).ceil()),
      f > .5 ? b : a,
      kiz: kiz,
    ).ignore();
    await _ilk?.timeout(const Duration(milliseconds: 1200), onTimeout: () {});
  }

  static Future<ui.Image> coz(String yol, int en) async {
    final v = await rootBundle.load(yol);
    final b = await ui.ImmutableBuffer.fromUint8List(v.buffer.asUint8List());
    final c = await ui.instantiateImageCodecFromBuffer(b, targetWidth: en);
    final k = await c.getNextFrame();
    c.dispose();
    return k.image;
  }

  /// [once] ilk gereken katman; ötekiler arkasından gelir.
  /// [kiz] verilmezse son bilinen kişi kalır.
  static Future<void> yukle(int en, int once, {bool? kiz}) async {
    final k = kiz ?? _kiz;
    final yeniKisi = k != _kiz;
    if (en <= _en && !yeniKisi) return;
    if (yeniKisi) kisi.fillRange(0, 4, null);
    final yeniGok = en > _en;
    _kiz = k;
    en = _en = math.max(en, _en);
    Future<void> biri(int i) async {
      final r = await Future.wait([
        coz(kisiYolu(_ad[i], kiz: k), en),
        if (yeniGok) coz('assets/gokyuzu/gok-${_ad[i]}.webp', en),
      ]);
      // Bu arada kişi değiştiyse eskisi yenisinin üstüne yazılmaz.
      if (k == _kiz) kisi[i] = r[0];
      if (yeniGok) gok[i] = r[1];
      degisti.value++;
    }

    await (_ilk = biri(once));
    for (var i = 0; i < 4; i++) {
      if (i != once) await biri(i);
    }
  }
}

class _Durum extends ChangeNotifier {
  double gd = 0; // görünen dakika
  double gec = 0; // 0 ölçüm yazar, 1 o saatin boyu
  double rakamGir = 1; // rakamın girişi
  double kisiGir = 1;
  double gorunur = 1; // resimlerin belirmesi
  double deger = 0; // makaradaki değer, cm
  void haber() => notifyListeners();
}

class _GokSahneState extends State<GokSahne>
    with SingleTickerProviderStateMixin, WidgetsBindingObserver {
  final _d = _Durum();
  late final Ticker _t;
  Duration _son = Duration.zero;

  double _simdi = 0, _hedef = 0, _hiz = 0;
  bool _tut = false;
  double _bekle = 0; // şimdiye dönmeden önce kalan süre, sn
  double? _giris; // açılış süzülmesinin geçen süresi
  Timer? _dakika;
  double _girisBas = 0;
  String _sonHane = '';

  final _ust = ValueNotifier<String?>(null);
  final _yan = ValueNotifier<String?>(null);

  DateTime get _an => widget.saat?.call() ?? DateTime.now();

  @override
  void initState() {
    super.initState();
    _t = createTicker(_adim);
    _simdi = widget.gun.dakika(_an);
    _d
      ..gd = _simdi
      ..deger = widget.boy;
    _hedef = _simdi;
    WidgetsBinding.instance.addObserver(this);
    // Ekran açık kalırsa saat ve boy yerinde saymaz.
    _dakika = Timer.periodic(const Duration(seconds: 30), (_) {
      if (_t.isActive) return;
      final y = widget.gun.dakika(_an);
      if ((y - _simdi).abs() < .9) return;
      _simdi = y;
      _basla();
    });
    if (widget.gir) {
      _giris = 0;
      _girisBas = math.max(0, _simdi - 420);
      _d
        ..gd = _girisBas
        ..rakamGir = 0
        ..kisiGir = 0;
      WidgetsBinding.instance.addPostFrameCallback((_) => _basla());
    }
    SahneResimleri.degisti.addListener(_resimGeldi);
  }

  void _resimGeldi() {
    if (mounted) _d.haber();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final en =
        434 * GokSahne.olcek(context) * MediaQuery.devicePixelRatioOf(context);
    final (a, b, f) = widget.gun.gok(_d.gd);
    SahneResimleri.yukle(
      math.min(1300, en.ceil()),
      f > .5 ? b : a,
      kiz: widget.kiz,
    );
  }

  @override
  void didUpdateWidget(GokSahne e) {
    super.didUpdateWidget(e);
    if (e.kiz != widget.kiz) didChangeDependencies();
    if (e.boy != widget.boy || e.gun != widget.gun) {
      _simdi = widget.gun.dakika(_an);
      if (!_tut && _giris == null) {
        _hedef = _simdi;
        _bekle = 0;
      }
      _basla(); // rakam yeni ölçüme döner
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState s) {
    if (s != AppLifecycleState.resumed) return;
    _simdi = widget.gun.dakika(_an);
    _basla();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _dakika?.cancel();
    SahneResimleri.degisti.removeListener(_resimGeldi);
    _t.dispose();
    _d.dispose();
    _ust.dispose();
    _yan.dispose();
    super.dispose();
  }

  void _basla() {
    if (!mounted || _t.isActive) return;
    _son = Duration.zero;
    _t.start();
  }

  void _adim(Duration gecen) {
    final sn = _son == Duration.zero
        ? 1 / 60
        : ((gecen - _son).inMicroseconds / 1e6).clamp(0.0, .05);
    _son = gecen;

    if (_giris != null) {
      _giris = _giris! + sn;
      final g = _giris!;
      double ag(double a, double b) =>
          Hareket.agir.transform(((g - a) / (b - a)).clamp(0.0, 1.0));
      _d
        ..rakamGir = ag(.05, 1.0)
        ..kisiGir = ag(0, .85)
        ..gd =
            _girisBas +
            (_simdi - _girisBas) *
                Curves.easeInOutCubic.transform((g / 1.7).clamp(0.0, 1.0));
      if (g >= 1.7) {
        _giris = null;
        _d.gd = _hedef = _simdi;
      }
      _d.haber();
      if (_giris == null) _t.stop();
      return;
    }

    if (_tut) {
      _d.gd += (_hedef - _d.gd) * takip(.17, sn);
    } else if (_hiz.abs() > 15) {
      // dakika/sn; parmak kalkınca eylemsizlik
      _hedef = (_hedef + _hiz * sn).clamp(0.0, 1440.0);
      _hiz *= math.pow(.93, sn * 60).toDouble();
      _d.gd += (_hedef - _d.gd) * takip(.17, sn);
      _bekle = .65;
    } else if (_bekle > 0) {
      _bekle -= sn;
      _d.gd += (_hedef - _d.gd) * takip(.17, sn);
    } else {
      _d.gd += (_simdi - _d.gd) * takip(.055, sn);
      _hedef = _d.gd;
    }

    final donuk = !_tut && _bekle <= 0 && (_d.gd - _simdi).abs() < 1;
    if (donuk) _d.gd = _hedef = _simdi;
    final uzak = _tut || (_d.gd - _simdi).abs() > 4;
    _d.gec = (_d.gec + (uzak ? sn : -sn) / .3).clamp(0.0, 1.0);

    final g = widget.gun;
    final o = g.boy(_d.gd);
    final hedefDeger = widget.boy + (o - widget.boy) * yumusak(_d.gec, 0, 1);
    // Yeni ölçümde makara ağırca döner, sürüklerken eli izler.
    final fark = hedefDeger - _d.deger;
    _d.deger += uzak || fark.abs() < .004 ? fark : fark * takip(.09, sn);

    final h = widget.yaz(_d.deger);
    if (uzak && h != _sonHane) {
      if (_sonHane.isNotEmpty) Haptics.select();
      _sonHane = h;
    }
    _yazilar(uzak, o);
    _d.haber();
    if (donuk && _d.gec <= 0 && (hedefDeger - _d.deger).abs() < .004) {
      _t.stop();
    }
  }

  void _yazilar(bool uzak, double o) {
    if (!uzak) {
      _ust.value = null;
      _yan.value = null;
      return;
    }
    final g = widget.gun;
    final gd = _d.gd;
    final yuvarla = (o * 10).round() / 10;
    final indi = g.sabah - o;
    final c = context;
    final dk = g.saat(gd);
    final boy = widget.birim.isEmpty
        ? widget.yaz(yuvarla)
        : '${widget.yaz(yuvarla)}\u00A0${widget.birim}';
    _ust.value = gd > 1436
        ? c.m(
            'Yarın sabah yeniden ${widget.yaz(g.sabah)}',
            'Back to {0} tomorrow',
            [widget.yaz(g.sabah)],
          )
        // Sayı ile birim tek değer: sağdan sola yazıda ikisi ayrılmaz.
        : c.m('${saatteYaz(c, dk)} $boy', '{0} {1}§height, time', [
            boy,
            saatteYaz(c, dk),
          ]);
    final gece = (g.yatis - g.kalkis) % 1440;
    _yan.value = gd <= _simdi
        ? indi < .05
              ? c.m('Günün en uzun anı', 'Your tallest moment of the day')
              : c.m(
                  'Sabahtan beri ${widget.fark(indi)} indin',
                  'You settled {0} since morning',
                  [widget.fark(indi)],
                )
        : gd < gece
        ? c.m(
            'Sabahtan beri ${widget.fark(indi)} inmiş olursun',
            'You will have settled {0}',
            [widget.fark(indi)],
          )
        : gd < gece + 140
        ? c.m(
            'Gece ${widget.fark(g.kayip)} geri alırsın',
            'You get {0} back overnight',
            [widget.fark(g.kayip)],
          )
        : c.m(
            'Uykuda ${widget.fark(g.kayip - indi)} geri almış olursun',
            'Sleep will have returned {0}',
            [widget.fark(g.kayip - indi)],
          );
  }

  void _tutBasla(DragStartDetails e) {
    _giris = null;
    _d
      ..rakamGir = 1
      ..kisiGir = 1;
    _tut = true;
    _hiz = 0;
    _hedef = _d.gd;
    _sonHane = widget.yaz(_d.deger);
    _basla();
  }

  double get _px => .62 * GokSahne.olcek(context);

  void _tutKay(DragUpdateDetails e) =>
      _hedef = (_hedef - e.delta.dx / _px * 1.15).clamp(0.0, 1440.0);

  void _birak(double hiz) {
    _tut = false;
    _hiz = (-hiz / _px).clamp(-1560.0, 1560.0);
    _bekle = .65;
    _basla();
  }

  @override
  Widget build(BuildContext context) {
    final s = GokSahne.olcek(context);
    final kay = MediaQuery.viewPaddingOf(context).top - 54 * s;
    final en = MediaQuery.sizeOf(context).width;
    final sol = math.max(0.0, (en - 393 * s) / 2);
    final ikiSatir = MediaQuery.textScalerOf(context).scale(15) * 1.28 * 2;
    return SizedBox(
      height: GokSahne.yukseklik(context),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onHorizontalDragStart: _tutBasla,
        onHorizontalDragUpdate: _tutKay,
        onHorizontalDragEnd: (e) => _birak(e.velocity.pixelsPerSecond.dx),
        onHorizontalDragCancel: () {
          if (_tut) _birak(0);
        },
        child: Stack(
          clipBehavior: Clip.hardEdge,
          children: [
            Positioned.fill(
              child: Semantics(
                label: '${widget.yaz(widget.boy)} ${widget.birim}',
                child: RepaintBoundary(
                  child: CustomPaint(
                    painter: _SahneBoya(
                      d: _d,
                      gun: widget.gun,
                      yaz: widget.yaz,
                      simdi: () => _simdi,
                      s: s,
                      kay: kay,
                      kiz: widget.kiz,
                      kaydir: widget.kaydir,
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              left: sol + 20 * s,
              right: sol + 20 * s,
              top: 54 * s + kay,
              height: 44,
              child: Row(
                children: [
                  Expanded(
                    child: _DegisenYazi(
                      _ust,
                      widget.ustYazi,
                      yazi(16, k: 600, sat: 1.2),
                      satir: 1,
                    ),
                  ),
                  if (widget.sag != null) ...[
                    const SizedBox(width: 10),
                    widget.sag!,
                  ],
                ],
              ),
            ),
            Positioned(
              left: sol + 20 * s,
              // İki satırın dibi sabit: uzun dillerde üçüncü satır yukarı büyür,
              // altındaki saat cetveline binmez.
              top: 0,
              height: 316 * s + kay - 2 + ikiSatir,
              width: 142 * s,
              child: Align(
                alignment: AlignmentDirectional.bottomStart,
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: ikiSatir,
                    minWidth: 142 * s,
                  ),
                  child: _DegisenYazi(
                    _yan,
                    widget.yanYazi,
                    yazi(15, k: 560, sat: 1.28),
                    satir: 3,
                  ),
                ),
              ),
            ),
            Positioned(
              right: sol + 20 * s,
              top: 314 * s + kay - 4,
              child: KeyedSubtree(
                key: widget.olcYeri,
                child: _OlcDugme(widget.olc),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DegisenYazi extends StatelessWidget {
  final ValueNotifier<String?> d;
  final String duran;
  final TextStyle stil;
  final int satir;
  const _DegisenYazi(this.d, this.duran, this.stil, {required this.satir});
  @override
  Widget build(BuildContext context) => ValueListenableBuilder<String?>(
    valueListenable: d,
    builder: (_, v, _) => satir == 1
        ? TekSatir(v ?? duran, stil)
        : Text(
            v ?? duran,
            maxLines: satir,
            overflow: TextOverflow.ellipsis,
            style: stil,
          ),
  );
}

class _OlcDugme extends StatelessWidget {
  final VoidCallback dokun;
  const _OlcDugme(this.dokun);
  @override
  Widget build(BuildContext context) => Basilir(
    dokun: dokun,
    etiket: context.m('Ölç', 'Measure'),
    child: CustomPaint(
      painter: const YuzeyBoya(
        renkler: [Color(0xB8202734), Color(0xB80F131A)],
        duraklar: null,
        kose: Olcu.dugmeKose,
        isik: .3,
        golge: 0,
        altKoyu: .2,
      ),
      child: Container(
        height: 48,
        padding: const EdgeInsetsDirectional.fromSTEB(14, 0, 18, 0),
        child: Row(
          children: [
            const Simge(Cizim.boyum, boy: 21, kalin: 2),
            const SizedBox(width: 8),
            Text(context.m('Ölç', 'Measure'), style: yazi(17, k: 700)),
          ],
        ),
      ),
    ),
  );
}

class _SahneBoya extends CustomPainter {
  final _Durum d;
  final Gun gun;
  final String Function(double) yaz;
  final double Function() simdi;
  final double s, kay;
  final bool kiz;
  final ValueNotifier<double> kaydir;

  _SahneBoya({
    required this.d,
    required this.gun,
    required this.yaz,
    required this.simdi,
    required this.s,
    required this.kay,
    required this.kiz,
    required this.kaydir,
  }) : super(repaint: Listenable.merge([d, kaydir]));

  static final _hane = <String, TextPainter>{};
  static TextPainter _tp(String c, TextStyle st, [String on = '']) =>
      _hane.putIfAbsent(
        '$on$c',
        () => TextPainter(
          text: TextSpan(text: c, style: st),
          textDirection: TextDirection.ltr,
        )..layout(),
      );

  @override
  void paint(Canvas canvas, Size z) {
    canvas.clipRect(Offset.zero & z);
    canvas.drawRect(Offset.zero & z, Paint()..color = Renk.zemin);
    final sol = math.max(0.0, (z.width - 393 * s) / 2);
    final y = kaydir.value.clamp(0.0, z.height);
    final (a, b, f) = gun.gok(d.gd);
    final p = (d.gd - simdi()) / 900;

    canvas.save();
    canvas.translate(sol, 0);
    canvas.scale(s);
    final k = kay / s;
    final ust = math.min(0.0, -6 + k);
    // Tablette sahne enine büyür: gök iki yanda aynalanır, bar sağa uzar.
    final genis = sol > 0;

    // gök: sayfadan yavaş kalkar
    _kat(
      canvas,
      SahneResimleri.gok,
      a,
      b,
      f,
      Offset(-23 + (p * 5).clamp(-6.0, 6.0), ust + y / s * .42),
      ayna: genis,
    );

    // rakam: göğün önünde, kişinin arkasında
    canvas.save();
    canvas.translate(0, k + y / s * .26 + 46 * (1 - d.rakamGir));
    _rakam(canvas, d.rakamGir);
    canvas.restore();

    // kişi
    _kat(
      canvas,
      SahneResimleri.kisi,
      a,
      b,
      f,
      Offset(-23 - (p * 7).clamp(-7.0, 7.0), ust + 12 * (1 - d.kisiGir)),
      uzat: genis && !kiz,
    );
    canvas.restore();

    // alt örtü
    final t = z.height * .64;
    final r = Rect.fromLTRB(0, t, z.width, z.height);
    canvas.drawRect(
      r,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0x000F131A),
            Color(0x8C0F131A),
            Color(0xED0F131A),
            Renk.zemin,
          ],
          stops: [0, .34, .7, .95],
        ).createShader(r),
    );

    canvas.save();
    canvas.translate(z.width / 2, z.height - 52 * s);
    canvas.scale(s);
    _cetvel(canvas, z.width / s);
    canvas.restore();
  }

  void _kat(
    Canvas canvas,
    List<ui.Image?> l,
    int a,
    int b,
    double f,
    Offset o, {
    bool ayna = false,
    bool uzat = false,
  }) {
    void bas(ui.Image im, double g) {
      final kagit = Paint()
        ..filterQuality = FilterQuality.medium
        ..color = Color.fromRGBO(0, 0, 0, g);
      final w = im.width.toDouble(), h = im.height.toDouble();
      final kaynak = Rect.fromLTWH(0, 0, w, h);
      canvas.drawImageRect(
        im,
        kaynak,
        Rect.fromLTWH(o.dx, o.dy, 434, 494),
        kagit,
      );
      if (ayna) {
        for (final x in [o.dx + .5, o.dx + 867.5]) {
          canvas.save();
          canvas.translate(x, o.dy);
          canvas.scale(-1, 1);
          canvas.drawImageRect(
            im,
            kaynak,
            const Rect.fromLTWH(0, 0, 434, 494),
            kagit,
          );
          canvas.restore();
        }
      }
      if (uzat) {
        // Barın sağ ucundaki 36 birim, eğimiyle birlikte yinelenir.
        final dilim = Rect.fromLTWH(w * (1 - 36 / 434), 0, w * 36 / 434, h);
        for (var n = 1; n <= 8; n++) {
          canvas.drawImageRect(
            im,
            dilim,
            Rect.fromLTWH(o.dx + 398 + 35.7 * n, o.dy - 5.2 * n, 36, 494),
            kagit,
          );
        }
      }
    }

    void ciz(int i, double g) {
      final im = l[i];
      if (im != null && g > 0) bas(im, g);
    }

    final alt = l[a] ?? l[b] ?? l.whereType<ui.Image>().firstOrNull;
    if (alt == null) return;
    if (l[a] == null) {
      bas(alt, 1);
      return;
    }
    ciz(a, 1);
    if (b != a) ciz(b, f);
  }

  static const _yuk = 140.0;

  void _rakam(Canvas canvas, double gir) {
    final st = yazi(187, k: 850, g: 64, sat: 1);
    final kucuk = yazi(138, k: 850, g: 64, sat: 1);
    final v = d.deger;
    // Makara yalnız rakamların hepsi sayıyken döner (cm). İnç yazımında
    // değer adım adım değişir.
    final metin = yaz(v);
    final ondalik = RegExp(r'^\d+[.,]\d$').hasMatch(metin);
    final TextPainter? duz = ondalik ? null : _tp(metin, st, 'd');
    final genis = duz?.width ?? _genislik(metin);
    final olc = math.min(1.0, 353 / genis);

    canvas.save();
    canvas.translate(18, 98 + (1 - olc) * 30);
    canvas.scale(olc);

    // Her onda birde durak var: arada kısa döner, üstünde oturur.
    final onda = v * 10;
    final taban = onda.floorToDouble();
    final e = yumusak(onda - taban, .35, .65);
    final don = ondalik && e > 0 && e < 1;
    final kutu = Rect.fromLTWH(-12, -26, genis + 24, _yuk + 46);
    if (gir < 1) {
      canvas.saveLayer(kutu, Paint()..color = Color.fromRGBO(0, 0, 0, gir));
    } else if (don) {
      canvas.saveLayer(kutu, Paint());
    }

    if (duz != null) duz.paint(canvas, Offset(0, _yuk / 2 - duz.height / 2));
    var x = 0.0;
    final haneler = duz != null ? const <String>[] : metin.split('');
    final sayilar = haneler.where((c) => _sayi(c)).length;
    var sira = 0;
    for (final c in haneler) {
      if (!_sayi(c)) {
        final tp = _tp(c, kucuk, 'k');
        tp.paint(
          canvas,
          Offset(x + (_enC(c) - tp.width) / 2, 88 - tp.height / 2),
        );
        x += _enC(c);
        continue;
      }
      final basamak = sayilar - 1 - sira; // 0 = son hane
      sira++;
      if (don) {
        // Üst hane ancak altındakilerin hepsi 9'dan 0'a geçerken döner.
        final bol = math.pow(10, basamak).toInt();
        final tam = taban.toInt();
        final doner = tam % bol == bol - 1;
        final n0 = tam ~/ bol % 10, n1 = (n0 + 1) % 10;
        final r = doner ? e : 0.0;
        _haneCiz(canvas, '$n0', st, x, -r * _yuk * 1.06);
        if (doner) _haneCiz(canvas, '$n1', st, x, (1 - r) * _yuk * 1.06);
      } else {
        _haneCiz(canvas, c, st, x, 0);
      }
      x += _enC(c);
    }
    if (don) {
      // makaranın üst ve alt kenarı yumuşak kaybolur
      canvas.drawRect(
        kutu,
        Paint()
          ..blendMode = BlendMode.dstIn
          ..shader = const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0x00FFFFFF),
              Colors.white,
              Colors.white,
              Color(0x00FFFFFF),
            ],
            stops: [0, .13, .87, 1],
          ).createShader(kutu),
      );
    }
    if (gir < 1 || don) canvas.restore();
    canvas.restore();
  }

  static bool _sayi(String c) => c.codeUnitAt(0) >= 48 && c.codeUnitAt(0) <= 57;
  static double _enC(String c) => _sayi(c) ? 79 : (c == ' ' ? 20 : 33);
  static double _genislik(String m) =>
      m.split('').fold(0.0, (t, c) => t + _enC(c));

  void _haneCiz(Canvas canvas, String c, TextStyle st, double x, double dy) {
    if (dy.abs() > _yuk + 10) return;
    final tp = _tp(c, st, 'b');
    tp.paint(
      canvas,
      Offset(x + (79 - tp.width) / 2, _yuk / 2 - tp.height / 2 + dy),
    );
  }

  static final _p = Paint();

  /// 52 yüksekliğinde gün cetveli; ortası şu an görülen saat.
  void _cetvel(Canvas canvas, double en) {
    const px = .62;
    final yari = en / 2;
    final kal = gun.kalkis;
    // Çentikler yuvarlak 20 dakikalara oturur.
    final bas = ((d.gd - yari / px) / 20).floor() * 20 - kal % 20;
    for (var m = bas; m <= d.gd + yari / px + 20; m += 20) {
      if (m < 0 || m > 1440) continue;
      final x = (m - d.gd) * px;
      final u = 1 - math.pow(x.abs() / (yari * 1.17), 2).toDouble();
      if (u <= 0) continue;
      final t = (m + kal) % 1440;
      final tam = t % 60 == 0, uc = t % 180 == 0;
      _p.color = Renk.kemik.withValues(
        alpha:
            u *
            (uc
                ? .9
                : tam
                ? .6
                : .32),
      );
      canvas.drawRect(
        Rect.fromLTWH(
          x - .6,
          30,
          1.2,
          uc
              ? 16
              : tam
              ? 11
              : 6,
        ),
        _p,
      );
      if (uc && x.abs() > 44) {
        final tp = _tp(
          saatBasi(t ~/ 60),
          yazi(12.5, k: 600, renk: Renk.kemik.withValues(alpha: .84)),
          's',
        );
        tp.paint(canvas, Offset(x - tp.width / 2, 12));
      }
    }
    _p.color = Renk.mor2;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(-1.5, 28, 3, 24),
        const Radius.circular(1.5),
      ),
      _p,
    );
    final duran = (d.gd - simdi()).abs() < 1;
    final tp = _tp(
      saatGoster(gun.saat(d.gd, yuvarla: duran ? 1 : 5)),
      yazi(14, k: 750),
      'o',
    );
    tp.paint(canvas, Offset(-tp.width / 2, 9));
  }

  @override
  bool shouldRepaint(_SahneBoya e) =>
      e.gun != gun || e.s != s || e.kay != kay || e.yaz != yaz || e.kiz != kiz;
}
