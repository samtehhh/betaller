import 'dart:async';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import '../../models/reminder.dart';
import '../../utils/saat.dart';
import '../gun.dart';
import '../parcalar.dart';
import '../sahne.dart';
import '../tema.dart';
import 'bildirim.dart';
import 'bildirim_saat.dart';

/// Ekranın başrolü: 24 saatlik gök, altında saat cetveli, kurulu
/// hatırlatmalar kendi saatlerinde asılı. İşarete dokununca düzenlenir.
class GokCizgisi extends StatefulWidget {
  /// Çizimin saati; denemede başka saatin göğüne bakmak için değiştirilir.
  @visibleForTesting
  static DateTime Function() simdi = DateTime.now;

  final bool acik;
  final ScrollController kaydir;
  final List<Reminder> hatirlatmalar;
  final ValueChanged<Reminder> dokun;
  const GokCizgisi({
    super.key,
    required this.acik,
    required this.kaydir,
    required this.hatirlatmalar,
    required this.dokun,
  });
  @override
  State<GokCizgisi> createState() => _GokCizgisiState();
}

class _GokCizgisiState extends State<GokCizgisi>
    with SingleTickerProviderStateMixin {
  late final _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  );
  Timer? _dk;

  /// Şu anki göğün fotoğrafı ve ona karışan sıradaki.
  ui.Image? _a, _b;
  double _f = 0;

  @override
  void initState() {
    super.initState();
    GunGogu.yukle();
    unawaited(_gokOku());
    _c.forward();
    _dk = Timer.periodic(const Duration(seconds: 30), (_) {
      if (mounted) setState(() {});
    });
  }

  Future<void> _gokOku() async {
    const ad = ['sabah', 'ogle', 'ikindi', 'gece'];
    final n = GokCizgisi.simdi();
    final (a, b, f) = GunGogu.gun(n).gok(n.hour * 60.0 + n.minute);
    try {
      final ia = await SahneResimleri.coz(
        'assets/gokyuzu/gok-${ad[a]}.webp',
        900,
      );
      final ib = f < .01
          ? null
          : await SahneResimleri.coz('assets/gokyuzu/gok-${ad[b]}.webp', 900);
      if (!mounted) {
        ia.dispose();
        ib?.dispose();
        return;
      }
      setState(() {
        _a = ia;
        _b = ib;
        _f = f;
      });
    } catch (e) {
      debugPrint('Gök okunamadı: $e');
    }
  }

  @override
  void dispose() {
    _a?.dispose();
    _b?.dispose();
    _dk?.cancel();
    _c.dispose();
    super.dispose();
  }

  String _alt(BuildContext context) {
    if (!widget.acik) {
      return context.m('Bildirimler kapalı', 'Notifications are off');
    }
    final s = nextReminder(widget.hatirlatmalar);
    if (s == null) {
      return context.m('Kurulu hatırlatma yok', 'No reminders set');
    }
    final ad = hatirlatmaAdi(context, s.reminder);
    final saat = s.reminder.timeLabel;
    final n = DateTime.now();
    final gun = DateTime(
      s.at.year,
      s.at.month,
      s.at.day,
    ).difference(DateTime(n.year, n.month, n.day)).inHours;
    if (gun < 12) {
      return context.m('Sıradaki: $ad, $saat', 'Next: {0}, {1}', [ad, saat]);
    }
    if (gun < 36) {
      return context.m(
        'Sıradaki: $ad, yarın $saat',
        'Next: {0}, tomorrow {1}',
        [ad, saat],
      );
    }
    final g = adKucuk(context, haftaGunu(context, s.at.weekday));
    return context.m('Sıradaki: $ad, $g $saat', 'Next: {0}, {1} {2}', [
      ad,
      g,
      saat,
    ]);
  }

  @override
  Widget build(BuildContext context) {
    final ust = MediaQuery.viewPaddingOf(context).top;
    const cetvel = _serit + 28;
    const alan = 132.0;
    final yuk = ust + 58 + 46 + 7 + 24 + 14 + alan + cetvel;
    final n = GokCizgisi.simdi();
    final dk = n.hour * 60 + n.minute;
    return SizedBox(
      height: yuk,
      child: LayoutBuilder(
        builder: (context, c) {
          final en = c.maxWidth;
          const pay = 24.0;
          double x(int d) => pay + d / 1440 * (en - 2 * pay);
          // Yakın saatler üst üste binmesin: her işaret boş olan ilk sıraya.
          final sira = [...widget.hatirlatmalar]
            ..sort(
              (a, b) =>
                  (a.hour * 60 + a.minute).compareTo(b.hour * 60 + b.minute),
            );
          final sonX = <double>[-99, -99, -99];
          final yer = <(Reminder, double, int)>[];
          for (final r in sira) {
            final px = x(r.hour * 60 + r.minute);
            var k = sonX.indexWhere((s) => px - s >= 43);
            if (k < 0) k = sonX.indexOf(sonX.reduce(math.min));
            sonX[k] = px;
            yer.add((r, px, k));
          }
          final cetY = yuk - cetvel;
          double tagY(int k) => cetY - 42 - 14 - k * 41.0;
          return Stack(
            children: [
              Positioned.fill(
                child: ClipRect(
                  child: ListenableBuilder(
                    listenable: widget.kaydir,
                    builder: (_, resim) => Transform.translate(
                      offset: Offset(
                        0,
                        widget.kaydir.hasClients
                            ? widget.kaydir.offset.clamp(0.0, 260.0) * .35
                            : 0,
                      ),
                      child: resim,
                    ),
                    child: RepaintBoundary(
                      child: CustomPaint(painter: _GokBoya(_a, _b, _f)),
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                height: cetvel + alan,
                child: RepaintBoundary(
                  child: CustomPaint(
                    painter: _CetvelBoya(
                      gir: _c,
                      dk: dk,
                      pay: pay,
                      cetvel: cetvel,
                      saplar: [
                        for (final (_, px, k) in yer) (px, 14 + k * 41.0),
                      ],
                      acik: widget.acik,
                    ),
                  ),
                ),
              ),
              Positioned(
                left: Olcu.kenar,
                right: Olcu.kenar,
                top: ust + 58,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        context.m('Hatırlatmalar', 'Reminders'),
                        style: dar(46),
                      ),
                    ),
                    const SizedBox(height: 7),
                    Text(
                      context.sayi(_alt(context)),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: yazi(16, k: 600, sat: 1.3),
                    ),
                  ],
                ),
              ),
              for (final (i, (r, px, k)) in yer.indexed)
                Positioned(
                  key: ValueKey(r.id),
                  left: px - 22,
                  top: tagY(k) - 1,
                  width: 44,
                  height: 44,
                  child: FadeTransition(
                    opacity: CurvedAnimation(
                      parent: _c,
                      curve: Interval(
                        .2 + .06 * math.min(i, 8),
                        .6 + .05 * math.min(i, 8),
                      ),
                    ),
                    child: Basilir(
                      dokun: () => widget.dokun(r),
                      etiket: '${hatirlatmaAdi(context, r)} ${r.timeLabel}',
                      child: Center(
                        child: CustomPaint(
                          painter: YuzeyBoya(
                            renkler: widget.acik
                                ? const [Color(0xFFFBF6EC), Color(0xFFE3D9C6)]
                                : const [Color(0xFF39424F), Color(0xFF2C3440)],
                            duraklar: null,
                            kose: 11,
                            isik: widget.acik ? .9 : .2,
                            golge: .45,
                            altKoyu: .2,
                          ),
                          child: SizedBox.square(
                            dimension: 36,
                            child: Center(
                              child: Simge(
                                hatirlatmaSimgesi(r.category),
                                boy: 20,
                                kalin: 2.1,
                                renk: widget.acik ? Renk.murekkep : Renk.ikinci,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

/// 24 saatlik şeridin yüksekliği.
const _serit = 50.0;

/// Şu anın göğü: Bugün'dekiyle aynı fotoğraflar, yalnız gök kısmı.
class _GokBoya extends CustomPainter {
  final ui.Image? a, b;
  final double f;
  const _GokBoya(this.a, this.b, this.f);

  @override
  void paint(Canvas canvas, Size s) {
    final alan = Offset.zero & s;
    canvas.drawRect(alan, Paint()..color = const Color(0xFF16223B));
    for (final (im, o) in [(a, 1.0), (b, f)]) {
      if (im == null) continue;
      final h = im.height * .5;
      final w = math.min(im.width.toDouble(), h * s.width / s.height);
      canvas.drawImageRect(
        im,
        Rect.fromLTWH((im.width - w) / 2, im.height * .02, w, h),
        alan,
        Paint()
          ..filterQuality = FilterQuality.medium
          ..color = Color.fromRGBO(0, 0, 0, o),
      );
    }
    canvas.drawRect(
      alan,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0x660F131A), Color(0x330F131A), //
            Color(0x260F131A), Color(0x8C0F131A),
          ],
          stops: [0, .35, .55, .85],
        ).createShader(alan),
    );
  }

  @override
  bool shouldRepaint(_GokBoya e) => e.a != a || e.b != b || e.f != f;
}

class _CetvelBoya extends CustomPainter {
  final Animation<double> gir;
  final int dk;
  final double pay, cetvel;

  /// (x, sapın boyu)
  final List<(double, double)> saplar;
  final bool acik;
  _CetvelBoya({
    required this.gir,
    required this.dk,
    required this.pay,
    required this.cetvel,
    required this.saplar,
    required this.acik,
  }) : super(repaint: Listenable.merge([gir, GunGogu.degisti]));
  final _g = GunGogu.gun();

  /// Günün tamamı, saatleri cetvelle aynı yerde; kenar payları gece.
  void _gun(Canvas canvas, Size s, double y0) {
    final alt = Rect.fromLTRB(0, y0, s.width, s.height);
    canvas.drawRect(
      Rect.fromLTRB(-20, y0 - 5, s.width + 20, y0 + 14),
      Paint()
        ..color = const Color(0x8C000000)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 9),
    );
    canvas.drawRect(alt, Paint()..color = Renk.zemin);
    final r = Rect.fromLTWH(pay, y0, s.width - 2 * pay, _serit);
    final im = GunGogu.resim;
    canvas.drawRect(
      Rect.fromLTWH(0, y0, s.width, _serit),
      Paint()..color = GunGogu.renk(0, _g),
    );
    if (im != null) {
      final p = Paint()..filterQuality = FilterQuality.medium;
      final w = im.width.toDouble(), h = im.height.toDouble();
      final o = pay / r.width * w;
      canvas
        ..drawImageRect(
          im,
          Rect.fromLTWH(w - o, 0, o, h),
          Rect.fromLTWH(0, y0, pay + .5, _serit),
          p,
        )
        ..drawImageRect(
          im,
          Rect.fromLTWH(0, 0, o, h),
          Rect.fromLTWH(r.right - .5, y0, pay + .5, _serit),
          p,
        )
        ..drawImageRect(im, Rect.fromLTWH(0, 0, w, h), r, p);
    }
    canvas.drawRect(
      Rect.fromLTWH(0, y0, s.width, 1),
      Paint()..color = Renk.kemik.withValues(alpha: .3),
    );
  }

  @override
  void paint(Canvas canvas, Size s) {
    final y0 = s.height - cetvel;
    _gun(canvas, s, y0);
    double x(num d) => pay + d / 1440 * (s.width - 2 * pay);
    final g = Hareket.agir.transform((gir.value / .7).clamp(0.0, 1.0));
    final p = Paint();
    // Her çentik yarım saat; uzunlar altı saatte bir.
    for (var d = 0; d <= 1440; d += 30) {
      final buyuk = d % 360 == 0, saat = d % 60 == 0;
      final h =
          (buyuk
              ? 18.0
              : saat
              ? 11.0
              : 6.0) *
          g;
      p.color = Renk.kemik.withValues(
        alpha: buyuk
            ? 1
            : saat
            ? .7
            : .4,
      );
      canvas.drawRect(Rect.fromLTWH(x(d) - .75, y0, 1.5, h), p);
    }
    final nx = x(dk);
    for (final d in const [0, 360, 720, 1080, 1440]) {
      final yakin = (x(d) - nx).abs();
      if (yakin < 38) continue;
      _yaz(
        canvas,
        saatBasi(d % 1440 ~/ 60),
        x(d),
        y0 + _serit + 8,
        Renk.kemik.withValues(alpha: .85),
        600,
      );
    }
    for (final (px, h) in saplar) {
      canvas.drawRect(
        Rect.fromLTWH(px - 1, y0 - h * g, 2, h * g),
        p..color = Renk.kemik.withValues(alpha: acik ? .95 : .35),
      );
    }
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(nx - 2, y0 - 6, 4, _serit + 6),
        const Radius.circular(2),
      ),
      Paint()..color = Renk.mor2,
    );
    _yaz(
      canvas,
      saatGoster(dk),
      nx.clamp(22.0, s.width - 22),
      y0 + _serit + 8,
      Renk.kemik,
      800,
    );
  }

  static void _yaz(Canvas c, String s, double x, double y, Color r, double k) {
    final t = TextPainter(
      text: TextSpan(
        text: s,
        style: yazi(13.5, k: k, renk: r, sat: 1.1),
      ),
      textDirection: yaziYonu(s),
    )..layout();
    t.paint(c, Offset(x - t.width / 2, y));
    t.dispose();
  }

  @override
  bool shouldRepaint(_CetvelBoya e) =>
      e.dk != dk ||
      e.acik != acik ||
      e.saplar.length != saplar.length ||
      !_ayni(e.saplar, saplar);

  static bool _ayni(List<(double, double)> a, List<(double, double)> b) {
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }
}

/// Kaydırınca durum çubuğunun altını kapatan ince başlık.
class UstPerde extends StatelessWidget {
  final ScrollController kaydir;
  final String ad;
  const UstPerde({super.key, required this.kaydir, required this.ad});

  @override
  Widget build(BuildContext context) {
    final ust = MediaQuery.viewPaddingOf(context).top;
    return Positioned(
      left: 0,
      right: 0,
      top: 0,
      height: ust + 62,
      child: IgnorePointer(
        child: ListenableBuilder(
          listenable: kaydir,
          builder: (_, _) {
            final v = kaydir.hasClients ? kaydir.offset : 0.0;
            final g = yumusak(v, 6, 70), a = yumusak(v, 80, 125);
            return DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Renk.zemin.withValues(alpha: g),
                    Renk.zemin.withValues(alpha: g),
                    Renk.zemin.withValues(alpha: 0),
                  ],
                  stops: const [0, .84, 1],
                ),
              ),
              child: Padding(
                padding: EdgeInsets.fromLTRB(68, ust + 4, 68, 14),
                child: Center(
                  child: Text(
                    context.sayi(ad),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: baslik(19, renk: Renk.kemik.withValues(alpha: a)),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
