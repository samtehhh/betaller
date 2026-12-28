import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../utils/haptics.dart';
import 'tema.dart';

// ─────────────────────────────────────────────────────────────────────────
// Yüzeyler
// ─────────────────────────────────────────────────────────────────────────

/// Sağ üstten ışık alan yüzey: geçişli dolgu, sağ üst kenarda ince ışık,
/// alt kenarda koyu çizgi, sola aşağı düşen gölge.
class YuzeyBoya extends CustomPainter {
  final List<Color> renkler;
  final List<double>? duraklar;
  final double kose;
  final double isik;
  final double golge;
  final double altKoyu;

  const YuzeyBoya({
    this.renkler = const [
      Color(0xFF262E3A),
      Color(0xFF1C222C),
      Color(0xFF181D26),
    ],
    this.duraklar = const [0, .42, 1],
    this.kose = Olcu.kartKose,
    this.isik = .15,
    this.golge = .5,
    this.altKoyu = .25,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final r = Offset.zero & size;
    final rr = RRect.fromRectAndRadius(r, Radius.circular(kose));
    if (golge > 0) {
      canvas.drawRRect(
        rr.deflate(6).shift(const Offset(-5, 14)),
        Paint()
          ..color = Color.fromRGBO(0, 0, 0, golge)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 11),
      );
    }
    canvas.drawRRect(
      rr,
      Paint()
        ..shader = LinearGradient(
          begin: const Alignment(.75, -1),
          end: const Alignment(-.6, 1),
          colors: renkler,
          stops: duraklar,
        ).createShader(r),
    );
    if (altKoyu > 0) {
      canvas.save();
      canvas.clipRRect(rr);
      canvas.drawRRect(
        rr.shift(const Offset(0, -.5)).inflate(.5),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1
          ..shader = LinearGradient(
            begin: Alignment.bottomCenter,
            end: const Alignment(0, .6),
            colors: [
              Color.fromRGBO(0, 0, 0, altKoyu),
              const Color.fromRGBO(0, 0, 0, 0),
            ],
          ).createShader(r),
      );
      canvas.restore();
    }
    if (isik > 0) {
      canvas.drawRRect(
        rr.deflate(.5),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1
          ..shader = LinearGradient(
            begin: const Alignment(.9, -1),
            end: const Alignment(-.5, .2),
            colors: [
              Renk.isik.withValues(alpha: isik),
              Renk.isik.withValues(alpha: isik * .45),
              Renk.isik.withValues(alpha: 0),
            ],
            stops: const [0, .45, 1],
          ).createShader(r),
      );
    }
  }

  @override
  bool shouldRepaint(YuzeyBoya e) =>
      e.isik != isik ||
      e.golge != golge ||
      e.kose != kose ||
      e.altKoyu != altKoyu ||
      !_ayni(e.renkler, renkler);

  static bool _ayni(List<Color> a, List<Color> b) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }
}

/// Sayfadaki kart. [dokun] verilirse bütün kart basılır.
class Kart extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry ic;
  final EdgeInsetsGeometry dis;
  final VoidCallback? dokun;
  final bool kirp;
  final String? etiket;

  const Kart({
    super.key,
    required this.child,
    this.ic = const EdgeInsets.all(Olcu.kartIci),
    this.dis = const EdgeInsets.fromLTRB(
      Olcu.kenar,
      Olcu.kartArasi,
      Olcu.kenar,
      0,
    ),
    this.dokun,
    this.kirp = false,
    this.etiket,
  });

  @override
  Widget build(BuildContext context) {
    Widget icerik = Padding(padding: ic, child: child);
    if (kirp) {
      icerik = ClipRRect(
        borderRadius: BorderRadius.circular(Olcu.kartKose),
        child: icerik,
      );
    }
    icerik = RepaintBoundary(
      child: CustomPaint(painter: const YuzeyBoya(), child: icerik),
    );
    if (dokun != null) {
      icerik = Basilir(dokun: dokun, etiket: etiket, child: icerik);
    }
    return Padding(padding: dis, child: icerik);
  }
}

// ─────────────────────────────────────────────────────────────────────────
// Sağdan sola diller
// ─────────────────────────────────────────────────────────────────────────

/// Sağdan sola dilde çizimi yatay aynalar: dolan şerit, çentik, hafta
/// sağdan başlar. Soldan sağa dilde hiçbir şey yapmaz.
class Ayna extends StatelessWidget {
  final Widget child;
  const Ayna({super.key, required this.child});

  static bool ters(BuildContext context) =>
      Directionality.of(context) == TextDirection.rtl;

  @override
  Widget build(BuildContext context) =>
      ters(context) ? Transform.flip(flipX: true, child: child) : child;
}

/// [Ayna] içindeki ressamın yazısı: aynada düz okunsun diye geri çevrilir.
void aynadaYaz(Canvas canvas, TextPainter t, Offset o, bool ters) {
  if (!ters) return t.paint(canvas, o);
  canvas.save();
  canvas.translate(o.dx + t.width, o.dy);
  canvas.scale(-1, 1);
  t.paint(canvas, Offset.zero);
  canvas.restore();
}

// ─────────────────────────────────────────────────────────────────────────
// Dokunma
// ─────────────────────────────────────────────────────────────────────────

/// Tek satırda kalması gereken kısa ad: uzun dilde kesilmez, küçülür.
class TekSatir extends StatelessWidget {
  final String metin;
  final TextStyle stil;
  final AlignmentGeometry yer;
  const TekSatir(
    this.metin,
    this.stil, {
    super.key,
    this.yer = AlignmentDirectional.centerStart,
  });
  @override
  Widget build(BuildContext context) => FittedBox(
    fit: BoxFit.scaleDown,
    alignment: yer,
    child: Text(context.sayi(metin), maxLines: 1, style: stil),
  );
}

final _parca = RegExp(r'[\u30A1-\u30FF\u2060]{2,}|[^\s\u200B-]+');
final _bosluksuz = RegExp(r'[\u0E00-\u0E7F\u3040-\u30A0\u4E00-\u9FFF]');

/// Yazının [en] genişliğe [satir] satırda, kelimesi bölünmeden sığdığı en
/// büyük oran. Taban [enAz]; orada da sığmazsa kısaltma işi [Text]'e kalır.
double siganOran(
  String s,
  TextStyle stil,
  double en, {
  int satir = 2,
  double enAz = .72,
  TextScaler olcek = TextScaler.noScaling,
}) {
  if (s.isEmpty || !en.isFinite || en <= 0) return 1;
  final punto = stil.fontSize ?? 14;
  TextPainter t(String y, double o, int? satir, double en) => TextPainter(
    text: TextSpan(
      text: y,
      style: stil.copyWith(fontSize: punto * o),
    ),
    textDirection: yaziYonu(y),
    textScaler: olcek,
    maxLines: satir,
  )..layout(maxWidth: en);
  var uzun = 0.0;
  for (final m in _parca.allMatches(s)) {
    final k = m[0]!;
    // Taycada, Çincede kelime boşlukla ayrılmaz; bölünme yerini motor bilir.
    if (_bosluksuz.hasMatch(k)) continue;
    final p = t(k, 1, 1, double.infinity);
    uzun = math.max(uzun, p.width);
    p.dispose();
  }
  var o = uzun > en ? math.max(enAz, (en - .5) / uzun) : 1.0;
  while (o > enAz) {
    final p = t(s, o, satir, en);
    final tasti = p.didExceedMaxLines;
    p.dispose();
    if (!tasti) break;
    o = math.max(enAz, o - .04);
  }
  return o;
}

/// Dar yerdeki ad: uzun dilde kelimesi ortadan bölünmez, "…" ile kesilmez;
/// önce küçülür. [IntrinsicHeight] içinde kullanılmaz.
class SiganYazi extends StatelessWidget {
  final String metin;
  final TextStyle stil;
  final int satir;
  final double enAz;
  final TextAlign? hiza;
  final TextScaler? olcek;
  const SiganYazi(
    this.metin,
    this.stil, {
    super.key,
    this.satir = 2,
    this.enAz = .72,
    this.hiza,
    this.olcek,
  });
  @override
  Widget build(BuildContext context) {
    final s = context.sayi(metin);
    final st = DefaultTextStyle.of(context).style.merge(stil);
    final ol = olcek ?? MediaQuery.textScalerOf(context);
    return LayoutBuilder(
      builder: (context, k) {
        final o = siganOran(
          s,
          st,
          k.maxWidth,
          satir: satir,
          enAz: enAz,
          olcek: ol,
        );
        return Text(
          s,
          maxLines: satir,
          overflow: TextOverflow.ellipsis,
          textAlign: hiza,
          textScaler: ol,
          style: o == 1
              ? stil
              : stil.copyWith(fontSize: (stil.fontSize ?? 14) * o),
        );
      },
    );
  }
}

/// Basınca gömülen her şeyin kökü: 1-2 px aşağı iner ve hafif kararır.
/// Kaydırma başlarsa bırakılır. En az 44 px dokunma alanını çağıran verir.
class Basilir extends StatefulWidget {
  final Widget child;
  final VoidCallback? dokun;
  final double gomul;
  final bool titre;
  final String? etiket;
  final bool? secili;

  const Basilir({
    super.key,
    required this.child,
    required this.dokun,
    this.gomul = 1.5,
    this.titre = true,
    this.etiket,
    this.secili,
  });

  @override
  State<Basilir> createState() => _BasilirState();
}

class _BasilirState extends State<Basilir> with SingleTickerProviderStateMixin {
  late final AnimationController _c;

  @override
  void initState() {
    super.initState();
    _c = AnimationController(
      vsync: this,
      duration: Hareket.dokun,
      reverseDuration: const Duration(milliseconds: 170),
    );
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final acik = widget.dokun != null;
    return Semantics(
      button: true,
      enabled: acik,
      label: widget.etiket,
      selected: widget.secili,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: acik ? (_) => _c.forward() : null,
        onTapCancel: acik ? () => _c.reverse() : null,
        onTapUp: acik ? (_) => _birak() : null,
        onTap: acik
            ? () {
                if (widget.titre) Haptics.tap();
                widget.dokun!();
              }
            : null,
        child: AnimatedBuilder(
          animation: _c,
          builder: (_, cocuk) => Transform.translate(
            offset: Offset(0, widget.gomul * _c.value),
            child: _c.value == 0
                ? cocuk
                : ColorFiltered(
                    colorFilter: ColorFilter.mode(
                      Color.fromRGBO(0, 0, 0, .12 * _c.value),
                      BlendMode.srcATop,
                    ),
                    child: cocuk,
                  ),
          ),
          child: widget.child,
        ),
      ),
    );
  }

  /// Kısa dokunuşta da gömülme görünsün: önce sonuna kadar iner, sonra kalkar.
  Future<void> _birak() async {
    await _c.forward();
    if (mounted) await _c.reverse();
  }
}

/// Sayfanın tek ana eylemi: mor, ağır.
class AnaDugme extends StatelessWidget {
  final String yazi_;
  final VoidCallback? dokun;
  final double yuk;
  final double punto;
  final bool genis;
  final bool bekle;
  final Widget? simge;

  const AnaDugme(
    this.yazi_, {
    super.key,
    required this.dokun,
    this.yuk = 56,
    this.punto = 18,
    this.genis = true,
    this.bekle = false,
    this.simge,
  });

  @override
  Widget build(BuildContext context) {
    final kapali = dokun == null && !bekle;
    final ic = bekle
        ? const SizedBox(
            width: 22,
            height: 22,
            child: CircularProgressIndicator(
              strokeWidth: 2.4,
              color: Colors.white,
            ),
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (simge != null) ...[simge!, const SizedBox(width: 9)],
              Flexible(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    yazi_,
                    maxLines: 1,
                    style: yazi(
                      punto,
                      k: 700,
                      renk: kapali ? Renk.sonuk : Colors.white,
                      sat: 1.15,
                    ),
                  ),
                ),
              ),
            ],
          );
    return Basilir(
      dokun: bekle ? null : dokun,
      gomul: 2,
      etiket: yazi_,
      child: CustomPaint(
        painter: kapali
            ? const YuzeyBoya(
                renkler: [Color(0xFF242A35), Color(0xFF20262F)],
                duraklar: null,
                kose: Olcu.dugmeKose,
                isik: .08,
                golge: 0,
              )
            : const YuzeyBoya(
                renkler: [
                  Color(0xFF7F3FEE),
                  Color(0xFF6D28D9),
                  Color(0xFF5E1FC2),
                ],
                duraklar: [0, .46, 1],
                kose: Olcu.dugmeKose,
                isik: .5,
                golge: .42,
                altKoyu: .45,
              ),
        child: Container(
          height: yuk,
          width: genis ? double.infinity : null,
          padding: const EdgeInsets.symmetric(horizontal: 22),
          alignment: genis ? Alignment.center : null,
          child: genis
              ? ExcludeSemantics(child: ic)
              : Center(widthFactor: 1, child: ExcludeSemantics(child: ic)),
        ),
      ),
    );
  }
}

/// İkinci eylem: koyu, sessiz. [kurulu] morumsu yazıyla "açık" hâlini,
/// [tamam] yalnız çerçeveyle bitmiş hâlini gösterir.
class IkinciDugme extends StatelessWidget {
  final String? yazi_;
  final Widget? simge;
  final VoidCallback? dokun;
  final double yuk;
  final double? en;
  final double punto;
  final double kose;
  final bool kurulu;
  final bool tamam;
  final bool genis;
  final Color yuz;
  final String? etiket;

  const IkinciDugme(
    this.yazi_, {
    super.key,
    required this.dokun,
    this.simge,
    this.yuk = 44,
    this.en,
    this.punto = 14,
    this.kose = Olcu.kucukKose,
    this.kurulu = false,
    this.tamam = false,
    this.genis = false,
    this.yuz = Renk.tus,
    this.etiket,
  });

  @override
  Widget build(BuildContext context) {
    final renk = kurulu ? const Color(0xFFD9CBFF) : Renk.kemik;
    final ic = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        ?simge,
        if (simge != null && yazi_ != null) const SizedBox(width: 7),
        if (yazi_ != null)
          Flexible(
            child: TekSatir(
              context.sayi(yazi_!),
              yazi(punto, k: 650, renk: renk, sat: 1.15),
              yer: AlignmentDirectional.center,
            ),
          ),
      ],
    );
    final kutu = Container(
      height: yuk,
      width: en ?? (genis ? double.infinity : null),
      padding: EdgeInsets.symmetric(
        horizontal: yazi_ == null || en != null || genis ? 4 : 16,
      ),
      alignment: genis || en != null ? Alignment.center : null,
      decoration: tamam
          ? BoxDecoration(
              borderRadius: BorderRadius.circular(kose),
              border: Border.all(
                color: Renk.kemik.withValues(alpha: .3),
                width: 1.5,
              ),
            )
          : null,
      child: genis || en != null ? ic : Center(widthFactor: 1, child: ic),
    );
    return Basilir(
      dokun: dokun,
      etiket: etiket ?? yazi_,
      child: tamam
          ? kutu
          : CustomPaint(
              painter: YuzeyBoya(
                renkler: [Color.lerp(yuz, Colors.white, .03)!, yuz],
                duraklar: null,
                kose: kose,
                isik: .2,
                golge: .3,
                altKoyu: .2,
              ),
              child: kutu,
            ),
    );
  }
}

/// Fotoğrafın köşesindeki kilit; parlak karede de okunur.
class KilitRozeti extends StatelessWidget {
  const KilitRozeti({super.key});

  @override
  Widget build(BuildContext context) => Container(
    width: 28,
    height: 28,
    alignment: Alignment.center,
    decoration: const BoxDecoration(
      color: Color(0x99101520),
      shape: BoxShape.circle,
    ),
    child: const Simge(Cizim.kilit, boy: 15),
  );
}

/// Sahnenin üstünde duran yuvarlak düğme (kapat, geri, paylaş).
class YuvarlakDugme extends StatelessWidget {
  final Cizim cizim;
  final VoidCallback? dokun;
  final String etiket;
  final Color yuz;
  final double boy;

  const YuvarlakDugme(
    this.cizim, {
    super.key,
    required this.dokun,
    required this.etiket,
    this.yuz = const Color(0x80101520),
    this.boy = 44,
  });

  @override
  Widget build(BuildContext context) => Basilir(
    dokun: dokun,
    etiket: etiket,
    child: CustomPaint(
      painter: YuzeyBoya(
        renkler: [yuz, yuz],
        duraklar: null,
        kose: boy / 2,
        isik: .24,
        golge: 0,
        altKoyu: 0,
      ),
      child: SizedBox(
        width: boy,
        height: boy,
        child: Center(child: Simge(cizim, boy: 22, kalin: 2.3)),
      ),
    ),
  );
}

// ─────────────────────────────────────────────────────────────────────────
// Simgeler: 24'lük ızgarada tek kalınlıkta çizgi
// ─────────────────────────────────────────────────────────────────────────

enum Cizim {
  bugun,
  boyum,
  plan,
  ben,
  kapat,
  geri,
  ileri,
  arti,
  eksi,
  kalem,
  tik,
  kilit,
  zil,
  su,
  uyku,
  tabak,
  kitap,
  kamera,
  durus,
  rapor,
  kupa,
  oynat,
  durdur,
  cop,
  paylas,
  ayar,
  ara,
  saat,
  takvim,
  asagi,
  yukariAsagi,
  dil,
  kart,
  yardim,
  yuz,
  fincan,
  ses,
  sesKapali,
  yenile,
}

class Simge extends StatelessWidget {
  final Cizim cizim;
  final double boy;
  final double kalin;
  final Color renk;
  const Simge(
    this.cizim, {
    super.key,
    this.boy = 24,
    this.kalin = 1.9,
    this.renk = Renk.kemik,
  });

  @override
  Widget build(BuildContext context) => CustomPaint(
    size: Size.square(boy),
    painter: _SimgeBoya(
      // Yön gösteren oklar yazının yönüne uyar.
      switch (cizim) {
        Cizim.geri when Ayna.ters(context) => Cizim.ileri,
        Cizim.ileri when Ayna.ters(context) => Cizim.geri,
        _ => cizim,
      },
      kalin,
      renk,
    ),
  );
}

class _SimgeBoya extends CustomPainter {
  final Cizim c;
  final double kalin;
  final Color renk;
  const _SimgeBoya(this.c, this.kalin, this.renk);

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 24);
    final p = Paint()
      ..color = renk
      ..style = PaintingStyle.stroke
      ..strokeWidth = kalin
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final dolu = Paint()..color = renk;
    void cizgi(List<double> n) {
      final y = Path()..moveTo(n[0], n[1]);
      for (var i = 2; i < n.length; i += 2) {
        y.lineTo(n[i], n[i + 1]);
      }
      canvas.drawPath(y, p);
    }

    void kutu(double l, double t, double w, double h, double r) =>
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(l, t, w, h),
            Radius.circular(r),
          ),
          p,
        );
    void yay(double cx, double cy, double r, double bas, double don) =>
        canvas.drawArc(
          Rect.fromCircle(center: Offset(cx, cy), radius: r),
          bas * math.pi / 180,
          don * math.pi / 180,
          false,
          p,
        );

    switch (c) {
      case Cizim.bugun:
        cizgi([3, 18.5, 21, 18.5]);
        yay(12, 18.5, 5.5, 180, 180);
        cizgi([12, 5, 12, 8]);
        cizgi([4.6, 9.2, 6.5, 11.1]);
        cizgi([19.4, 9.2, 17.5, 11.1]);
      case Cizim.boyum:
        kutu(8, 2.5, 8, 19, 1.6);
        cizgi([12.6, 7, 16, 7]);
        cizgi([11, 11.9, 16, 11.9]);
        cizgi([12.6, 16.8, 16, 16.8]);
      case Cizim.plan:
      case Cizim.takvim:
        kutu(3.5, 5, 17, 15.5, 3);
        cizgi([3.5, 10, 20.5, 10]);
        cizgi([8, 2.8, 8, 6]);
        cizgi([16, 2.8, 16, 6]);
      case Cizim.ben:
        canvas.drawCircle(const Offset(12, 8), 4.2, p);
        canvas.drawPath(
          Path()
            ..moveTo(4, 20.8)
            ..cubicTo(4.8, 16.6, 8, 14.5, 12, 14.5)
            ..cubicTo(16, 14.5, 19.2, 16.6, 20, 20.8),
          p,
        );
      case Cizim.kapat:
        cizgi([6, 6, 18, 18]);
        cizgi([18, 6, 6, 18]);
      case Cizim.geri:
        cizgi([14.5, 5.5, 8, 12, 14.5, 18.5]);
      case Cizim.ileri:
        cizgi([9.5, 5.5, 16, 12, 9.5, 18.5]);
      case Cizim.asagi:
        cizgi([5.5, 9.5, 12, 16, 18.5, 9.5]);
      case Cizim.yukariAsagi:
        cizgi([6.5, 9, 12, 3.8, 17.5, 9]);
        cizgi([6.5, 15, 12, 20.2, 17.5, 15]);
      case Cizim.arti:
        cizgi([5, 12, 19, 12]);
        cizgi([12, 5, 12, 19]);
      case Cizim.eksi:
        cizgi([5, 12, 19, 12]);
      case Cizim.kalem:
        cizgi([4, 20, 5, 15.4, 16.2, 4.2, 19.8, 7.8, 8.6, 19, 4, 20]);
      case Cizim.tik:
        cizgi([5, 12.6, 10, 17.4, 19.2, 6.8]);
      case Cizim.kilit:
        kutu(5, 10.5, 14, 10, 2.6);
        canvas.drawPath(
          Path()
            ..moveTo(8, 10.5)
            ..lineTo(8, 7.5)
            ..arcToPoint(
              const Offset(16, 7.5),
              radius: const Radius.circular(4),
            )
            ..lineTo(16, 10.5),
          p,
        );
      case Cizim.zil:
        canvas.drawPath(
          Path()
            ..moveTo(5, 17)
            ..cubicTo(6.8, 15, 6.4, 12.6, 6.6, 10)
            ..cubicTo(6.9, 6.8, 9, 4.6, 12, 4.6)
            ..cubicTo(15, 4.6, 17.1, 6.8, 17.4, 10)
            ..cubicTo(17.6, 12.6, 17.2, 15, 19, 17)
            ..close(),
          p,
        );
        yay(12, 18.6, 2.2, 20, 140);
      case Cizim.su:
        canvas.drawPath(
          Path()
            ..moveTo(6, 4)
            ..lineTo(18, 4)
            ..lineTo(16.4, 19)
            ..arcToPoint(
              const Offset(14.8, 20.5),
              radius: const Radius.circular(1.6),
            )
            ..lineTo(9.2, 20.5)
            ..arcToPoint(
              const Offset(7.6, 19),
              radius: const Radius.circular(1.6),
            )
            ..close(),
          p,
        );
        cizgi([6.7, 10.5, 17.3, 10.5]);
      case Cizim.uyku:
        canvas.drawPath(
          Path()
            ..moveTo(19.6, 14.4)
            ..arcToPoint(
              const Offset(9.6, 4.4),
              radius: const Radius.circular(8.2),
              largeArc: true,
            )
            ..arcToPoint(
              const Offset(19.6, 14.4),
              radius: const Radius.circular(7),
              clockwise: false,
            )
            ..close(),
          p,
        );
      case Cizim.tabak:
        canvas.drawCircle(const Offset(12, 12), 8.6, p);
        canvas.drawCircle(const Offset(12, 12), 4.2, p);
      case Cizim.kitap:
        cizgi([12, 6.6, 12, 20]);
        canvas.drawPath(
          Path()
            ..moveTo(12, 6.6)
            ..cubicTo(9.6, 4.8, 6.4, 4.4, 3.5, 4.8)
            ..lineTo(3.5, 18)
            ..cubicTo(6.4, 17.6, 9.6, 18.2, 12, 20)
            ..cubicTo(14.4, 18.2, 17.6, 17.6, 20.5, 18)
            ..lineTo(20.5, 4.8)
            ..cubicTo(17.6, 4.4, 14.4, 4.8, 12, 6.6),
          p,
        );
      case Cizim.kamera:
        canvas.drawPath(
          Path()
            ..moveTo(5.5, 7.5)
            ..lineTo(8, 7.5)
            ..lineTo(9.4, 5)
            ..lineTo(14.6, 5)
            ..lineTo(16, 7.5)
            ..lineTo(18.5, 7.5)
            ..arcToPoint(
              const Offset(20.7, 9.7),
              radius: const Radius.circular(2.2),
            )
            ..lineTo(20.7, 17)
            ..arcToPoint(
              const Offset(18.5, 19.2),
              radius: const Radius.circular(2.2),
            )
            ..lineTo(5.5, 19.2)
            ..arcToPoint(
              const Offset(3.3, 17),
              radius: const Radius.circular(2.2),
            )
            ..lineTo(3.3, 9.7)
            ..arcToPoint(
              const Offset(5.5, 7.5),
              radius: const Radius.circular(2.2),
            ),
          p,
        );
        canvas.drawCircle(const Offset(12, 13), 3.4, p);
      case Cizim.durus:
        canvas.drawCircle(const Offset(12, 5), 2.4, p);
        cizgi([12, 9.6, 12, 15]);
        cizgi([7.6, 10.4, 16.4, 10.4]);
        cizgi([9.4, 21, 12, 15, 14.6, 21]);
      case Cizim.rapor:
        kutu(4.5, 3.5, 15, 17, 2.6);
        cizgi([8.4, 16.4, 8.4, 13.4]);
        cizgi([12, 16.4, 12, 10.4]);
        cizgi([15.6, 16.4, 15.6, 7.6]);
      case Cizim.kupa:
        canvas.drawPath(
          Path()
            ..moveTo(7.4, 4.4)
            ..lineTo(16.6, 4.4)
            ..lineTo(16.6, 9.4)
            ..arcToPoint(
              const Offset(7.4, 9.4),
              radius: const Radius.circular(4.6),
            )
            ..close(),
          p,
        );
        cizgi([12, 14, 12, 17.6]);
        cizgi([8.4, 19.8, 15.6, 19.8]);
        canvas.drawPath(
          Path()
            ..moveTo(7.4, 6)
            ..lineTo(4.4, 6)
            ..cubicTo(4.4, 8.6, 5.6, 10.2, 7.8, 10.8)
            ..moveTo(16.6, 6)
            ..lineTo(19.6, 6)
            ..cubicTo(19.6, 8.6, 18.4, 10.2, 16.2, 10.8),
          p,
        );
      case Cizim.oynat:
        canvas.drawPath(
          Path()
            ..moveTo(8, 5.4)
            ..lineTo(18.6, 12)
            ..lineTo(8, 18.6)
            ..close(),
          dolu..strokeJoin = StrokeJoin.round,
        );
      case Cizim.durdur:
        canvas.drawRRect(
          RRect.fromLTRBR(6.6, 5.4, 10, 18.6, const Radius.circular(1.2)),
          dolu,
        );
        canvas.drawRRect(
          RRect.fromLTRBR(14, 5.4, 17.4, 18.6, const Radius.circular(1.2)),
          dolu,
        );
      case Cizim.cop:
        cizgi([4.6, 6.8, 19.4, 6.8]);
        cizgi([9, 6.8, 9.6, 4, 14.4, 4, 15, 6.8]);
        cizgi([6.4, 6.8, 7.4, 20, 16.6, 20, 17.6, 6.8]);
      case Cizim.paylas:
        cizgi([12, 14.6, 12, 3.8]);
        cizgi([7.8, 7.8, 12, 3.6, 16.2, 7.8]);
        cizgi([5, 12.4, 5, 20, 19, 20, 19, 12.4]);
      case Cizim.ayar:
        cizgi([4, 7.4, 20, 7.4]);
        cizgi([4, 16.6, 20, 16.6]);
        final z = Paint()..color = renk;
        canvas.drawCircle(const Offset(9, 7.4), 2.7, z);
        canvas.drawCircle(const Offset(15.4, 16.6), 2.7, z);
      case Cizim.ara:
        canvas.drawCircle(const Offset(10.8, 10.8), 6.4, p);
        cizgi([15.6, 15.6, 20.2, 20.2]);
      case Cizim.saat:
        canvas.drawCircle(const Offset(12, 12), 8.6, p);
        cizgi([12, 7, 12, 12.2, 15.4, 14.2]);
      case Cizim.dil:
        canvas.drawCircle(const Offset(12, 12), 8.6, p);
        cizgi([3.6, 12, 20.4, 12]);
        canvas.drawOval(const Rect.fromLTWH(8.2, 3.4, 7.6, 17.2), p);
      case Cizim.kart:
        kutu(3, 5.5, 18, 13, 2.6);
        cizgi([3, 10, 21, 10]);
      case Cizim.yardim:
        canvas.drawCircle(const Offset(12, 12), 8.6, p);
        canvas.drawPath(
          Path()
            ..moveTo(9.4, 9.8)
            ..cubicTo(9.6, 6.6, 14.6, 6.8, 14.4, 9.8)
            ..cubicTo(14.3, 11.6, 12, 11.6, 12, 13.6),
          p,
        );
        canvas.drawCircle(const Offset(12, 16.6), 1.15, dolu);
      case Cizim.yuz:
        canvas.drawCircle(const Offset(12, 12), 8.6, p);
        canvas.drawCircle(const Offset(9, 10), 1.15, dolu);
        canvas.drawCircle(const Offset(15, 10), 1.15, dolu);
        yay(12, 12.4, 3.8, 25, 130);
      case Cizim.fincan:
        cizgi([5, 8, 5, 15.4, 7.4, 18.6, 13.6, 18.6, 16, 15.4, 16, 8, 5, 8]);
        yay(16, 11.6, 2.8, -90, 180);
        cizgi([8.6, 3.4, 8.6, 5.4]);
        cizgi([12.4, 3.4, 12.4, 5.4]);
      case Cizim.ses:
      case Cizim.sesKapali:
        cizgi([
          4,
          9.6,
          7.6,
          9.6,
          12,
          5.6,
          12,
          18.4,
          7.6,
          14.4,
          4,
          14.4,
          4,
          9.6,
        ]);
        if (c == Cizim.ses) {
          yay(12.6, 12, 4, -50, 100);
          yay(12.6, 12, 7.4, -48, 96);
        } else {
          cizgi([16, 9.6, 20.8, 14.4]);
          cizgi([20.8, 9.6, 16, 14.4]);
        }
      case Cizim.yenile:
        yay(12, 12, 7.6, -20, 290);
        cizgi([19.6, 4.4, 19.4, 9.4, 14.6, 8.6]);
    }
  }

  @override
  bool shouldRepaint(_SimgeBoya e) =>
      e.c != c || e.renk != renk || e.kalin != kalin;
}

// ─────────────────────────────────────────────────────────────────────────
// Çentik ölçek ve değerler
// ─────────────────────────────────────────────────────────────────────────

/// Su, protein gibi "ne kadarı oldu" ölçeği: 22 aralıklı cetvel. Değer
/// değişince çentikler sırayla dolar.
class CentikOlcek extends StatelessWidget {
  final double oran;
  final Color renk;
  final double yuk;
  final int bolme;
  const CentikOlcek({
    super.key,
    required this.oran,
    required this.renk,
    this.yuk = 16,
    this.bolme = 22,
  });

  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<double>(
    tween: Tween(end: oran.isFinite ? oran.clamp(0.0, 1.0) : 0.0),
    duration: Hareket.orta,
    curve: Curves.easeOutCubic,
    builder: (_, v, _) => Ayna(
      child: CustomPaint(
        size: Size(double.infinity, yuk),
        painter: _CentikBoya(v, v >= 1 ? Renk.kemik : renk, bolme),
      ),
    ),
  );
}

class _CentikBoya extends CustomPainter {
  final double f;
  final Color renk;
  final int n;
  const _CentikBoya(this.f, this.renk, this.n);
  @override
  void paint(Canvas canvas, Size s) {
    final p = Paint();
    final orta = n ~/ 2;
    for (var i = 0; i <= n; i++) {
      final dolu = i / n <= f + 1e-6 && f > 0;
      final uzun = i % orta == 0;
      p.color = dolu ? renk : Renk.kemik.withValues(alpha: .24);
      canvas.drawRect(
        Rect.fromLTWH(
          i * (s.width - 2) / n,
          uzun ? 0 : s.height * .25,
          2,
          uzun ? s.height : s.height * .75,
        ),
        p,
      );
    }
  }

  @override
  bool shouldRepaint(_CentikBoya e) => e.f != f || e.renk != renk || e.n != n;
}

/// Değişince eskisinden yenisine sayan sayı.
class SayanSayi extends StatelessWidget {
  final double deger;
  final String Function(double) bicim;
  final TextStyle stil;
  final Duration sure;
  const SayanSayi(
    this.deger, {
    super.key,
    required this.bicim,
    required this.stil,
    this.sure = Hareket.orta,
  });

  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<double>(
    tween: Tween(end: deger),
    duration: sure,
    curve: Curves.easeOutCubic,
    builder: (_, v, _) =>
        Text(context.sayi(bicim(v)), style: stil, maxLines: 1),
  );
}

// ─────────────────────────────────────────────────────────────────────────
// Seçiciler
// ─────────────────────────────────────────────────────────────────────────

/// İki-dört parçalı seçici: seçili parça kemik bir taş gibi kayar.
class Parcali extends StatelessWidget {
  final List<String> secenekler;
  final int secili;
  final ValueChanged<int> sec;
  final bool genis;
  final double yuk;
  const Parcali({
    super.key,
    required this.secenekler,
    required this.secili,
    required this.sec,
    this.genis = false,
    this.yuk = 44,
  });

  @override
  Widget build(BuildContext context) {
    final cocuklar = [
      for (var i = 0; i < secenekler.length; i++)
        Semantics(
          button: true,
          selected: i == secili,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () {
              if (i == secili) return;
              Haptics.select();
              sec(i);
            },
            child: Container(
              height: yuk,
              alignment: Alignment.center,
              padding: EdgeInsets.symmetric(horizontal: genis ? 6 : 13),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: AnimatedDefaultTextStyle(
                  duration: Hareket.kisa,
                  style: yazi(
                    14,
                    k: 650,
                    renk: i == secili ? Renk.murekkep : const Color(0xFFD4D0C8),
                    sat: 1.1,
                  ),
                  child: Text(context.sayi(secenekler[i]), maxLines: 1),
                ),
              ),
            ),
          ),
        ),
    ];
    return CustomPaint(
      painter: const YuzeyBoya(
        renkler: [Color(0x8C0F131A), Color(0x8C0F131A)],
        duraklar: null,
        kose: 14,
        isik: .16,
        golge: 0,
        altKoyu: 0,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 3),
        child: _KayanTas(secili: secili, genis: genis, cocuklar: cocuklar),
      ),
    );
  }
}

/// Seçilen parçanın altına kayan kemik taş. Parça genişlikleri yazıya göre
/// değişebildiği için yer, yerleşimden sonra ölçülür.
class _KayanTas extends StatefulWidget {
  final int secili;
  final bool genis;
  final List<Widget> cocuklar;
  const _KayanTas({
    required this.secili,
    required this.genis,
    required this.cocuklar,
  });
  @override
  State<_KayanTas> createState() => _KayanTasState();
}

class _KayanTasState extends State<_KayanTas> {
  late List<GlobalKey> _k;
  Rect? _yer;
  bool _ilk = true;

  @override
  void initState() {
    super.initState();
    _k = [for (final _ in widget.cocuklar) GlobalKey()];
    _olc();
  }

  @override
  void didUpdateWidget(_KayanTas e) {
    super.didUpdateWidget(e);
    if (e.cocuklar.length != widget.cocuklar.length) {
      _k = [for (final _ in widget.cocuklar) GlobalKey()];
    }
    _olc();
  }

  void _olc() => WidgetsBinding.instance.addPostFrameCallback((_) {
    if (!mounted || widget.secili < 0 || widget.secili >= _k.length) return;
    final kutu = _k[widget.secili].currentContext?.findRenderObject();
    final kok = context.findRenderObject();
    if (kutu is! RenderBox || kok is! RenderBox || !kutu.hasSize) return;
    final r = kutu.localToGlobal(Offset.zero, ancestor: kok) & kutu.size;
    if (r != _yer) {
      setState(() {
        _ilk = _yer == null;
        _yer = r;
      });
    }
  });

  @override
  Widget build(BuildContext context) => Stack(
    children: [
      if (_yer != null)
        AnimatedPositioned(
          duration: _ilk ? Duration.zero : const Duration(milliseconds: 320),
          curve: Hareket.agir,
          left: _yer!.left + 1,
          top: _yer!.top + 4,
          width: _yer!.width - 2,
          height: _yer!.height - 8,
          child: const CustomPaint(
            painter: YuzeyBoya(
              renkler: [Color(0xFFFBF6EC), Color(0xFFE9E0CF)],
              duraklar: null,
              kose: 11,
              isik: .9,
              golge: .35,
              altKoyu: .18,
            ),
          ),
        ),
      Row(
        mainAxisSize: widget.genis ? MainAxisSize.max : MainAxisSize.min,
        children: [
          for (var i = 0; i < widget.cocuklar.length; i++)
            widget.genis
                ? Expanded(
                    child: KeyedSubtree(key: _k[i], child: widget.cocuklar[i]),
                  )
                : KeyedSubtree(key: _k[i], child: widget.cocuklar[i]),
        ],
      ),
    ],
  );
}

/// Yan yana sarılan seçenekler (süzgeç, ruh hâli, neden).
class Secenek extends StatelessWidget {
  final String yazi_;
  final bool secili;
  final VoidCallback? dokun;
  final Widget? simge;
  const Secenek(
    this.yazi_, {
    super.key,
    required this.secili,
    required this.dokun,
    this.simge,
  });

  @override
  Widget build(BuildContext context) => Basilir(
    dokun: dokun,
    etiket: yazi_,
    secili: secili,
    child: CustomPaint(
      painter: YuzeyBoya(
        renkler: secili
            ? const [Color(0xFFFBF6EC), Color(0xFFE9E0CF)]
            : const [Color(0xFF2E3643), Renk.tus],
        duraklar: null,
        kose: Olcu.kucukKose,
        isik: secili ? .9 : .18,
        golge: secili ? .3 : 0,
        altKoyu: .18,
      ),
      child: Container(
        height: 44,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (simge != null) ...[simge!, const SizedBox(width: 7)],
            Text(
              yazi_,
              style: yazi(
                14.5,
                k: 620,
                renk: secili ? Renk.murekkep : Renk.kemik,
                sat: 1.1,
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

/// Açık/kapalı anahtarı. Açıkken mor, kapalıyken yuvası koyu.
class Anahtar extends StatelessWidget {
  final bool acik;
  final ValueChanged<bool>? degis;
  final String? etiket;
  const Anahtar({
    super.key,
    required this.acik,
    required this.degis,
    this.etiket,
  });

  @override
  Widget build(BuildContext context) => Semantics(
    toggled: acik,
    label: etiket,
    child: GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: degis == null
          ? null
          : () {
              Haptics.select();
              degis!(!acik);
            },
      child: SizedBox(
        width: 58,
        height: 44,
        child: Center(
          child: TweenAnimationBuilder<double>(
            tween: Tween(end: acik ? 1 : 0),
            duration: const Duration(milliseconds: 260),
            curve: Hareket.agir,
            builder: (_, v, _) => Ayna(
              child: CustomPaint(
                size: const Size(52, 30),
                painter: _AnahtarBoya(v),
              ),
            ),
          ),
        ),
      ),
    ),
  );
}

class _AnahtarBoya extends CustomPainter {
  final double v;
  const _AnahtarBoya(this.v);
  @override
  void paint(Canvas canvas, Size s) {
    final rr = RRect.fromRectAndRadius(
      Offset.zero & s,
      Radius.circular(s.height / 2),
    );
    canvas.drawRRect(
      rr,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color.lerp(const Color(0xFF12161E), const Color(0xFF571BB4), v)!,
            Color.lerp(const Color(0xFF1C222C), const Color(0xFF7633E4), v)!,
          ],
        ).createShader(Offset.zero & s),
    );
    final x = 15 + v * (s.width - 30);
    final m = Offset(x, s.height / 2);
    canvas.drawCircle(
      m.translate(-1, 2.5),
      11.5,
      Paint()
        ..color = const Color(0x80000000)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3),
    );
    canvas.drawCircle(
      m,
      12,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment(.7, -1),
          end: Alignment(-.5, 1),
          colors: [Color(0xFFFFFBF2), Color(0xFFD9CFBC)],
        ).createShader(Rect.fromCircle(center: m, radius: 12)),
    );
  }

  @override
  bool shouldRepaint(_AnahtarBoya e) => e.v != v;
}

/// İşaret kutusu: kapalıyken oyuk, açılınca kemik taş dolar.
class Tik extends StatelessWidget {
  final bool acik;
  final double boy;
  const Tik({super.key, required this.acik, this.boy = 26});

  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<double>(
    tween: Tween(end: acik ? 1 : 0),
    duration: const Duration(milliseconds: 240),
    curve: Hareket.agir,
    builder: (_, v, _) =>
        CustomPaint(size: Size.square(boy), painter: _TikBoya(v)),
  );
}

class _TikBoya extends CustomPainter {
  final double v;
  const _TikBoya(this.v);
  @override
  void paint(Canvas canvas, Size s) {
    final r = Offset.zero & s;
    final rr = RRect.fromRectAndRadius(r, Radius.circular(s.width * .3));
    canvas.drawRRect(
      rr,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF12161D), Color(0xFF2A323F)],
        ).createShader(r),
    );
    canvas.drawRRect(
      rr.deflate(.7),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.4
        ..color = Color.fromRGBO(244, 237, 224, .30 * (1 - v)),
    );
    if (v <= 0) return;
    final o = Paint()..color = Renk.kemik.withValues(alpha: v);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: r.center,
          width: s.width * (.7 + .3 * v),
          height: s.height * (.7 + .3 * v),
        ),
        Radius.circular(s.width * .3),
      ),
      o,
    );
    final yol = Path()
      ..moveTo(s.width * .25, s.height * .53)
      ..lineTo(s.width * .43, s.height * .70)
      ..lineTo(s.width * .76, s.height * .32);
    for (final m in yol.computeMetrics()) {
      canvas.drawPath(
        m.extractPath(0, m.length * v),
        Paint()
          ..color = Renk.murekkep
          ..style = PaintingStyle.stroke
          ..strokeWidth = s.width * .1
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round,
      );
    }
  }

  @override
  bool shouldRepaint(_TikBoya e) => e.v != v;
}

/// − değer +  (aile boyu, saat, miktar). Basılı tutunca hızlanarak gider.
class ArtiEksi extends StatelessWidget {
  final String deger;
  final VoidCallback? azalt;
  final VoidCallback? artir;
  final VoidCallback? yaz;
  final double en;
  const ArtiEksi({
    super.key,
    required this.deger,
    required this.azalt,
    required this.artir,
    this.yaz,
    this.en = 68,
  });

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      _Tekrarli(
        cizim: Cizim.eksi,
        is_: azalt,
        etiket: context.m('Azalt', 'Decrease'),
      ),
      GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: yaz,
        child: SizedBox(
          width: en,
          height: 44,
          child: Center(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(context.sayi(deger), style: dar(28), maxLines: 1),
            ),
          ),
        ),
      ),
      _Tekrarli(
        cizim: Cizim.arti,
        is_: artir,
        etiket: context.m('Artır', 'Increase'),
      ),
    ],
  );
}

class _Tekrarli extends StatefulWidget {
  final Cizim cizim;
  final VoidCallback? is_;
  final String etiket;
  const _Tekrarli({
    required this.cizim,
    required this.is_,
    required this.etiket,
  });
  @override
  State<_Tekrarli> createState() => _TekrarliState();
}

class _TekrarliState extends State<_Tekrarli> {
  bool _tut = false;

  Future<void> _basla() async {
    _tut = true;
    var ara = 140;
    while (_tut && mounted && widget.is_ != null) {
      Haptics.select();
      widget.is_!();
      await Future<void>.delayed(Duration(milliseconds: ara));
      ara = math.max(45, (ara * .9).round());
    }
  }

  @override
  Widget build(BuildContext context) => GestureDetector(
    onLongPressStart: widget.is_ == null ? null : (_) => _basla(),
    onLongPressEnd: (_) => _tut = false,
    onLongPressCancel: () => _tut = false,
    child: IkinciDugme(
      null,
      simge: Simge(widget.cizim, boy: 20, kalin: 2.4),
      en: 44,
      etiket: widget.etiket,
      dokun: widget.is_,
    ),
  );
}

// ─────────────────────────────────────────────────────────────────────────
// Satır, bölüm başlığı, boş hâl
// ─────────────────────────────────────────────────────────────────────────

/// Kart içindeki satır: solda resim ya da simge, ad ve altı, sağda değer/ok.
class Satir extends StatelessWidget {
  final Widget? bas;
  final String ad;
  final String? alt;
  final Widget? son;
  final String? deger;
  final bool ok;
  final VoidCallback? dokun;
  final bool cizgi;
  final double enAz;
  final Color adRenk;
  final TextDecoration? adCizgi;

  const Satir({
    super.key,
    this.bas,
    required this.ad,
    this.alt,
    this.son,
    this.deger,
    this.ok = false,
    this.dokun,
    this.cizgi = false,
    this.enAz = 60,
    this.adRenk = Renk.kemik,
    this.adCizgi,
  });

  @override
  Widget build(BuildContext context) {
    final ic = Container(
      constraints: BoxConstraints(minHeight: enAz),
      decoration: cizgi
          ? const BoxDecoration(
              border: Border(top: BorderSide(color: Color(0x12FFECD6))),
            )
          : null,
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          if (bas != null) ...[bas!, const SizedBox(width: 14)],
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.sayi(ad),
                  style: yazi(
                    16,
                    k: 560,
                    sat: 1.22,
                    renk: adRenk,
                    cizgi: adCizgi,
                  ),
                ),
                if (alt != null) ...[
                  const SizedBox(height: 2),
                  Text(context.sayi(alt!), style: ince(14)),
                ],
              ],
            ),
          ),
          if (deger != null) ...[
            const SizedBox(width: 12),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 150),
              child: Text(
                context.sayi(deger!),
                maxLines: 2,
                textAlign: TextAlign.end,
                overflow: TextOverflow.ellipsis,
                style: yazi(15, k: 600, renk: Renk.ikinci, sat: 1.2),
              ),
            ),
          ],
          if (son != null) ...[const SizedBox(width: 12), son!],
          if (ok) ...[
            const SizedBox(width: 6),
            const Simge(Cizim.ileri, boy: 20, renk: Renk.sonuk),
          ],
        ],
      ),
    );
    return dokun == null
        ? ic
        : Basilir(dokun: dokun, etiket: ad, gomul: 1, child: ic);
  }
}

/// Kartsız bölümün başlığı.
class BolumBasi extends StatelessWidget {
  final String ad;
  final String? alt;
  final String? eylem;
  final VoidCallback? dokun;
  const BolumBasi(this.ad, {super.key, this.alt, this.eylem, this.dokun});

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(Olcu.kenar, 28, Olcu.kenar, 0),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(context.sayi(ad), style: baslik(22)),
              if (alt != null) ...[
                const SizedBox(height: 4),
                Text(context.sayi(alt!), style: ince()),
              ],
            ],
          ),
        ),
        if (eylem != null)
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () {
              Haptics.tap();
              dokun?.call();
            },
            child: Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(16, 12, 0, 2),
              child: Text(
                context.sayi(eylem!),
                style: yazi(15, k: 650, renk: Renk.lila),
              ),
            ),
          ),
      ],
    ),
  );
}

// ─────────────────────────────────────────────────────────────────────────
// Yazı alanı
// ─────────────────────────────────────────────────────────────────────────

class YaziAlani extends StatelessWidget {
  final TextEditingController denetci;
  final String ipucu;
  final TextInputType? tur;
  final int satir;
  final bool odak;
  final ValueChanged<String>? degis;
  final VoidCallback? bitti;
  final List<TextInputFormatter>? bicim;
  final String? hata;
  final int? enCok;
  const YaziAlani({
    super.key,
    required this.denetci,
    this.ipucu = '',
    this.tur,
    this.satir = 1,
    this.odak = false,
    this.degis,
    this.bitti,
    this.bicim,
    this.hata,
    this.enCok,
  });

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      TextField(
        controller: denetci,
        keyboardType: tur,
        maxLines: satir,
        autofocus: odak,
        onChanged: degis,
        maxLength: enCok,
        onSubmitted: (_) => bitti?.call(),
        inputFormatters: bicim,
        cursorColor: Renk.lila,
        style: yazi(17, k: 560),
        decoration: InputDecoration(
          hintText: ipucu,
          counterText: '',
          hintStyle: yazi(17, renk: Renk.sonuk),
          filled: true,
          fillColor: const Color(0xFF12161D),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 15,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(Olcu.dugmeKose),
            borderSide: BorderSide(
              color: hata != null ? Renk.kizil : const Color(0x1FFFE8CC),
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(Olcu.dugmeKose),
            borderSide: BorderSide(
              color: hata != null ? Renk.kizil : const Color(0xFFA98BF2),
              width: 1.6,
            ),
          ),
        ),
      ),
      if (hata != null) ...[
        const SizedBox(height: 7),
        Text(hata!, style: yazi(14, k: 560, renk: Renk.kizil, sat: 1.3)),
      ],
    ],
  );
}

// ─────────────────────────────────────────────────────────────────────────
// Alt sayfa, onay ve haber
// ─────────────────────────────────────────────────────────────────────────

/// Aşağıdan gelen ağır yaprak. İçeriği kendi kaydırır; klavye payını verir.
Future<T?> yaprakAc<T>(
  BuildContext context, {
  required WidgetBuilder yap,
  String? baslikYazi,
  String? altYazi,
  EdgeInsetsGeometry ic = const EdgeInsets.symmetric(horizontal: Olcu.kenar),
}) => showModalBottomSheet<T>(
  context: context,
  isScrollControlled: true,
  useSafeArea: true,
  backgroundColor: Colors.transparent,
  barrierColor: const Color(0x9E06080C),
  elevation: 0,
  constraints: const BoxConstraints(maxWidth: Olcu.enGenis),
  sheetAnimationStyle: const AnimationStyle(
    duration: Hareket.orta,
    reverseDuration: Duration(milliseconds: 260),
    curve: Hareket.agir,
    reverseCurve: Curves.easeInCubic,
  ),
  builder: (c) => Padding(
    padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(c).bottom),
    child: ClipRRect(
      borderRadius: const BorderRadius.vertical(top: Radius.circular(26)),
      child: CustomPaint(
        painter: const YuzeyBoya(
          renkler: [Color(0xFF2A3341), Color(0xFF1C222D), Color(0xFF1A202A)],
          duraklar: [0, .5, 1],
          kose: 0,
          isik: .22,
          golge: 0,
          altKoyu: 0,
        ),
        child: SingleChildScrollView(
          physics: const ClampingScrollPhysics(),
          padding: EdgeInsets.only(
            bottom: math.max(22, MediaQuery.viewPaddingOf(c).bottom + 10),
          ),
          child: Padding(
            padding: ic,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 10),
                Center(
                  child: Container(
                    width: 38,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Renk.kemik.withValues(alpha: .22),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                if (baslikYazi != null) ...[
                  Text(c.sayi(baslikYazi), style: baslik(25)),
                  if (altYazi != null) ...[
                    const SizedBox(height: 6),
                    Text(c.sayi(altYazi), style: ince(16)),
                  ],
                  const SizedBox(height: 18),
                ],
                Builder(builder: yap),
              ],
            ),
          ),
        ),
      ),
    ),
  ),
);

/// Evet/hayır sorusu. Silen eylemde [sil] true: düğme kızıl yazılır.
Future<bool> onayAl(
  BuildContext context, {
  required String soru,
  String? aciklama,
  required String evet,
  String? hayir,
  bool sil = false,
}) async =>
    await yaprakAc<bool>(
      context,
      baslikYazi: soru,
      altYazi: aciklama,
      yap: (c) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          sil
              ? Basilir(
                  dokun: () => Navigator.pop(c, true),
                  etiket: evet,
                  child: CustomPaint(
                    painter: const YuzeyBoya(
                      renkler: [Color(0xFF3A2A2C), Color(0xFF332426)],
                      duraklar: null,
                      kose: Olcu.dugmeKose,
                      isik: .16,
                      golge: 0,
                    ),
                    child: Container(
                      height: 56,
                      alignment: Alignment.center,
                      child: Text(
                        c.sayi(evet),
                        style: yazi(17, k: 700, renk: const Color(0xFFF0A192)),
                      ),
                    ),
                  ),
                )
              : AnaDugme(evet, dokun: () => Navigator.pop(c, true)),
          const SizedBox(height: 6),
          VazgecDugmesi(
            yazi_: hayir ?? c.m('Vazgeç', 'Cancel'),
            dokun: () => Navigator.pop(c, false),
          ),
        ],
      ),
    ) ??
    false;

/// Yüzeyi olmayan üçüncü eylem.
class VazgecDugmesi extends StatelessWidget {
  final String yazi_;
  final VoidCallback dokun;
  const VazgecDugmesi({super.key, required this.yazi_, required this.dokun});
  @override
  Widget build(BuildContext context) => Basilir(
    dokun: dokun,
    etiket: yazi_,
    child: SizedBox(
      height: 48,
      child: Center(
        child: Text(yazi_, style: yazi(16, k: 600, renk: Renk.ikinci)),
      ),
    ),
  );
}

OverlayEntry? _haberGirdi;

/// Kısa haber: kemik bir plaka alttan ağırca gelir, 2,3 saniyede gider.
/// Açık yaprağın da üstünde görünsün diye kök katmana çizilir.
void haberVer(BuildContext context, String metin, {double alt = 92}) {
  final kat = Overlay.maybeOf(context, rootOverlay: true);
  if (kat == null) return;
  _haberGirdi?.remove();
  late final OverlayEntry g;
  g = OverlayEntry(
    builder: (_) => _Haber(
      metin: metin,
      alt: alt,
      bitti: () {
        if (_haberGirdi == g) {
          g.remove();
          _haberGirdi = null;
        }
      },
    ),
  );
  _haberGirdi = g;
  kat.insert(g);
}

class _Haber extends StatefulWidget {
  final String metin;
  final double alt;
  final VoidCallback bitti;
  const _Haber({required this.metin, required this.alt, required this.bitti});
  @override
  State<_Haber> createState() => _HaberState();
}

class _HaberState extends State<_Haber> with SingleTickerProviderStateMixin {
  late final AnimationController _c;
  @override
  void initState() {
    super.initState();
    _c = AnimationController(
      vsync: this,
      duration: Hareket.orta,
      reverseDuration: Hareket.kisa,
    );
    _oyna();
  }

  Future<void> _oyna() async {
    await _c.forward();
    await Future<void>.delayed(const Duration(milliseconds: 2300));
    if (!mounted) return;
    await _c.reverse();
    widget.bitti();
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final e = CurvedAnimation(parent: _c, curve: Hareket.agir);
    return Positioned(
      left: 24,
      right: 24,
      bottom: widget.alt + MediaQuery.viewPaddingOf(context).bottom,
      child: IgnorePointer(
        child: AnimatedBuilder(
          animation: e,
          builder: (_, c) => Opacity(
            opacity: _c.value.clamp(0, 1),
            child: Transform.translate(
              offset: Offset(0, 24 * (1 - e.value)),
              child: c,
            ),
          ),
          child: Center(
            child: Material(
              type: MaterialType.transparency,
              child: Semantics(
                liveRegion: true,
                child: CustomPaint(
                  painter: const YuzeyBoya(
                    renkler: [Color(0xFFFBF6EC), Color(0xFFE6DCCA)],
                    duraklar: null,
                    kose: 14,
                    isik: .9,
                    golge: .5,
                    altKoyu: .2,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 13,
                    ),
                    child: Text(
                      context.sayi(widget.metin),
                      textAlign: TextAlign.center,
                      style: yazi(15, k: 650, renk: Renk.murekkep, sat: 1.25),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────
// Sayfa ve geçişler
// ─────────────────────────────────────────────────────────────────────────

/// Tam ekran sahneler (Ölç, Antrenman, Paywall): yeni sahne ağırca yükselip
/// belirir, alttaki sahne hafif küçülüp kararır.
class SahneYolu<T> extends PageRouteBuilder<T> {
  SahneYolu({required WidgetBuilder yap, super.settings})
    : super(
        opaque: true,
        transitionDuration: const Duration(milliseconds: 460),
        reverseTransitionDuration: const Duration(milliseconds: 320),
        pageBuilder: (c, _, _) => yap(c),
        transitionsBuilder: (_, a, b, cocuk) {
          final e = CurvedAnimation(
            parent: a,
            curve: Hareket.agir,
            reverseCurve: Curves.easeInCubic,
          );
          return FadeTransition(
            opacity: CurvedAnimation(
              parent: a,
              curve: const Interval(0, .6, curve: Curves.easeOut),
              reverseCurve: const Interval(0, .8, curve: Curves.easeIn),
            ),
            child: AnimatedBuilder(
              animation: e,
              builder: (_, c) => Transform.translate(
                offset: Offset(0, 26 * (1 - e.value)),
                child: c,
              ),
              child: cocuk,
            ),
          );
        },
      );
}

/// İç sayfaların ortak iskeleti: üstte ufuk (gök görseli, başlık, alt yazı),
/// altında kayan içerik. Kaydırınca başlık ince şeride iner.
class AltSayfa extends StatefulWidget {
  final String ad;
  final String? alt;

  /// Hazır sliver'lar; tek çocuklar [SliverToBoxAdapter] ile sarılır.
  final List<Widget> dilimler;
  final Widget? sag;

  /// Ekranın dibinde sabit duran düğme alanı.
  final Widget? dip;
  final String gorsel;
  final bool geriVar;
  final ScrollController? kaydir;

  /// Sekme çubuğunun üstünde mi duruyor (sekme sayfaları için).
  final bool sekmeli;
  final Widget? ufukAlti;

  const AltSayfa({
    super.key,
    required this.ad,
    this.alt,
    required this.dilimler,
    this.sag,
    this.dip,
    this.gorsel = 'assets/gokyuzu/levha-ikindi.webp',
    this.geriVar = true,
    this.kaydir,
    this.sekmeli = false,
    this.ufukAlti,
  });

  @override
  State<AltSayfa> createState() => _AltSayfaState();
}

class _AltSayfaState extends State<AltSayfa> {
  late final ScrollController _k;
  final _y = ValueNotifier<double>(0);

  @override
  void initState() {
    super.initState();
    _k = widget.kaydir ?? ScrollController();
    _k.addListener(_oku);
  }

  void _oku() {
    if (_k.hasClients) _y.value = _k.positions.last.pixels;
  }

  @override
  void dispose() {
    _k.removeListener(_oku);
    if (widget.kaydir == null) _k.dispose();
    _y.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ust = MediaQuery.viewPaddingOf(context).top;
    final altPay = MediaQuery.viewPaddingOf(context).bottom;
    final yan = math.max(
      0.0,
      (MediaQuery.sizeOf(context).width - Olcu.enGenis) / 2,
    );
    final govde = CustomScrollView(
      controller: _k,
      slivers: [
        SliverToBoxAdapter(
          child: _Ufuk(
            ad: widget.ad,
            alt: widget.alt,
            gorsel: widget.gorsel,
            ust: ust,
            y: _y,
            yan: yan,
            ek: widget.ufukAlti,
          ),
        ),
        if (yan > 0)
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: yan),
            sliver: SliverMainAxisGroup(slivers: widget.dilimler),
          )
        else
          ...widget.dilimler,
        SliverToBoxAdapter(
          child: SizedBox(
            height:
                (widget.sekmeli ? Olcu.sekme + 24 : 28) +
                altPay +
                (widget.dip != null ? 84 : 0),
          ),
        ),
      ],
    );
    return Scaffold(
      backgroundColor: Renk.zemin,
      resizeToAvoidBottomInset: !widget.sekmeli,
      body: Stack(
        children: [
          Positioned.fill(child: govde),
          _UstSerit(ad: widget.ad, y: _y, ust: ust),
          Positioned(
            left: 12 + yan,
            right: 12 + yan,
            top: ust + 4,
            child: Row(
              children: [
                if (widget.geriVar)
                  YuvarlakDugme(
                    Cizim.geri,
                    etiket: context.m('Geri', 'Back'),
                    dokun: () => Navigator.maybePop(context),
                  ),
                const Spacer(),
                ?widget.sag,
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

/// Dibe sabit düğmenin altındaki, içeriği yavaşça örten alan.
class DipAlan extends StatelessWidget {
  final Widget child;

  /// Düğmenin üstündeki karartma payı. Üstünde yazı duran dip alan daha geniş
  /// ister ki yazı arkadaki görsele düşmesin.
  final double ust;
  const DipAlan({super.key, required this.child, this.ust = 22});
  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: const BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Color(0x000F131A), Color(0xE60F131A), Renk.zemin],
        stops: [0, .17, .3],
      ),
    ),
    child: Center(
      heightFactor: 1,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: Olcu.enGenis),
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            Olcu.kenar,
            ust,
            Olcu.kenar,
            math.max(16, MediaQuery.viewPaddingOf(context).bottom + 8),
          ),
          child: child,
        ),
      ),
    ),
  );
}

class _Ufuk extends StatelessWidget {
  final String ad;
  final String? alt;
  final String gorsel;
  final double ust;
  final ValueNotifier<double> y;
  final double yan;
  final Widget? ek;
  const _Ufuk({
    required this.ad,
    required this.alt,
    required this.gorsel,
    required this.ust,
    required this.y,
    required this.yan,
    this.ek,
  });

  @override
  Widget build(BuildContext context) => ClipRect(
    child: Stack(
      children: [
        // Gök sayfadan yavaş kayar ve sayfa yükseldikçe söner.
        Positioned.fill(
          child: ValueListenableBuilder<double>(
            valueListenable: y,
            builder: (_, v, resim) => Transform.translate(
              offset: Offset(0, v.clamp(-80.0, 200.0) * .35),
              child: resim,
            ),
            child: ShaderMask(
              shaderCallback: (r) => const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.white, Colors.white, Color(0x00FFFFFF)],
                stops: [0, .42, 1],
              ).createShader(r),
              blendMode: BlendMode.dstIn,
              child: Image.asset(
                gorsel,
                fit: BoxFit.cover,
                alignment: const Alignment(0, .1),
                gaplessPlayback: true,
                excludeFromSemantics: true,
              ),
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.fromLTRB(
            Olcu.kenar + yan,
            ust + 58,
            Olcu.kenar + yan,
            16,
          ),
          child: SizedBox(
            width: double.infinity,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: AlignmentDirectional.centerStart,
                  child: Text(
                    context.sayi(ad),
                    // Arapça harfin kuyruğu satırın altına iner.
                    style: dar(
                      ad.length > 14 ? 42 : 54,
                      sat: context.sagdan ? 1.16 : 1,
                    ),
                  ),
                ),
                if (alt != null) ...[
                  const SizedBox(height: 7),
                  Text(context.sayi(alt!), style: yazi(16, k: 560, sat: 1.3)),
                ],
                if (ek != null) ...[const SizedBox(height: 14), ek!],
              ],
            ),
          ),
        ),
      ],
    ),
  );
}

class _UstSerit extends StatelessWidget {
  final String ad;
  final ValueNotifier<double> y;
  final double ust;
  const _UstSerit({required this.ad, required this.y, required this.ust});

  @override
  Widget build(BuildContext context) => Positioned(
    left: 0,
    right: 0,
    top: 0,
    child: IgnorePointer(
      child: ValueListenableBuilder<double>(
        valueListenable: y,
        builder: (_, v, _) {
          final g = yumusak(v, 6, 60);
          final a = yumusak(v, 70, 110);
          return SizedBox(
            height: ust + 62,
            child: DecoratedBox(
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
                child: Opacity(
                  opacity: a,
                  child: Center(
                    child: TekSatir(
                      ad,
                      baslik(19),
                      yer: AlignmentDirectional.center,
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    ),
  );
}

/// Tek çocuğu sliver yapan kısayol.
SliverToBoxAdapter dilim(Widget c) => SliverToBoxAdapter(child: c);

/// Boş hâl: ne olmadığını ve ilk adımı söyler.
class BosHal extends StatelessWidget {
  final String ad;
  final String alt;
  final String? eylem;
  final VoidCallback? dokun;
  final Widget? resim;
  const BosHal({
    super.key,
    required this.ad,
    required this.alt,
    this.eylem,
    this.dokun,
    this.resim,
  });
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(Olcu.kenar, 26, Olcu.kenar, 10),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (resim != null) ...[resim!, const SizedBox(height: 18)],
        Text(context.sayi(ad), style: baslik(24)),
        const SizedBox(height: 6),
        Text(context.sayi(alt), style: ince(16)),
        if (eylem != null) ...[
          const SizedBox(height: 18),
          AnaDugme(eylem!, dokun: dokun),
        ],
      ],
    ),
  );
}
