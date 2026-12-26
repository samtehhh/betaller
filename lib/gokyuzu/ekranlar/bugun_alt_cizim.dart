import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import '../../providers/app_provider.dart';
import '../depo.dart';
import '../gun.dart';
import '../olcek.dart';
import '../sahne.dart';
import '../tema.dart';

// Bugün'ün altı, puan, seri ve kutlama ekranlarının ortak çizim gereçleri:
// boyalı direk, canlanma, yazı ve gün modeli.

/// Direğin çözülmüş boya resimleri; uygulama boyunca bir kez yüklenir.
class BoyaResim {
  BoyaResim._();
  static ui.Image? boya, golge, parla, yatay;
  static final degisti = ValueNotifier<int>(0);
  static bool _basladi = false;

  static void yukle() {
    if (_basladi) return;
    _basladi = true;
    Future<void> biri(String ad, int en, void Function(ui.Image) yaz) async {
      try {
        yaz(await SahneResimleri.coz('assets/gokyuzu/$ad', en));
        degisti.value++;
      } catch (e) {
        _basladi = false;
        debugPrint('Direk resmi açılmadı: $e');
      }
    }

    biri('direk-boya.webp', 372, (r) => boya = r);
    biri('direk-golge.png', 372, (r) => golge = r);
    biri('direk-parla.png', 372, (r) => parla = r);
    biri('direk-yatay.webp', 1062, (r) => yatay = r);
  }
}

final _orta = Paint()..filterQuality = FilterQuality.medium;

Rect resimKutu(ui.Image i) =>
    Rect.fromLTWH(0, 0, i.width.toDouble(), i.height.toDouble());

/// Dik direk parçası. [ust] kutunun üst kenarındaki değer, [px] bir birimin
/// boyu, [bant] bir boya bandının kaç birim olduğu. Tabanı çift olan bant mavi.
void direkCiz(Canvas c, Rect r, double ust, double px, {double bant = 1}) {
  final b = BoyaResim.boya;
  if (r.height <= 0) return;
  c.save();
  c.clipRect(r);
  if (b == null) {
    c.drawRect(r, Paint()..color = const Color(0xFF1E57B0));
  } else {
    final bh = px * bant;
    final n = (ust / bant).ceil();
    final u = ((n + 5) ~/ 6) * 6 + 1;
    final h = bh * 6;
    for (var y = r.top - (u * bant - ust) * px; y < r.bottom; y += h) {
      if (y + h > r.top) {
        c.drawImageRect(
          b,
          resimKutu(b),
          Rect.fromLTWH(r.left, y, r.width, h + .4),
          _orta,
        );
      }
    }
  }
  direkIsik(c, r);
  c.restore();
}

/// Direğin silindir gibi durmasını sağlayan kenar gölgesi ve parlama.
void direkIsik(Canvas c, Rect r) {
  for (final i in [BoyaResim.golge, BoyaResim.parla]) {
    if (i != null) c.drawImageRect(i, resimKutu(i), r, _orta);
  }
}

/// Boyanmamış çelik: direğin henüz boyanmamış yeri.
void celikCiz(Canvas c, Rect r, {bool yatay = false}) {
  if (r.isEmpty) return;
  c.drawRect(
    r,
    Paint()
      ..shader = LinearGradient(
        begin: yatay ? Alignment.bottomCenter : Alignment.centerLeft,
        end: yatay ? Alignment.topCenter : Alignment.centerRight,
        colors: const [
          Color(0xFF12161D),
          Color(0xFF2B3340),
          Color(0xFF414B5A),
          Color(0xFF2E3643),
        ],
        stops: const [0, .45, .78, 1],
      ).createShader(r),
  );
}

/// Yatay direk: [n] eşit bölmenin ilk [dolu] kadarı boyalı (kesirli olabilir).
void yatayDirek(Canvas c, Rect r, int n, double dolu) {
  final rr = RRect.fromRectAndRadius(r, const Radius.circular(3));
  c.save();
  c.clipRRect(rr);
  celikCiz(c, r, yatay: true);
  final im = BoyaResim.yatay;
  final en = r.width / math.max(1, n);
  if (dolu > 0) {
    c.save();
    c.clipRect(Rect.fromLTWH(r.left, r.top, en * dolu, r.height));
    for (var i = 0; i < dolu; i++) {
      final d = Rect.fromLTWH(r.left + i * en, r.top, en + .4, r.height);
      if (im == null) {
        c.drawRect(
          d,
          Paint()..color = i.isEven ? const Color(0xFF1E57B0) : Renk.kemik,
        );
      } else {
        final b = im.width / 6;
        c.drawImageRect(
          im,
          Rect.fromLTWH(b * (i % 6) + 1, 0, b - 2, im.height.toDouble()),
          d,
          _orta,
        );
      }
    }
    c.restore();
  }
  final p = Paint()..color = const Color(0x66080A0F);
  for (var i = 1; i < n; i++) {
    c.drawRect(Rect.fromLTWH(r.left + i * en - .75, r.top, 1.5, r.height), p);
  }
  c.restore();
}

/// Tuvale yazı. [hiza] 0 sol, 1 orta, 2 sağ; [taban] yazının taban çizgisi.
/// Yazının kapladığı kutuyu döndürür.
Rect tuvalYaz(
  Canvas c,
  String s,
  double x,
  double taban,
  TextStyle st, {
  int hiza = 0,
  double? enCok,
}) {
  final tp = TextPainter(
    text: TextSpan(text: s, style: st),
    textDirection: yaziYonu(s),
    maxLines: 1,
    ellipsis: enCok == null ? null : '…',
  )..layout(maxWidth: enCok ?? double.infinity);
  final y = taban - tp.computeDistanceToActualBaseline(TextBaseline.alphabetic);
  final o = Offset(x - tp.width * hiza / 2, y);
  tp.paint(c, o);
  final r = o & tp.size;
  tp.dispose();
  return r;
}

/// Etiketleri en az [ara] aralıkla dizer; sıraları değişmez. [y] yukarıdan
/// aşağı değerler; sonuç [ust]..[alt] arasında kalır.
List<double> aralikla(List<double> y, double ara, double ust, double alt) {
  final n = y.length;
  final sira = List.generate(n, (i) => i)
    ..sort((a, b) => y[a] != y[b] ? y[a].compareTo(y[b]) : b.compareTo(a));
  final o = [for (final i in sira) y[i].clamp(ust, alt)];
  for (var i = 1; i < n; i++) {
    if (o[i] - o[i - 1] < ara) o[i] = o[i - 1] + ara;
  }
  if (n > 0 && o.last > alt) {
    o[n - 1] = alt;
    for (var i = n - 2; i >= 0; i--) {
      if (o[i + 1] - o[i] < ara) o[i] = o[i + 1] - ara;
    }
  }
  final s = List<double>.filled(n, 0);
  for (var i = 0; i < n; i++) {
    s[sira[i]] = o[i];
  }
  return s;
}

/// Çocuğu ekrana girince bir kez canlandırır.
class Canlan extends StatefulWidget {
  final Widget Function(BuildContext context, Animation<double> a) yap;
  final Duration sure;
  final Curve egri;
  const Canlan({
    super.key,
    required this.yap,
    this.sure = const Duration(milliseconds: 900),
    this.egri = Hareket.agir,
  });
  @override
  State<Canlan> createState() => _CanlanState();
}

class _CanlanState extends State<Canlan> with SingleTickerProviderStateMixin {
  late final _c = AnimationController(vsync: this, duration: widget.sure);
  late final _e = CurvedAnimation(parent: _c, curve: widget.egri);
  ScrollPosition? _k;
  bool _oynadi = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_oynadi) return;
    if (MediaQuery.disableAnimationsOf(context)) {
      _oynadi = true;
      _c.value = 1;
      return;
    }
    _k?.removeListener(_sonra);
    _k = Scrollable.maybeOf(context)?.position;
    _k?.addListener(_sonra);
    WidgetsBinding.instance.addPostFrameCallback((_) => _bak());
  }

  bool _bekliyor = false;

  /// Kaydırma bildirimi yerleşimden önce gelir; yer kareden sonra ölçülür.
  void _sonra() {
    if (_bekliyor || _oynadi) return;
    _bekliyor = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _bekliyor = false;
      _bak();
    });
  }

  void _bak() {
    if (_oynadi || !mounted) return;
    final b = context.findRenderObject();
    if (b is! RenderBox || !b.attached || !b.hasSize) return;
    final y = ekranYeri(b, Offset(0, math.min(b.size.height * .4, 120))).dy;
    if (y > MediaQuery.sizeOf(context).height * .94) return;
    _oynadi = true;
    _k?.removeListener(_sonra);
    _k = null;
    _c.forward();
  }

  @override
  void dispose() {
    _k?.removeListener(_sonra);
    _e.dispose();
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.yap(context, _e);
}

// ── Gün modeli ─────────────────────────────────────────────────────────

/// Bugünün [Gun] modeli; Bugün sahnesiyle aynı hesap: akşam ölçülen boy
/// sabaha çevrilir, saat bilinmiyorsa sabah sayılır.
Gun gunOku(AppProvider p) {
  final simdi = DateTime.now();
  final boy = p.latestHeight;
  final son = p.heightRecords.lastOrNull;
  final dk = son == null ? null : Depo.i.olcumSaati(son.date);
  final gun = Gun.icin(p.profile, boy, simdi);
  if (dk == null) return gun;
  final d = ((dk - gun.kalkis) % 1440).toDouble();
  if (d <= 60 || d >= 1200) return gun;
  return Gun.icin(p.profile, boy + (boy - gun.boy(d)), simdi);
}

/// [saat] saatlik uykunun geri getirdiği boy, cm.
double geceKazanci(Gun g, double saat) {
  final uyanik = ((g.yatis - g.kalkis) % 1440).toDouble();
  return g.boy(math.min(1440, uyanik + saat * 60)) - (g.sabah - g.kayip);
}

/// Türkçe iyelik eki: 1'i, 2'si, 6'sı, 10'u.
String iyelikEki(int n) {
  final b = n % 10;
  if (n == 0) return 'ı';
  if (b != 0) {
    return const {
      1: 'i',
      2: 'si',
      3: 'ü',
      4: 'ü',
      5: 'i',
      6: 'sı',
      7: 'si',
      8: 'i',
      9: 'u',
    }[b]!;
  }
  return const {
        10: 'u', 20: 'si', 30: 'u', 40: 'ı', 50: 'si', //
        60: 'ı', 70: 'i', 80: 'i', 90: 'ı',
      }[n % 100] ??
      'ü';
}

/// Sayı ile birimi satır sonunda ayrılmasın.
String bagla(String s) => s.replaceAll(' ', '\u00A0');
