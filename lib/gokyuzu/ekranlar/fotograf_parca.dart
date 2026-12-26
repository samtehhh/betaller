import 'dart:async';
import 'dart:io';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../utils/haptics.dart';
import '../../utils/num_format.dart';
import '../../utils/units.dart';
import '../parcalar.dart';
import '../sahne.dart' show SahneResimleri;
import '../tema.dart';

// Fotoğraflar ve Duruş'un ortak parçaları: resim, sayfa iskeleti, fotoğraf
// alma, geri sayım, tam ekran bakma.

// ── Kayıt okuma ────────────────────────────────────────────────────────

DateTime? kayitGun(Map<String, dynamic> k) =>
    DateTime.tryParse(k['date'] as String? ?? '');

double kayitBoy(Map<String, dynamic> k) =>
    (k['height'] as num?)?.toDouble() ?? 0;

String kayitYol(Map<String, dynamic> k) => k['path'] as String? ?? '';

int gunFarki(DateTime a, DateTime b) =>
    (DateTime(
              b.year,
              b.month,
              b.day,
            ).difference(DateTime(a.year, a.month, a.day)).inHours /
            24)
        .round();

/// "2,8\u00A0cm" / "1.1\u00A0in"
String boyMiktar(UnitPrefs u, double cm, {bool isaretli = false}) =>
    u.formatHeightAmount(cm, signed: isaretli).replaceAll(' ', '\u00A0');

/// Boy, büyük: cm'de sayı ağır, birim küçük; ft-in'de tek parça.
class BoyYazi extends StatelessWidget {
  final UnitPrefs u;
  final double cm;
  final double boy;
  const BoyYazi(this.u, this.cm, {super.key, this.boy = 44});
  @override
  Widget build(BuildContext context) => u.imperialHeight
      ? Text(context.sayi(u.formatHeight(cm)), style: dar(boy), maxLines: 1)
      : Text.rich(
          TextSpan(
            text: cm.fixedL(1),
            style: dar(boy),
            children: [
              TextSpan(
                text: '\u00A0${birimL('cm')}',
                style: yazi(math.max(13, boy * .34), k: 600, sat: 1),
              ),
            ],
          ),
          textDirection: TextDirection.ltr,
          maxLines: 1,
        );
}

// ── Dokular ────────────────────────────────────────────────────────────

/// Boyalı direğin çizimlerde kullanılan dokuları. Bir kez çözülür.
class Dokular {
  Dokular._();
  static ui.Image? ince, yatay;
  static final degisti = ValueNotifier<int>(0);
  static bool _basladi = false;
  static Future<void> yukle() async {
    if (_basladi) return;
    _basladi = true;
    try {
      ince = await SahneResimleri.coz('assets/gokyuzu/direk-ince.webp', 66);
      degisti.value++;
      yatay = await SahneResimleri.coz('assets/gokyuzu/direk-yatay.webp', 1062);
      degisti.value++;
    } catch (_) {
      _basladi = false;
    }
  }
}

/// İnce direği [x] ortasında baştan sona çizer. [kay] dokunun başladığı yer
/// (dp), alt alta gelen parçalar kesintisiz görünsün diye.
void direkCiz(
  Canvas canvas,
  double x,
  double ust,
  double alt, {
  double en = 22,
  double kay = 0,
  bool golge = true,
}) {
  if (golge) {
    final g = Rect.fromLTRB(x - en / 2 - 16, ust, x, alt);
    canvas.drawRect(
      g,
      Paint()
        ..shader = const LinearGradient(
          colors: [Color(0x00000000), Color(0x73000000)],
        ).createShader(g),
    );
  }
  final im = Dokular.ince;
  final hedef = Rect.fromLTRB(x - en / 2, ust, x + en / 2, alt);
  if (im == null) {
    canvas.drawRect(hedef, Paint()..color = Renk.kemik);
    return;
  }
  final o = en / im.width;
  // Boya iki bantta bir tekrarlar; dokunun 200 pikseli bir tur.
  final tur = im.height / 9;
  var y = ust;
  var s = (kay / o) % tur;
  final boya = Paint()..filterQuality = FilterQuality.medium;
  while (y < alt - .01) {
    final kalan = (alt - y) / o;
    final al = math.min(kalan, im.height - s);
    canvas.drawImageRect(
      im,
      Rect.fromLTWH(0, s, im.width.toDouble(), al),
      Rect.fromLTWH(hedef.left, y, en, al * o),
      boya,
    );
    y += al * o;
    s = 0;
  }
}

// ── Fotoğraf ───────────────────────────────────────────────────────────

/// Kayıtlı fotoğraf. Dosya yerinde yoksa sessiz bir yüz.
class FotoResim extends StatelessWidget {
  final String yol;
  final BoxFit sigdir;
  final Alignment hiza;

  /// Çözülecek genişlik, dp.
  final double en;

  /// Sayfada beyaz duvar göz almasın diye ışığı hafifçe kısılır; tam ekranda
  /// fotoğraf olduğu gibi durur.
  final bool ham;

  /// Dosyası kaybolan fotoğrafın yazısı nerede dursun.
  final Alignment yokHiza;
  const FotoResim(
    this.yol, {
    super.key,
    this.sigdir = BoxFit.cover,
    this.hiza = const Alignment(0, -.2),
    this.en = 420,
    this.ham = false,
    this.yokHiza = Alignment.center,
  });

  @override
  Widget build(BuildContext context) {
    final ton = ham ? null : const Color(0xFFE9E2D6);
    final w = (en * MediaQuery.devicePixelRatioOf(context)).round();
    Widget yok(BuildContext c, Object _, StackTrace? _) => ColoredBox(
      color: Renk.yuz2,
      child: LayoutBuilder(
        builder: (c, k) => Align(
          alignment: yokHiza,
          child: k.maxWidth < 130
              ? const Simge(Cizim.kamera, renk: Renk.sonuk)
              : SizedBox(
                  width: 120,
                  child: Text(
                    c.m(
                      'Bu fotoğraf telefonda yok',
                      'This photo is not on the phone',
                    ),
                    textAlign: TextAlign.center,
                    style: ince(14),
                  ),
                ),
        ),
      ),
    );
    if (yol.startsWith('assets/')) {
      return Image.asset(
        yol,
        fit: sigdir,
        alignment: hiza,
        cacheWidth: w,
        color: ton,
        colorBlendMode: BlendMode.modulate,
        gaplessPlayback: true,
        excludeFromSemantics: true,
        frameBuilder: _belir,
        errorBuilder: yok,
      );
    }
    return Image.file(
      File(yol),
      fit: sigdir,
      alignment: hiza,
      cacheWidth: w,
      color: ton,
      colorBlendMode: BlendMode.modulate,
      gaplessPlayback: true,
      excludeFromSemantics: true,
      frameBuilder: _belir,
      errorBuilder: yok,
    );
  }
}

/// Sonradan çözülen fotoğraf birden değil, kısaca belirerek gelir.
Widget _belir(BuildContext c, Widget w, int? kare, bool hazir) => hazir
    ? w
    : AnimatedOpacity(
        opacity: kare == null ? 0 : 1,
        duration: Hareket.kisa,
        child: w,
      );

/// Fotoğrafın üstünde yazı okunsun diye üstte ve altta koyulaşan perde.
class FotoPerde extends StatelessWidget {
  final double altBas;
  final double ust;
  const FotoPerde({super.key, this.altBas = .5, this.ust = .86});
  @override
  Widget build(BuildContext context) => IgnorePointer(
    child: DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Renk.zemin.withValues(alpha: ust),
            Renk.zemin.withValues(alpha: ust * .72),
            Renk.zemin.withValues(alpha: 0),
            Renk.zemin.withValues(alpha: 0),
            Renk.zemin.withValues(alpha: .66),
            Renk.zemin.withValues(alpha: .93),
            Renk.zemin,
          ],
          stops: [
            0,
            .14,
            .31,
            altBas,
            altBas + (1 - altBas) * .46,
            altBas + (1 - altBas) * .8,
            1,
          ],
        ),
      ),
      // Tablette görselin iki yanı zemine karışır, kesik kutu gibi durmaz.
      child: MediaQuery.sizeOf(context).width <= Olcu.enGenis + 1
          ? const SizedBox.expand()
          : const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Renk.zemin,
                    Color(0x000F131A),
                    Color(0x000F131A),
                    Renk.zemin,
                  ],
                  stops: [0, .24, .76, 1],
                ),
              ),
              child: SizedBox.expand(),
            ),
    ),
  );
}

// ── Sayfa iskeleti ─────────────────────────────────────────────────────

/// Üstü baştan başa görsel olan sayfa. Görsel yukarı kayınca adın durduğu
/// ince şerit belirir.
class FotoSayfa extends StatefulWidget {
  final String ad;
  final double kahramanYuk;
  final Widget kahraman;
  final List<Widget> dilimler;
  final Widget? sag;
  final Widget? dip;
  const FotoSayfa({
    super.key,
    required this.ad,
    required this.kahramanYuk,
    required this.kahraman,
    required this.dilimler,
    this.sag,
    this.dip,
  });

  static double yukseklik(BuildContext c) {
    final s = MediaQuery.sizeOf(c);
    return math
        .min(math.min(s.width, Olcu.enGenis) * 1.24, s.height * .6)
        .floorToDouble();
  }

  @override
  State<FotoSayfa> createState() => _FotoSayfaState();
}

class _FotoSayfaState extends State<FotoSayfa> {
  final _k = ScrollController();
  final _y = ValueNotifier<double>(0);

  @override
  void initState() {
    super.initState();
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
    final pay = MediaQuery.viewPaddingOf(context);
    final h = widget.kahramanYuk;
    return Scaffold(
      backgroundColor: Renk.zemin,
      body: Stack(
        children: [
          Positioned.fill(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: Olcu.enGenis),
                child: CustomScrollView(
                  controller: _k,
                  slivers: [
                    SliverToBoxAdapter(
                      child: SizedBox(height: h, child: widget.kahraman),
                    ),
                    ...widget.dilimler,
                    SliverToBoxAdapter(
                      child: SizedBox(
                        height: 28 + pay.bottom + (widget.dip != null ? 84 : 0),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            top: 0,
            child: IgnorePointer(
              child: ValueListenableBuilder<double>(
                valueListenable: _y,
                builder: (_, v, _) {
                  // Fotoğraf ne kadar açık renk olursa olsun ad okunur;
                  // görsel bitince şerit bütünüyle kapanır.
                  final a = yumusak(v, h - pay.top - 190, h - pay.top - 90);
                  double k(double en) => en + (1 - en) * a;
                  return Container(
                    height: pay.top + 104 - 40 * a,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Renk.zemin.withValues(alpha: k(.84)),
                          Renk.zemin.withValues(alpha: k(.6)),
                          Renk.zemin.withValues(alpha: 0),
                        ],
                        stops: [0, .56 + .28 * a, 1],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          Positioned(
            left: 12,
            right: 12,
            top: pay.top + 4,
            child: Row(
              children: [
                YuvarlakDugme(
                  Cizim.geri,
                  etiket: context.m('Geri', 'Back'),
                  dokun: () => Navigator.maybePop(context),
                ),
                const SizedBox(width: 11),
                Expanded(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: AlignmentDirectional.centerStart,
                    child: Text(
                      context.sayi(widget.ad),
                      style: baslik(21),
                      maxLines: 1,
                    ),
                  ),
                ),
                if (widget.sag != null) ...[
                  const SizedBox(width: 10),
                  widget.sag!,
                ],
              ],
            ),
          ),
          if (widget.dip != null)
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: DipAlan(child: widget.dip!),
            ),
        ],
      ),
    );
  }
}

// ── Fotoğraf alma ──────────────────────────────────────────────────────

/// Kamerayı ya da galeriyi açar, seçilen dosyanın yolunu verir. Denemeler
/// yerine başka bir işlev koyar.
Future<String?> Function(ImageSource kaynak) fotoAlici = _kameradanAl;

Future<String?> _kameradanAl(ImageSource k) async =>
    (await ImagePicker().pickImage(
      source: k,
      maxWidth: 1080,
      imageQuality: 85,
      requestFullMetadata: false,
    ))?.path;

/// Geri sayım (yalnız kamera), çekim ve `Documents/<klasor>/` içine kopya.
/// Vazgeçilirse ya da izin yoksa null.
Future<String?> fotografAl(
  BuildContext context,
  ImageSource kaynak, {
  required String klasor,
  required String ek,
}) async {
  if (kaynak == ImageSource.camera && !await geriSay(context)) return null;
  String? gecici;
  try {
    gecici = await fotoAlici(kaynak);
  } on PlatformException {
    if (context.mounted) await _izinYok(context, kaynak);
    return null;
  }
  if (gecici == null) return null;
  final belge = await getApplicationDocumentsDirectory();
  final d = Directory('${belge.path}/$klasor');
  if (!d.existsSync()) d.createSync(recursive: true);
  final yol = '${d.path}/${ek}_${DateTime.now().millisecondsSinceEpoch}.jpg';
  File(gecici).copySync(yol);
  return yol;
}

/// Kaydedilmeyen fotoğraf telefonda kalmasın.
void fotografAt(String? yol) {
  if (yol == null) return;
  try {
    File(yol).deleteSync();
  } catch (_) {}
}

Future<void> _izinYok(BuildContext context, ImageSource k) => yaprakAc<void>(
  context,
  baslikYazi: k == ImageSource.camera
      ? context.m('Kameraya izin yok', 'No camera access')
      : context.m('Fotoğraflara izin yok', 'No photo access'),
  altYazi: k == ImageSource.camera
      ? context.m(
          'Telefonun ayarlarında BeTaller\'ı bul, kamera iznini aç. İstersen galeriden de seçebilirsin.',
          'Open your phone settings, find BeTaller and turn on the camera. You can also choose from your gallery.',
        )
      : context.m(
          'Telefonun ayarlarında BeTaller\'ı bul, fotoğraf iznini aç.',
          'Open your phone settings, find BeTaller and turn on photos.',
        ),
  yap: (c) => Platform.isIOS
      ? AnaDugme(
          c.m('Ayarları aç', 'Open settings'),
          dokun: () {
            Navigator.pop(c);
            launchUrl(Uri.parse('app-settings:'));
          },
        )
      : AnaDugme(c.m('Anladım', 'Got it'), dokun: () => Navigator.pop(c)),
);

/// Kameradan önce üç saniye: telefonu yerine koymaya zaman.
Future<bool> geriSay(BuildContext context) async =>
    await Navigator.of(context).push<bool>(
      PageRouteBuilder(
        opaque: false,
        transitionDuration: Hareket.kisa,
        reverseTransitionDuration: Hareket.kisa,
        pageBuilder: (_, _, _) => const _GeriSayim(),
        transitionsBuilder: (_, a, _, c) =>
            FadeTransition(opacity: a, child: c),
      ),
    ) ??
    false;

class _GeriSayim extends StatefulWidget {
  const _GeriSayim();
  @override
  State<_GeriSayim> createState() => _GeriSayimState();
}

class _GeriSayimState extends State<_GeriSayim> {
  int _n = 3;
  late final Timer _t;

  @override
  void initState() {
    super.initState();
    Haptics.select();
    _t = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted) return;
      if (_n <= 1) {
        t.cancel();
        Navigator.of(context).pop(true);
      } else {
        Haptics.select();
        setState(() => _n--);
      }
    });
  }

  @override
  void dispose() {
    _t.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Material(
    color: const Color(0xF70B0E13),
    child: SafeArea(
      child: Column(
        children: [
          const Spacer(flex: 3),
          AnimatedSwitcher(
            duration: Hareket.kisa,
            switchInCurve: Hareket.agir,
            transitionBuilder: (c, a) => FadeTransition(
              opacity: a,
              child: SlideTransition(
                position: Tween(
                  begin: const Offset(0, .12),
                  end: Offset.zero,
                ).animate(a),
                child: c,
              ),
            ),
            child: Text(
              '$_n',
              key: ValueKey(_n),
              style: dar(260, sat: .9),
              textScaler: TextScaler.noScaling,
            ),
          ),
          const SizedBox(height: 14),
          Text(
            context.m('Telefonu yerine koy', 'Set the phone in place'),
            style: yazi(18, k: 600),
          ),
          const Spacer(flex: 4),
          VazgecDugmesi(
            yazi_: context.m('Vazgeç', 'Cancel'),
            dokun: () {
              _t.cancel();
              Navigator.of(context).pop(false);
            },
          ),
          const SizedBox(height: 16),
        ],
      ),
    ),
  );
}

// ── Tam ekran bakma ────────────────────────────────────────────────────

class BuyukKare {
  final String yol;
  final Widget ust;
  final String alt;

  /// Onayı kendi sorar; silindiyse true döner ve sayfa kapanır.
  final Future<bool> Function(BuildContext context)? sil;
  const BuyukKare({
    required this.yol,
    required this.ust,
    required this.alt,
    this.sil,
  });
}

/// Fotoğraf tam ekran: iki parmakla büyür, yana kayınca ötekine geçer,
/// dokununca kapanır.
class BuyukBak extends StatefulWidget {
  final List<BuyukKare> kareler;
  final int bas;
  const BuyukBak({super.key, required this.kareler, this.bas = 0});
  @override
  State<BuyukBak> createState() => _BuyukBakState();
}

class _BuyukBakState extends State<BuyukBak> {
  late final _s = PageController(initialPage: widget.bas);
  late int _i = widget.bas;
  bool _buyuk = false;

  @override
  void dispose() {
    _s.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final pay = MediaQuery.viewPaddingOf(context);
    final k = widget.kareler[_i];
    return Scaffold(
      backgroundColor: const Color(0xFF07090D),
      body: Stack(
        children: [
          PageView.builder(
            controller: _s,
            physics: _buyuk
                ? const NeverScrollableScrollPhysics()
                : const PageScrollPhysics(),
            itemCount: widget.kareler.length,
            onPageChanged: (i) => setState(() => _i = i),
            itemBuilder: (_, i) => _Yakinlas(
              yol: widget.kareler[i].yol,
              degisti: (b) {
                if (b != _buyuk) setState(() => _buyuk = b);
              },
              dokun: () => Navigator.maybePop(context),
            ),
          ),
          Positioned(
            left: 12,
            right: 12,
            top: pay.top + 4,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                YuvarlakDugme(
                  Cizim.kapat,
                  etiket: context.m('Kapat', 'Close'),
                  dokun: () => Navigator.maybePop(context),
                ),
                if (k.sil != null)
                  YuvarlakDugme(
                    Cizim.cop,
                    etiket: context.m('Sil', 'Delete'),
                    dokun: () async {
                      final oldu = await k.sil!(context);
                      if (oldu && context.mounted) Navigator.pop(context);
                    },
                  ),
              ],
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: IgnorePointer(
              child: AnimatedOpacity(
                opacity: _buyuk ? 0 : 1,
                duration: Hareket.kisa,
                child: Container(
                  padding: EdgeInsets.fromLTRB(20, 60, 20, pay.bottom + 20),
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Color(0x0007090D),
                        Color(0xB307090D),
                        Color(0xF507090D),
                      ],
                      stops: [0, .45, 1],
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      k.ust,
                      const SizedBox(height: 6),
                      Text(
                        context.sayi(k.alt),
                        style: yazi(16, k: 560, sat: 1.3),
                      ),
                    ],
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

class _Yakinlas extends StatefulWidget {
  final String yol;
  final ValueChanged<bool> degisti;
  final VoidCallback dokun;
  const _Yakinlas({
    required this.yol,
    required this.degisti,
    required this.dokun,
  });
  @override
  State<_Yakinlas> createState() => _YakinlasState();
}

class _YakinlasState extends State<_Yakinlas> {
  final _d = TransformationController();
  @override
  void dispose() {
    _d.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => GestureDetector(
    behavior: HitTestBehavior.opaque,
    onTap: widget.dokun,
    onDoubleTapDown: (t) {
      final acik = _d.value.getMaxScaleOnAxis() > 1.05;
      final p = t.localPosition;
      _d.value = acik
          ? Matrix4.identity()
          : (Matrix4.identity()
              ..translateByDouble(-p.dx * 1.4, -p.dy * 1.4, 0, 1)
              ..scaleByDouble(2.4, 2.4, 1, 1));
      widget.degisti(!acik);
    },
    onDoubleTap: () {},
    child: InteractiveViewer(
      transformationController: _d,
      minScale: 1,
      maxScale: 5,
      onInteractionEnd: (_) =>
          widget.degisti(_d.value.getMaxScaleOnAxis() > 1.05),
      child: SizedBox.expand(
        child: Stack(
          fit: StackFit.expand,
          children: [
            // Küçük kopya hemen görünür, keskini çözülünce üstüne gelir.
            for (final en in const [420.0, 800.0])
              FotoResim(
                widget.yol,
                sigdir: BoxFit.contain,
                hiza: Alignment.center,
                en: en,
                ham: true,
              ),
          ],
        ),
      ),
    ),
  );
}

// ── Göğün önünde duran kişi ────────────────────────────────────────────

/// Beyaz fonda çekilmiş kişiyi sabah göğünün üstüne oturtur: beyaz göğe
/// karışır, kişi olduğu gibi kalır.
class GokteKisi extends StatefulWidget {
  /// Başın üstünde kalan boşluk.
  final double ust;
  final String kisi;
  const GokteKisi({
    super.key,
    this.ust = 60,
    this.kisi = 'assets/demo/posture_after.png',
  });
  @override
  State<GokteKisi> createState() => _GokteKisiState();
}

class _GokteKisiState extends State<GokteKisi> {
  ui.Image? _gok, _kisi;

  @override
  void initState() {
    super.initState();
    _yukle();
  }

  Future<void> _yukle() async {
    try {
      final r = await Future.wait([
        SahneResimleri.coz('assets/gokyuzu/levha-sabah.webp', 700),
        SahneResimleri.coz(widget.kisi, 507),
      ]);
      if (!mounted) {
        for (final i in r) {
          i.dispose();
        }
        return;
      }
      setState(() {
        _gok = r[0];
        _kisi = r[1];
      });
    } catch (_) {}
  }

  @override
  void dispose() {
    _gok?.dispose();
    _kisi?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => RepaintBoundary(
    child: CustomPaint(
      painter: _GokteKisiBoya(_gok, _kisi, widget.ust),
      child: const SizedBox.expand(),
    ),
  );
}

class _GokteKisiBoya extends CustomPainter {
  final ui.Image? gok, kisi;
  final double ust;
  const _GokteKisiBoya(this.gok, this.kisi, this.ust);

  @override
  void paint(Canvas canvas, Size s) {
    canvas.clipRect(Offset.zero & s);
    canvas.drawRect(Offset.zero & s, Paint()..color = const Color(0xFF274C73));
    final g = gok, k = kisi;
    if (g != null) {
      final o = math.max(s.width / g.width, s.height / g.height);
      final w = s.width / o, h = s.height / o;
      canvas.drawImageRect(
        g,
        Rect.fromLTWH((g.width - w) / 2, (g.height - h) * .72, w, h),
        Offset.zero & s,
        Paint()..filterQuality = FilterQuality.medium,
      );
    }
    if (k != null) {
      // Başın üstündeki boşluk resmin yüzde yedisi; kişi [ust]'ten başlar.
      final o = math.max(
        (s.height - ust) / (k.height * .93),
        s.width / k.width,
      );
      canvas.drawImageRect(
        k,
        Offset.zero & Size(k.width.toDouble(), k.height.toDouble()),
        Rect.fromLTWH(
          s.width / 2 - k.width * o * .47,
          ust - k.height * o * .07,
          k.width * o,
          k.height * o,
        ),
        Paint()
          ..blendMode = BlendMode.multiply
          ..filterQuality = FilterQuality.medium,
      );
    }
  }

  @override
  bool shouldRepaint(_GokteKisiBoya e) =>
      e.gok != gok || e.kisi != kisi || e.ust != ust;
}
