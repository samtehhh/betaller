import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import '../../providers/app_provider.dart';
import '../../utils/num_format.dart';
import '../../utils/units.dart';
import '../eylem.dart';
import '../sahne.dart';
import '../tema.dart';

/// Rozetin türü: gün üst üste, ölçüm sayısı, uzanan boy, uygulama turu.
enum RozetTuru { tur, seri, olcum, boy }

/// Bir rozetin bugünkü hâli.
class RozetBilgi {
  final String id;
  final RozetTuru tur;
  final int hedef;
  final bool kazanildi;

  /// Hedefin biriminde bugünkü sayı (gün, ölçüm, cm).
  final double deger;

  /// Kazanıldığı gün; kayıtlardan bulunamıyorsa null.
  final DateTime? tarih;

  const RozetBilgi({
    required this.id,
    required this.tur,
    required this.hedef,
    required this.kazanildi,
    required this.deger,
    this.tarih,
  });

  double get oran => (deger / hedef).clamp(0.0, 1.0);
  double get kalan => math.max(0, hedef - deger);
}

String _sonAnahtar = '';
List<RozetBilgi> _sonListe = const [];

/// On altı rozet, veri katmanının sırasıyla. Kazanılma günü ölçümlerden ve
/// tamamlanan günlerin geçmişinden bulunur.
List<RozetBilgi> rozetleriOku(AppProvider p) {
  final k = p.heightRecords;
  final gecmis = p.routineHistory;
  final anahtar =
      '${p.bestStreak}|${p.streak}|${p.journeyProgress}|${k.length}|'
      '${k.isEmpty ? 0 : k.last.height}|${k.isEmpty ? 0 : k.first.height}|'
      '${gecmis.length}|${gunAnahtari(DateTime.now())}';
  if (anahtar == _sonAnahtar) return _sonListe;

  // Üst üste tam günler: hangi gün kaçıncı oldu.
  final seriGunu = <int, DateTime>{};
  if (gecmis.isNotEmpty) {
    final gunler = gecmis.keys.map(DateTime.tryParse).whereType<DateTime>();
    if (gunler.isNotEmpty) {
      var g = gunler.reduce((a, b) => a.isBefore(b) ? a : b);
      final son = DateTime.now();
      var n = 0;
      while (!g.isAfter(son)) {
        n = p.dayCompletionRatio(g) >= .999 ? n + 1 : 0;
        if (n > 0) seriGunu.putIfAbsent(n, () => g);
        g = DateTime(g.year, g.month, g.day + 1);
      }
    }
  }

  final l = <RozetBilgi>[];
  for (final a in p.unlockedAchievements) {
    final v = a['value'] as int;
    final oldu = a['earned'] == true;
    final (tur, deger) = switch (a['type']) {
      'streak' => (RozetTuru.seri, (oldu ? p.bestStreak : p.streak).toDouble()),
      'measures' => (RozetTuru.olcum, k.length.toDouble()),
      'growth' => (RozetTuru.boy, math.max(0.0, p.totalGrowth)),
      _ => (RozetTuru.tur, p.journeyProgress.toDouble()),
    };
    DateTime? t;
    if (oldu) {
      t = switch (tur) {
        RozetTuru.seri => seriGunu[v],
        RozetTuru.olcum =>
          k.length >= v ? DateTime.tryParse(k[v - 1].date) : null,
        RozetTuru.boy => DateTime.tryParse(
          k
                  .where((r) => r.height - k.first.height >= v - .05)
                  .firstOrNull
                  ?.date ??
              '',
        ),
        RozetTuru.tur => null,
      };
    }
    l.add(
      RozetBilgi(
        id: a['id'] as String,
        tur: tur,
        hedef: v,
        kazanildi: oldu,
        deger: deger,
        tarih: t,
      ),
    );
  }
  _sonAnahtar = anahtar;
  return _sonListe = l;
}

/// Kazanılanlar, en yenisi başta (günü bilinmeyen sona).
List<RozetBilgi> sonKazanilanlar(List<RozetBilgi> l) =>
    l.where((r) => r.kazanildi).toList()..sort((a, b) {
      final x = a.tarih, y = b.tarih;
      if (x == null && y == null) return 0;
      if (x == null) return 1;
      if (y == null) return -1;
      return y.compareTo(x);
    });

/// Kazanılmaya en yakın rozet.
RozetBilgi? siradakiRozet(List<RozetBilgi> l) {
  final a = l.where((r) => !r.kazanildi).toList()
    ..sort((a, b) => b.oran.compareTo(a.oran));
  return a.firstOrNull;
}

/// "11 gün kaldı", "3 ölçüm kaldı", "0,2 cm kaldı"
String rozetKalan(BuildContext c, RozetBilgi r) {
  final n = r.kalan.ceil();
  return switch (r.tur) {
    RozetTuru.seri => c.m(
      '$n\u00A0gün kaldı',
      n == 1 ? '1 day to go' : '{0} days to go',
      [n],
    ),
    RozetTuru.olcum => c.m(
      '$n\u00A0ölçüm kaldı',
      n == 1 ? '1 reading to go' : '{0} readings to go',
      [n],
    ),
    RozetTuru.boy => () {
      final s = UnitPrefs.current
          .formatHeightAmount(math.max(.1, r.kalan))
          .replaceAll(' ', '\u00A0');
      return c.m('$s kaldı', '{0} to go', [s]);
    }(),
    RozetTuru.tur => c.m('Turu bitir', 'Finish the tour'),
  };
}

/// Direğin gerçek boyası: levhalar aynı fotoğraftan kesilir.
class LevhaDoku {
  LevhaDoku._();
  static ui.Image? boya;
  static final degisti = ValueNotifier<int>(0);
  static bool _istendi = false;

  static Future<void> yukle() async {
    if (_istendi) return;
    _istendi = true;
    try {
      boya = await SahneResimleri.coz('assets/gokyuzu/direk-boya.webp', 372);
      degisti.value++;
    } catch (_) {
      _istendi = false;
    }
  }
}

/// Emaye levha. Kazanılan boyalı, kazanılmayan çıplak çelik; ikisinde de
/// işaretler gerçek sayıyı taşır (7 günlük levhada 7 çentik).
class RozetLevha extends StatefulWidget {
  final RozetBilgi r;
  final double boy;
  const RozetLevha(this.r, {super.key, this.boy = 84});
  @override
  State<RozetLevha> createState() => _RozetLevhaState();
}

class _RozetLevhaState extends State<RozetLevha> {
  @override
  void initState() {
    super.initState();
    LevhaDoku.yukle();
  }

  @override
  Widget build(BuildContext context) => RepaintBoundary(
    child: SizedBox.square(
      dimension: widget.boy,
      child: CustomPaint(
        painter: _LevhaBoya(
          widget.r,
          UnitPrefs.current.imperialHeight,
          LevhaDoku.degisti,
        ),
      ),
    ),
  );
}

class _LevhaBoya extends CustomPainter {
  final RozetBilgi r;
  final bool inc;
  _LevhaBoya(this.r, this.inc, Listenable? l) : super(repaint: l);

  static const _mavi = [Color(0xFF3B78C9), Color(0xFF1B4C97)];
  static const _kemik = [Color(0xFFF4EDDF), Color(0xFFD6CBB5)];

  /// Levhanın zemini: mavi ve kemik sırayla.
  bool get _mavimi => switch (r.id) {
    'three_streak' ||
    'two_week_streak' ||
    'two_month_streak' ||
    'three_measures' ||
    'ten_measures' ||
    'three_cm' ||
    'ten_cm' => false,
    _ => true,
  };

  static Path _sekil(RozetTuru t, double pay) {
    final p = Path();
    switch (t) {
      case RozetTuru.seri:
        p.addOval(
          Rect.fromCircle(center: const Offset(50, 50), radius: 47 - pay),
        );
      case RozetTuru.olcum:
        p.addRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTRB(16 + pay, 3 + pay, 84 - pay, 97 - pay),
            Radius.circular(11 - pay * .7),
          ),
        );
      case RozetTuru.boy:
        // Yukarı gösteren levha.
        final n = [
          Offset(50, 2 + pay * 1.25),
          Offset(90 - pay, 36 + pay * .5),
          Offset(90 - pay, 96 - pay),
          Offset(10 + pay, 96 - pay),
          Offset(10 + pay, 36 + pay * .5),
        ];
        _yuvarlak(p, n, 8 - pay * .5);
      case RozetTuru.tur:
        const s = 28.0;
        final a = 4 + pay, b = 96 - pay;
        final k = s - pay * .4;
        _yuvarlak(p, [
          Offset(a + k, a), Offset(b - k, a), Offset(b, a + k), //
          Offset(b, b - k), Offset(b - k, b), Offset(a + k, b), //
          Offset(a, b - k), Offset(a, a + k),
        ], 4);
    }
    return p;
  }

  static void _yuvarlak(Path p, List<Offset> n, double r) {
    for (var i = 0; i < n.length; i++) {
      final once = n[(i - 1 + n.length) % n.length], bu = n[i];
      final sonra = n[(i + 1) % n.length];
      final a = bu + (once - bu) / (once - bu).distance * r;
      final b = bu + (sonra - bu) / (sonra - bu).distance * r;
      i == 0 ? p.moveTo(a.dx, a.dy) : p.lineTo(a.dx, a.dy);
      p.quadraticBezierTo(bu.dx, bu.dy, b.dx, b.dy);
    }
    p.close();
  }

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.scale(size.width / 100);
    const kare = Rect.fromLTWH(0, 0, 100, 100);
    final dis = _sekil(r.tur, 0);
    final ic = _sekil(r.tur, 3.4);
    final oldu = r.kazanildi;

    canvas.drawPath(
      dis.shift(const Offset(-2.4, 5.5)),
      Paint()
        ..color = Color.fromRGBO(0, 0, 0, oldu ? .55 : .4)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4),
    );
    // Çelik kenar
    canvas.drawPath(
      dis,
      Paint()
        ..shader = LinearGradient(
          begin: const Alignment(.8, -1),
          end: const Alignment(-.7, 1),
          colors: oldu
              ? const [Color(0xFFF7F3EA), Color(0xFF9BA3AE), Color(0xFF4A525F)]
              : const [Color(0xFF6C7685), Color(0xFF3B4450), Color(0xFF232A34)],
          stops: const [0, .45, 1],
        ).createShader(kare),
    );

    canvas.save();
    canvas.clipPath(ic);
    if (oldu) {
      final im = LevhaDoku.boya;
      if (im != null) {
        // Fotoğraftaki mavi ya da kemik kuşak; her levha başka yerinden.
        final y = (_mavimi ? 10.0 : 370.0) + (r.hedef * 13) % 24;
        canvas.drawImageRect(
          im,
          Rect.fromLTWH(14, y * im.height / 2160, 320, 320 * im.height / 2160),
          kare,
          Paint()..filterQuality = FilterQuality.medium,
        );
      } else {
        canvas.drawRect(
          kare,
          Paint()
            ..shader = LinearGradient(
              begin: const Alignment(.7, -1),
              end: const Alignment(-.6, 1),
              colors: _mavimi ? _mavi : _kemik,
            ).createShader(kare),
        );
      }
    } else {
      canvas.drawRect(
        kare,
        Paint()
          ..shader = const LinearGradient(
            begin: Alignment(.8, -1),
            end: Alignment(-.7, 1),
            colors: [Color(0xFF3A4350), Color(0xFF2A313C), Color(0xFF1E242D)],
            stops: [0, .5, 1],
          ).createShader(kare),
      );
    }
    // Sağ üstten ışık, sol altta koyuluk
    canvas.drawRect(
      kare,
      Paint()
        ..shader = LinearGradient(
          begin: const Alignment(.9, -1),
          end: const Alignment(-.9, 1),
          colors: [
            Colors.white.withValues(alpha: oldu ? .30 : .07),
            Colors.white.withValues(alpha: 0),
            Colors.black.withValues(alpha: oldu ? .30 : .22),
          ],
          stops: const [0, .42, 1],
        ).createShader(kare),
    );
    canvas.restore();

    // Emayenin kenarda bombesi
    canvas.drawPath(
      ic,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.3
        ..shader = LinearGradient(
          begin: const Alignment(.9, -1),
          end: const Alignment(-.9, 1),
          colors: [
            Colors.black.withValues(alpha: .38),
            Colors.black.withValues(alpha: .12),
            Colors.white.withValues(alpha: oldu ? .34 : .12),
          ],
        ).createShader(kare),
    );

    _vidalar(canvas);
    _isaret(canvas);
    canvas.restore();
  }

  void _vidalar(Canvas c) {
    final yer = switch (r.tur) {
      RozetTuru.seri => const <Offset>[],
      RozetTuru.olcum => const [Offset(50, 11.5), Offset(50, 88.5)],
      RozetTuru.boy => const [Offset(19.5, 87.5), Offset(80.5, 87.5)],
      RozetTuru.tur => const [Offset(50, 12.5), Offset(50, 87.5)],
    };
    for (final m in yer) {
      final k = Rect.fromCircle(center: m, radius: 2.9);
      c.drawCircle(
        m.translate(-.5, .9),
        3.1,
        Paint()..color = const Color(0x66000000),
      );
      c.drawCircle(
        m,
        2.9,
        Paint()
          ..shader = LinearGradient(
            begin: const Alignment(.8, -1),
            end: const Alignment(-.7, 1),
            colors: r.kazanildi
                ? const [Color(0xFFFFFFFF), Color(0xFF7C8592)]
                : const [Color(0xFF7B8593), Color(0xFF39424E)],
          ).createShader(k),
      );
      c.drawLine(
        m.translate(-1.5, 1),
        m.translate(1.5, -1),
        Paint()
          ..color = const Color(0x99000000)
          ..strokeWidth = .8,
      );
    }
  }

  Color get _boya => _mavimi ? Renk.kemik : const Color(0xFF1C4A92);

  /// Çelikte oyulmuş, emayede boyalı çizim.
  void _ciz(Canvas c, bool boyali, void Function(Canvas, Color) f) {
    if (r.kazanildi) {
      if (!_mavimi) {
        f(c, _boya);
        return;
      }
      c.save();
      c.translate(-.4, .8);
      f(c, const Color(0x4D000000));
      c.restore();
      f(c, _boya);
      return;
    }
    if (boyali) {
      f(c, Renk.kemik);
      return;
    }
    c.save();
    c.translate(-.35, .75);
    f(c, const Color(0x2EFFFFFF));
    c.restore();
    f(c, const Color(0xD9141920));
  }

  void _isaret(Canvas c) {
    // Kaç çentik dolu: kazanılmayanda bugüne kadar olanlar boyanmış durur.
    final dolu = r.kazanildi ? r.hedef : r.deger.floor().clamp(0, r.hedef);
    switch (r.tur) {
      case RozetTuru.seri:
        final n = r.hedef;
        final uz = n > 40 ? 6.0 : 7.5;
        final kal = n > 60
            ? 1.15
            : n > 20
            ? 1.8
            : 3.0;
        for (var i = 0; i < n; i++) {
          final a = -math.pi / 2 + i * 2 * math.pi / n;
          final y = Offset(math.cos(a), math.sin(a));
          _ciz(c, i < dolu, (c, renk) {
            c.drawLine(
              const Offset(50, 50) + y * 39,
              const Offset(50, 50) + y * (39 - uz),
              Paint()
                ..color = renk
                ..strokeWidth = kal,
            );
          });
        }
        if (n == 1) {
          _ciz(c, false, _gunDogumu);
        } else {
          _ciz(
            c,
            false,
            (c, renk) => _rakam(c, '$n', 50, 50, n > 99 ? 34 : 44, renk),
          );
        }
      case RozetTuru.olcum:
        // Kapı pervazındaki ölçüm çizgileri: levhada hedef kadar.
        final n = r.hedef;
        const alt = 79.0, ust = 21.0;
        for (var i = 0; i < n; i++) {
          final y = n == 1 ? 50.0 : alt - i * (alt - ust) / (n - 1);
          _ciz(c, i < dolu, (c, renk) {
            c.drawLine(
              Offset(20.4, y),
              Offset(i == n - 1 ? 42 : 34, y),
              Paint()
                ..color = renk
                ..strokeWidth = n > 6 ? 2 : 2.8,
            );
          });
        }
        _ciz(
          c,
          false,
          (c, renk) => _rakam(c, '$n', 61, 50, n > 9 ? 33 : 42, renk),
        );
      case RozetTuru.boy:
        final s = inc ? (r.hedef / 2.54).fixedL(1) : '${r.hedef}';
        _ciz(c, false, (c, renk) {
          _rakam(c, s, 50, 53, s.length > 2 ? 34 : 42, renk);
          _rakam(c, inc ? 'in' : 'cm', 50, 78, 13, renk, k: 700, g: 90);
          c.drawPath(
            Path()
              ..moveTo(39, 25.5)
              ..lineTo(50, 16)
              ..lineTo(61, 25.5),
            Paint()
              ..color = renk
              ..style = PaintingStyle.stroke
              ..strokeWidth = 4.2
              ..strokeJoin = StrokeJoin.miter,
          );
        });
      case RozetTuru.tur:
        _ciz(c, false, (c, renk) {
          // Direğe çekilmiş bayrak: başladın.
          c.drawRect(
            const Rect.fromLTWH(34, 23, 4.6, 54),
            Paint()..color = renk,
          );
          c.drawPath(
            Path()
              ..moveTo(41, 25)
              ..lineTo(72, 25)
              ..lineTo(64.5, 36.5)
              ..lineTo(72, 48)
              ..lineTo(41, 48)
              ..close(),
            Paint()..color = renk,
          );
          c.drawRect(
            const Rect.fromLTWH(26, 73.4, 48, 4),
            Paint()..color = renk,
          );
        });
    }
  }

  void _gunDogumu(Canvas c, Color renk) {
    final p = Paint()
      ..color = renk
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.butt;
    c.drawRect(const Rect.fromLTWH(24, 60, 52, 4), Paint()..color = renk);
    c.drawArc(
      Rect.fromCircle(center: const Offset(50, 57.5), radius: 13),
      math.pi,
      math.pi,
      true,
      Paint()..color = renk,
    );
    for (final a in const [-150.0, -120.0, -90.0, -60.0, -30.0]) {
      final y = Offset(
        math.cos(a * math.pi / 180),
        math.sin(a * math.pi / 180),
      );
      c.drawLine(
        const Offset(50, 57.5) + y * 17.5,
        const Offset(50, 57.5) + y * 24,
        p,
      );
    }
  }

  static void _rakam(
    Canvas c,
    String s,
    double x,
    double y,
    double boy,
    Color renk, {
    double k = 850,
    double g = 66,
  }) {
    final t = TextPainter(
      text: TextSpan(
        text: s,
        style: dar(boy, k: k, g: g, renk: renk),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    t.paint(c, Offset(x - t.width / 2, y - t.height / 2 + boy * .02));
    t.dispose();
  }

  @override
  bool shouldRepaint(_LevhaBoya e) =>
      e.r.id != r.id ||
      e.r.kazanildi != r.kazanildi ||
      e.r.deger != r.deger ||
      e.inc != inc;
}
