import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/widgets.dart';

import '../../l10n/app_localizations.dart';
import '../../utils/daily_targets.dart';
import '../../utils/move_catalog.dart';
import '../../widgets/exercise_media.dart';
import '../../widgets/plan_widgets.dart' show doseLabel, moveTitle;
import '../gun.dart';
import '../parcalar.dart';
import '../sahne.dart' show SahneResimleri;
import '../tema.dart';
import 'fotolar.dart';

// Plan ve Antrenman ekranlarının paylaştığı parçalar: doz yazısı, hareket
// karesi ve boyalı direk.

/// "3×20 sn her taraf". Sayı ile birimi satır sonunda ayrılmaz.
String dozYaz(BuildContext context, MoveDose d) {
  final l = AppLocalizations.of(context)!;
  var s = doseLabel(l, d).replaceAll(' x ', '×').replaceFirst(' ', '\u00A0');
  if (d.kind == DoseKind.reps && d.perSide) {
    s += context.m(' her taraf', ' each side');
  }
  return context.sayi(s);
}

/// Bir setin işi: "20 sn", "12 tekrar", "10 dk".
String setYaz(BuildContext context, MoveDose d) => switch (d.kind) {
  DoseKind.reps => context.m('${d.amount}\u00A0tekrar', '{0}\u00A0reps', [
    d.amount,
  ]),
  DoseKind.hold ||
  DoseKind.timed => context.m('${d.amount}\u00A0sn', '{0}\u00A0s', [d.amount]),
  DoseKind.session => dakikaYaz(context, d.amount),
};

String dakikaYaz(BuildContext context, int dk) =>
    context.m('$dk\u00A0dk', '{0}\u00A0min', [dk]);

/// "Pzt", "Sal"...
String gunKisa(BuildContext context, int gun) => haftaGunuKisa(context, gun);

String hareketAdi(BuildContext context, String id) =>
    moveTitle(AppLocalizations.of(context)!, id);

/// "5 hareket, 24 dk"
String hareketDakika(BuildContext context, List<MoveDose> l) {
  final dk = l.fold(0, (t, m) => t + m.minutes);
  return context.m(
    '${l.length} hareket, ${dakikaYaz(context, dk)}',
    l.length == 1 ? '1 move, {0}' : '{1} moves, {0}',
    [dakikaYaz(context, dk), l.length],
  );
}

/// Hareketin gerçek karesi: kapak, ilk fotoğraf ya da görseli olmayanlarda
/// hareketin ailesinden bir saha/bar fotoğrafı.
class HareketKare extends StatelessWidget {
  final String id;
  final double en;
  final double boy;
  final double kose;
  final Alignment hiza;
  const HareketKare(
    this.id, {
    super.key,
    this.en = 48,
    this.boy = 58,
    this.kose = 10,
    this.hiza = Alignment.center,
  });

  /// Hareketin kendi fotoğrafı ya da videosu var mı.
  static bool gorseli(String id) =>
      ExerciseMedia.hasClip(id) ||
      ExerciseMedia.hasStills(id) ||
      kHareketFoto.containsKey(id);

  static String gorsel(String id) {
    if (ExerciseMedia.hasClip(id)) return ExerciseMedia.posterFor(id);
    if (ExerciseMedia.hasStills(id)) return ExerciseMedia.stillFor(id, 1);
    if (kHareketFoto.containsKey(id)) return hareketFoto(id);
    return switch (moveGroupOf(id)) {
      MoveGroup.jump => 'assets/gokyuzu/ufuk-ag.webp',
      MoveGroup.hang ||
      MoveGroup.strength ||
      MoveGroup.weights => 'assets/gokyuzu/antrenman-el.webp',
      _ => 'assets/gokyuzu/ufuk-saha.webp',
    };
  }

  @override
  Widget build(BuildContext context) {
    final yatay = !ExerciseMedia.hasClip(id);
    final dpr = MediaQuery.devicePixelRatioOf(context);
    // Yatay fotoğraf kutuyu boyundan doldurur.
    final px = (yatay ? math.max(en, boy * 1.5) : math.max(en, boy * .5625));
    return ClipRRect(
      borderRadius: BorderRadius.circular(kose),
      child: Image.asset(
        gorsel(id),
        width: en,
        height: boy,
        fit: BoxFit.cover,
        alignment: kHareketFoto.containsKey(id)
            ? fotoHiza(kHareketFoto[id]!, en / boy, 1.5)
            : hiza,
        cacheWidth: (px * dpr).ceil(),
        gaplessPlayback: true,
        excludeFromSemantics: true,
        errorBuilder: (_, _, _) =>
            Container(width: en, height: boy, color: Renk.yuz2),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────
// Boyalı direk
// ─────────────────────────────────────────────────────────────────────────

/// Direğin boya dokuları; bir kez çözülür, bütün cetveller paylaşır.
class Doku {
  Doku._();
  static ui.Image? yatay;
  static ui.Image? dikey;
  static final degisti = ValueNotifier<int>(0);
  static bool _basladi = false;

  static void yukle() {
    if (_basladi) return;
    _basladi = true;
    _coz();
  }

  static Future<void> _coz() async {
    try {
      yatay = await SahneResimleri.coz('assets/gokyuzu/direk-yatay.webp', 1062);
      dikey = await SahneResimleri.coz('assets/gokyuzu/direk-boya.webp', 372);
      degisti.value++;
    } catch (e) {
      _basladi = false;
      debugPrint('Direk dokusu açılmadı: $e');
    }
  }
}

/// Boyasız çelik: mat gri boru.
const _celik = [
  Color(0xFF39424F),
  Color(0xFF6B7583),
  Color(0xFF4A5361),
  Color(0xFF272E39),
];
const _celikDurak = [0.0, .26, .6, 1.0];

/// Yatay direğin tek bandını [r]'ye boyar. [n] bandın sırası (mavi, kemik).
void yatayBant(Canvas canvas, Rect r, int n, {double boya = 1, Rect? kirp}) {
  canvas.drawRect(
    r,
    Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: _celik,
        stops: _celikDurak,
      ).createShader(r),
  );
  final im = Doku.yatay;
  if (boya <= 0) return;
  canvas.save();
  canvas.clipRect(Rect.fromLTWH(r.left, r.top, r.width * boya, r.height));
  if (im == null) {
    canvas.drawRect(
      r,
      Paint()
        ..color = n.isEven ? const Color(0xFF1D4E9E) : const Color(0xFFE9E1D0),
    );
  } else {
    final x = 6.0 + (n % 6) * 177;
    canvas.drawImageRect(
      im,
      Rect.fromLTWH(x, 1, 165, im.height - 2.0),
      r,
      Paint()..filterQuality = FilterQuality.medium,
    );
  }
  canvas.restore();
}

/// Hedefin her birimi bir bant: 3/5 gün, 1/2 ölçüm. Tamamlananlar boyalı.
class BirimDirek extends StatelessWidget {
  final int dolu;
  final int hedef;
  final double en;
  final double yuk;
  const BirimDirek({
    super.key,
    required this.dolu,
    required this.hedef,
    this.en = 112,
    this.yuk = 15,
  });

  @override
  Widget build(BuildContext context) {
    Doku.yukle();
    return TweenAnimationBuilder<double>(
      tween: Tween(end: math.min(dolu, hedef).toDouble()),
      duration: Hareket.uzun,
      curve: Hareket.agir,
      builder: (_, v, _) => Ayna(
        child: CustomPaint(size: Size(en, yuk), painter: _BirimBoya(v, hedef)),
      ),
    );
  }
}

class _BirimBoya extends CustomPainter {
  final double v;
  final int n;
  _BirimBoya(this.v, this.n) : super(repaint: Doku.degisti);
  @override
  void paint(Canvas canvas, Size s) {
    canvas.save();
    canvas.clipRRect(
      RRect.fromRectAndRadius(Offset.zero & s, const Radius.circular(3)),
    );
    final w = s.width / n;
    for (var i = 0; i < n; i++) {
      final r = Rect.fromLTWH(i * w, 0, w, s.height);
      yatayBant(canvas, r, i, boya: (v - i).clamp(0.0, 1.0));
      if (i > 0) {
        canvas.drawRect(
          Rect.fromLTWH(i * w - .75, 0, 1.5, s.height),
          Paint()..color = const Color(0x8C0F131A),
        );
      }
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(_BirimBoya e) => e.v != v || e.n != n;
}

/// Kilitli bölümün altındaki tek sessiz satır.
class ProSatiri extends StatelessWidget {
  final String metin;
  final VoidCallback dokun;
  const ProSatiri(this.metin, {super.key, required this.dokun});

  @override
  Widget build(BuildContext context) => Basilir(
    dokun: dokun,
    gomul: 1,
    etiket: metin,
    child: Container(
      constraints: const BoxConstraints(minHeight: 48),
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          const Simge(Cizim.kilit, boy: 18, renk: Renk.lila),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              context.sayi(metin),
              style: yazi(15, k: 620, renk: const Color(0xFFD9CBFF), sat: 1.3),
            ),
          ),
          const SizedBox(width: 6),
          const Simge(Cizim.ileri, boy: 18, renk: Renk.lila),
        ],
      ),
    ),
  );
}

/// Üç noktalı menü simgesi.
class UcNokta extends StatelessWidget {
  final VoidCallback dokun;
  const UcNokta({super.key, required this.dokun});
  @override
  Widget build(BuildContext context) => Basilir(
    dokun: dokun,
    etiket: context.m('Seçenekler', 'Options'),
    child: const SizedBox(
      width: 44,
      height: 44,
      child: CustomPaint(painter: _NoktaBoya()),
    ),
  );
}

class _NoktaBoya extends CustomPainter {
  const _NoktaBoya();
  @override
  void paint(Canvas canvas, Size s) {
    final p = Paint()..color = Renk.ikinci;
    for (var i = -1; i <= 1; i++) {
      canvas.drawCircle(Offset(s.width / 2, s.height / 2 + i * 6.5), 2, p);
    }
  }

  @override
  bool shouldRepaint(_NoktaBoya e) => false;
}

/// Dikey direğin tek bandını [r]'ye boyar; boya aşağıdan yukarı dolar.
void dikeyBant(Canvas canvas, Rect r, int n, {double boya = 1}) {
  canvas.drawRect(
    r,
    Paint()
      ..shader = const LinearGradient(
        colors: [
          Color(0xFF303845),
          Color(0xFF4C5664),
          Color(0xFF727C8A),
          Color(0xFF2A313C),
        ],
        stops: [0, .4, .7, 1],
      ).createShader(r),
  );
  if (boya > 0) {
    final im = Doku.dikey;
    canvas.save();
    canvas.clipRect(
      Rect.fromLTRB(r.left, r.bottom - r.height * boya, r.right, r.bottom),
    );
    if (im == null) {
      canvas.drawRect(
        r,
        Paint()
          ..color = n.isEven
              ? const Color(0xFF1D4E9E)
              : const Color(0xFFE9E1D0),
      );
    } else {
      final b = im.height / 6;
      // Bandın kendi oranında bir dilim, doku ezilmesin.
      final h = (im.width * r.height / r.width).clamp(0.0, b - 8);
      canvas.drawImageRect(
        im,
        Rect.fromLTWH(0, (n % 6) * b + 4, im.width.toDouble(), h),
        r,
        Paint()..filterQuality = FilterQuality.medium,
      );
    }
    // Boru yuvarlak: ışık sağ üstten.
    canvas.drawRect(
      r,
      Paint()
        ..shader = const LinearGradient(
          colors: [
            Color(0x8C0A0D12),
            Color(0x1F0A0D12),
            Color(0x33FFF4E0),
            Color(0x000A0D12),
            Color(0x700A0D12),
          ],
          stops: [0, .36, .68, .8, 1],
        ).createShader(r),
    );
    canvas.restore();
  }
}
