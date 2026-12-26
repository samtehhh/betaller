import 'dart:async';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/app_provider.dart';
import '../../utils/num_format.dart';
import '../../utils/units.dart';
import '../depo.dart';
import '../parcalar.dart';
import '../sahne.dart';
import '../tema.dart';
import 'ben_aile_yaprak.dart';
import '../gun.dart';

class AileKisi {
  /// anne, baba, sen, kardes0...
  final String kimlik;
  final String ad;
  final double cm;

  /// Boyu bilinmeyen anne ya da baba: çizimde yeri boş durur.
  final bool belirsiz;
  const AileKisi(this.kimlik, this.ad, this.cm, {this.belirsiz = false});
  bool get sen => kimlik == 'sen';
}

/// Aile boylarının ekrandaki hâli. − / + basılı tutulurken her adımda değil,
/// parmak durunca kaydeder.
class AileTaslak extends ChangeNotifier {
  AileTaslak(this._p, this._kuruldu) {
    _p.addListener(_dis);
    Depo.i.addListener(_dis);
  }
  final AppProvider _p;

  /// Kayıt oturduktan sonra (bildirim metinleri tahmini kullanır).
  final VoidCallback _kuruldu;
  final _yeni = <String, double>{};
  Timer? _yaz, _kur;

  void _dis() {
    if (_yeni.isEmpty) notifyListeners();
  }

  List<AileKisi> liste(BuildContext c) {
    final pr = _p.profile;
    final l = <AileKisi>[
      if (pr != null) ...[
        AileKisi(
          'anne',
          c.m('Annen', 'Mom'),
          _yeni['anne'] ?? pr.motherHeight,
          belirsiz: pr.motherHeightUnknown && !_yeni.containsKey('anne'),
        ),
        AileKisi(
          'baba',
          c.m('Baban', 'Dad'),
          _yeni['baba'] ?? pr.fatherHeight,
          belirsiz: pr.fatherHeightUnknown && !_yeni.containsKey('baba'),
        ),
        AileKisi('sen', c.m('Sen', 'You'), _p.latestHeight),
      ],
      for (final (i, k) in Depo.i.kardesler.indexed)
        AileKisi(
          'kardes$i',
          '${k['ad'] ?? ''}'.trim().isEmpty
              ? c.m('Kardeşin', 'Sibling')
              : '${k['ad']}',
          _yeni['kardes$i'] ?? (k['boy'] as num?)?.toDouble() ?? 150,
        ),
    ];
    return l;
  }

  double? _simdiki(String k) {
    if (_yeni[k] case final v?) return v;
    final pr = _p.profile;
    if (k == 'anne') return pr?.motherHeight;
    if (k == 'baba') return pr?.fatherHeight;
    final i = int.tryParse(k.substring(6));
    final l = Depo.i.kardesler;
    return i == null || i >= l.length
        ? null
        : (l[i]['boy'] as num?)?.toDouble();
  }

  void adim(String k, int yon) {
    final v = _simdiki(k);
    if (v == null) return;
    final y = _p.units.imperialHeight
        ? ((v / UnitPrefs.cmPerInch * 2).round() + yon) /
              2 *
              UnitPrefs.cmPerInch
        : (v.round() + yon).toDouble();
    _yeni[k] = y.clamp(k.startsWith('kardes') ? 45.0 : 120.0, 230.0);
    notifyListeners();
    _yaz?.cancel();
    _yaz = Timer(const Duration(milliseconds: 380), kaydet);
  }

  void kaydet() {
    _yaz?.cancel();
    if (_yeni.isEmpty) return;
    final y = Map.of(_yeni);
    _yeni.clear();
    final pr = _p.profile;
    final kardes = [
      for (final (i, k) in Depo.i.kardesler.indexed)
        {...k, 'boy': ?y['kardes$i']},
    ];
    if (y.keys.any((k) => k.startsWith('kardes'))) Depo.i.kardeslerYaz(kardes);
    if (pr != null && (y.containsKey('anne') || y.containsKey('baba'))) {
      _p.updateProfile(
        pr.copyWith(
          motherHeight: y['anne'],
          fatherHeight: y['baba'],
          motherHeightUnknown: y.containsKey('anne') ? false : null,
          fatherHeightUnknown: y.containsKey('baba') ? false : null,
        ),
      );
      _kur?.cancel();
      _kur = Timer(const Duration(seconds: 2), _kuruldu);
    }
  }

  @override
  void dispose() {
    _p.removeListener(_dis);
    Depo.i.removeListener(_dis);
    kaydet();
    _kur?.cancel();
    super.dispose();
  }
}

/// "164" ya da "5'8½"
String boyKisa(UnitPrefs u, double cm) => u.imperialHeight
    ? u.formatHeight(cm)
    : (cm - cm.round()).abs() < .05
    ? '${cm.round()}'
    : cm.fixedL(1);

// ─────────────────────────────────────────────────────────────────────────
// Çizim
// ─────────────────────────────────────────────────────────────────────────

/// Aile, ufukta yan yana duran direkler. Hepsi aynı ölçekte: boya kuşakları
/// 10 cm (inçte 4 inç) ve herkeste aynı hizada. Senin direğin boyalı.
class AileCizimi extends StatefulWidget {
  final AileTaslak taslak;
  final double yuk;
  const AileCizimi(this.taslak, {super.key, this.yuk = 236});
  @override
  State<AileCizimi> createState() => _AileCizimiState();
}

class _AileCizimiState extends State<AileCizimi>
    with SingleTickerProviderStateMixin {
  static ui.Image? _boya, _golge, _parla;
  late final _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1000),
  );
  var _bas = <String, double>{};
  var _son = <String, double>{};
  bool _ilk = true;

  @override
  void initState() {
    super.initState();
    _resim();
  }

  Future<void> _resim() async {
    if (_boya == null) {
      try {
        final l = await Future.wait([
          SahneResimleri.coz('assets/gokyuzu/direk-boya.webp', 186),
          SahneResimleri.coz('assets/gokyuzu/direk-golge.png', 372),
          SahneResimleri.coz('assets/gokyuzu/direk-parla.png', 372),
        ]);
        _boya = l[0];
        _golge = l[1];
        _parla = l[2];
      } catch (_) {}
    }
    if (mounted) {
      setState(() {});
      _c.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  double _deger(String k, int sira) {
    final a = _bas[k], b = _son[k]!;
    if (_ilk) {
      final t = Hareket.agir.transform(
        ((_c.value - sira * .06) / .7).clamp(0.0, 1.0),
      );
      return b - 46 * (1 - t);
    }
    return a == null
        ? b - 46 * (1 - Hareket.agir.transform(_c.value))
        : a + (b - a) * Hareket.agir.transform(_c.value);
  }

  @override
  Widget build(BuildContext context) {
    final u = context.select<AppProvider, UnitPrefs>((p) => p.units);
    return ListenableBuilder(
      listenable: widget.taslak,
      builder: (context, _) {
        final l = widget.taslak.liste(context)
          ..sort((a, b) => a.cm.compareTo(b.cm));
        final hedef = {for (final k in l) k.kimlik: k.cm};
        final degisti =
            _son.isNotEmpty &&
            (hedef.length != _son.length ||
                hedef.entries.any((e) => _son[e.key] != e.value));
        if (_son.isEmpty) {
          _son = hedef;
        } else if (degisti) {
          final simdi = {
            for (final (i, k) in _son.keys.indexed) k: _deger(k, i),
          };
          _bas = simdi;
          _son = hedef;
          _ilk = false;
          _c.duration = Hareket.orta;
          _c.forward(from: 0);
        }
        return Semantics(
          label: [
            for (final k in l)
              k.belirsiz ? k.ad : '${k.ad} ${u.formatHeight(k.cm)}',
          ].join(virgul(context)),
          child: RepaintBoundary(
            child: CustomPaint(
              size: Size(double.infinity, widget.yuk),
              painter: _AileBoya(
                l: l,
                deger: _deger,
                u: u,
                resimler: (_boya, _golge, _parla),
                gir: _c,
              ),
            ),
          ),
        );
      },
    );
  }
}

class _AileBoya extends CustomPainter {
  final List<AileKisi> l;
  final double Function(String k, int sira) deger;
  final UnitPrefs u;
  final (ui.Image?, ui.Image?, ui.Image?) resimler;
  _AileBoya({
    required this.l,
    required this.deger,
    required this.u,
    required this.resimler,
    required Listenable gir,
  }) : super(repaint: gir);

  @override
  void paint(Canvas canvas, Size s) {
    if (l.isEmpty) return;
    final v = [for (final (i, k) in l.indexed) deger(k.kimlik, i)];
    final enUzun = v.reduce(math.max), enKisa = v.reduce(math.min);
    const ust = 38.0, adPay = 30.0;
    final taban = s.height - adPay;
    // En kısanın da en az 60 px direği görünsün.
    final cm = ((taban - ust - 62) / math.max(8, enUzun - enKisa)).clamp(
      1.0,
      4.6,
    );
    double y(double b) => ust + (enUzun - b) * cm;

    final n = l.length;
    final w = math.min(40.0, s.width / (n * 1.55));
    final ara = n == 1 ? 0.0 : math.min(58.0, (s.width - 12 - n * w) / (n - 1));
    final sol = (s.width - n * w - (n - 1) * ara) / 2;

    // Senin boyun ötekilerin yanında nereye geliyor.
    final ben = l.indexWhere((k) => k.sen);
    if (ben >= 0 && n > 1) {
      final by = y(v[ben]);
      final p = Paint()
        ..color = Renk.lila.withValues(alpha: .9)
        ..strokeWidth = 1.8
        ..strokeCap = StrokeCap.round;
      for (var x = 4.0; x < s.width - 4; x += 7) {
        // Çizgi başkasının sayısının içinden geçmesin.
        var dolu = false;
        for (var i = 0; i < n && !dolu; i++) {
          final u0 = y(v[i]) - 6;
          dolu =
              by > u0 - 26 &&
              by < u0 + 6 &&
              (x - (sol + i * (w + ara) + w / 2)).abs() < 25;
        }
        if (dolu) continue;
        canvas.drawLine(Offset(x, by), Offset(x + 1.6, by), p);
      }
    }

    for (var i = 0; i < n; i++) {
      final k = l[i];
      final x = sol + i * (w + ara);
      final r = Rect.fromLTRB(x, y(v[i]), x + w, taban + 2);
      if (!k.belirsiz) {
        canvas.drawRect(
          r.shift(const Offset(-10, 8)),
          Paint()
            ..color = const Color(0x73000000)
            ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 9),
        );
      }
      if (k.belirsiz) {
        _bos(canvas, r);
      } else if (k.sen) {
        _direk(canvas, r, v[i], cm);
      } else {
        _celik(canvas, r, v[i], cm);
      }
    }
    // Ayaklar ufkun karanlığına girer: direkler burada başlamaz.
    final perde = Rect.fromLTRB(
      -Olcu.kenar * 2,
      taban - 54,
      s.width + Olcu.kenar * 2,
      s.height + 8,
    );
    canvas.drawRect(
      perde,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0x000F131A), Color(0xB30F131A), //
            Color(0xF20F131A), Renk.zemin,
          ],
          stops: [0, .36, .58, 1],
        ).createShader(perde),
    );
    for (var i = 0; i < n; i++) {
      final k = l[i];
      final x = sol + i * (w + ara) + w / 2;
      _metin(
        canvas,
        k.belirsiz
            ? '?'
            : k.sen
            ? (u.imperialHeight ? u.formatHeight(v[i]) : v[i].fixedL(1))
            // Hareket sırasında sayı tam santimlerle akar.
            : boyKisa(
                u,
                (v[i] - k.cm).abs() < .5 ? k.cm : v[i].roundToDouble(),
              ),
        x,
        y(v[i]) - 6,
        dar(k.sen ? 29 : 23, renk: Renk.kemik),
        w + ara - 4,
        alttan: true,
      );
      _metin(
        canvas,
        k.ad,
        x,
        taban + 9,
        yazi(
          14,
          k: k.sen ? 750 : 560,
          renk: k.sen ? Renk.kemik : Renk.ikinci,
          sat: 1.1,
        ),
        w + ara - 2,
      );
    }
  }

  void _direk(Canvas c, Rect r, double ilk, double cm) {
    final im = resimler.$1;
    c.save();
    c.clipRRect(
      RRect.fromRectAndCorners(
        r,
        topLeft: const Radius.circular(3),
        topRight: const Radius.circular(3),
      ),
    );
    final bant = u.imperialHeight ? 4 * UnitPrefs.cmPerInch : 10.0;
    if (im != null) {
      final bh = cm * bant, h = bh * 6;
      var no = ((ilk / bant).ceil() + 5) ~/ 6 * 6 + 1;
      for (
        var y = r.top - (no * bant - ilk) * cm;
        y < r.bottom;
        y += h, no -= 6
      ) {
        if (y + h <= r.top) continue;
        c.drawImageRect(
          im,
          Offset.zero & Size(im.width.toDouble(), im.height.toDouble()),
          Rect.fromLTWH(r.left, y, r.width, h + .4),
          Paint()..filterQuality = FilterQuality.medium,
        );
      }
    } else {
      c.drawRect(r, Paint()..color = Renk.kemik);
    }
    _hacim(c, r, 1);
    c.restore();
    c.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(r.left - 5, r.top - 2, r.width + 10, 4),
        const Radius.circular(2),
      ),
      Paint()..color = Renk.mor2,
    );
  }

  void _celik(Canvas c, Rect r, double ilk, double cm) {
    c.save();
    c.clipRRect(
      RRect.fromRectAndCorners(
        r,
        topLeft: const Radius.circular(3),
        topRight: const Radius.circular(3),
      ),
    );
    c.drawRect(r, Paint()..color = const Color(0xFF465063));
    // Kuşaklar aynı hizada, yalnız boyasız.
    final bant = u.imperialHeight ? 4 * UnitPrefs.cmPerInch : 10.0;
    for (var b = (ilk / bant).ceil(); b * bant > ilk - 200; b--) {
      final y = r.top + (ilk - b * bant) * cm;
      if (y > r.bottom) break;
      if (b.isEven) {
        c.drawRect(
          Rect.fromLTWH(r.left, y, r.width, bant * cm),
          Paint()..color = const Color(0xFF39424F),
        );
      }
    }
    _hacim(c, r, .6);
    c.restore();
  }

  void _hacim(Canvas c, Rect r, double parla) {
    final (_, g, p) = resimler;
    for (final (im, o) in [(g, 1.0), (p, parla)]) {
      if (im == null) continue;
      c.drawImageRect(
        im,
        Offset.zero & Size(im.width.toDouble(), im.height.toDouble()),
        r,
        Paint()
          ..filterQuality = FilterQuality.medium
          ..color = Color.fromRGBO(0, 0, 0, o),
      );
    }
  }

  void _bos(Canvas c, Rect r) {
    final p = Paint()
      ..color = Renk.kemik.withValues(alpha: .55)
      ..strokeWidth = 1.6;
    for (var y = r.top; y < r.bottom; y += 9) {
      c.drawLine(Offset(r.left + 1, y), Offset(r.left + 1, y + 5), p);
      c.drawLine(Offset(r.right - 1, y), Offset(r.right - 1, y + 5), p);
    }
    for (var x = r.left; x < r.right - 3; x += 9) {
      c.drawLine(Offset(x, r.top), Offset(x + 5, r.top), p);
    }
  }

  static void _metin(
    Canvas c,
    String s,
    double x,
    double y,
    TextStyle stil,
    double en, {
    bool alttan = false,
  }) {
    TextPainter ciz(double kat) => TextPainter(
      text: TextSpan(
        text: s,
        style: stil.copyWith(
          fontSize: stil.fontSize! * kat,
          shadows: const [Shadow(color: Color(0x990F131A), blurRadius: 7)],
        ),
      ),
      textDirection: yaziYonu(s),
      maxLines: 1,
      ellipsis: alttan ? null : '…',
    )..layout(maxWidth: alttan ? double.infinity : math.max(26, en));
    var t = ciz(1);
    // Kalabalık ailede sayı kesilmez, küçülür.
    if (alttan && t.width > en) {
      final kat = en / t.width;
      t.dispose();
      t = ciz(kat);
    }
    t.paint(c, Offset(x - t.width / 2, alttan ? y - t.height : y));
    t.dispose();
  }

  @override
  bool shouldRepaint(_AileBoya e) => true;
}

/// "Emre senden 2,6 cm uzun, annen 3,4 cm kısa."
String? aileCumlesi(BuildContext c, List<AileKisi> l, UnitPrefs u) {
  final ben = l.where((k) => k.sen).firstOrNull;
  if (ben == null) return null;
  final o = l.where((k) => !k.sen && !k.belirsiz).toList()
    ..sort((a, b) => a.cm.compareTo(b.cm));
  final ustte = o.where((k) => k.cm - ben.cm > .05).firstOrNull;
  final altta = o.where((k) => ben.cm - k.cm > .05).lastOrNull;
  String f(AileKisi k) =>
      u.formatHeightAmount((k.cm - ben.cm).abs()).replaceAll(' ', '\u00A0');
  String kucuk(AileKisi k) =>
      k.kimlik.startsWith('kardes') ? k.ad : adKucuk(c, k.ad);
  if (ustte != null && altta != null) {
    return c.m(
      '${ustte.ad} senden ${f(ustte)} uzun, ${kucuk(altta)} ${f(altta)} kısa.',
      '{0} is {1} taller than you, {2} {3} shorter.',
      [ustte.ad, f(ustte), kucuk(altta), f(altta)],
    );
  }
  if (ustte != null) {
    return c.m(
      '${ustte.ad} senden ${f(ustte)} uzun.',
      '{0} is {1} taller than you.',
      [ustte.ad, f(ustte)],
    );
  }
  if (altta != null) {
    return c.m(
      'Ailenin en uzunu sensin. ${altta.ad} senden ${f(altta)} kısa.',
      'You\'re the tallest at home. {0} is {1} shorter.',
      [altta.ad, f(altta)],
    );
  }
  return null;
}

// ─────────────────────────────────────────────────────────────────────────
// Kart ve yapraklar
// ─────────────────────────────────────────────────────────────────────────

class AileKarti extends StatelessWidget {
  final AileTaslak taslak;
  const AileKarti(this.taslak, {super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.watch<AppProvider>();
    final u = p.units;
    return ListenableBuilder(
      listenable: taslak,
      builder: (context, _) {
        final l = taslak.liste(context);
        final soz = aileCumlesi(context, l, u);
        final kardes = Depo.i.kardesler;
        final otekiler = l.where((k) => !k.sen).toList();
        return Kart(
          ic: const EdgeInsets.fromLTRB(18, 18, 18, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(context.m('Ailenin boyu', 'Your family'), style: baslik(22)),
              if (soz != null) ...[
                const SizedBox(height: 4),
                Text(context.sayi(soz), style: ince()),
              ],
              const SizedBox(height: 6),
              for (final k in otekiler) _satir(context, k, u, kardes),
              const SizedBox(height: 10),
              Row(
                children: [
                  if (kardes.length < 5)
                    IkinciDugme(
                      context.m('Kardeş ekle', 'Add sibling'),
                      simge: const Simge(Cizim.arti, boy: 17, kalin: 2.3),
                      dokun: () => kardesYapragi(context),
                    ),
                  const SizedBox(width: 14),
                  if ((p.profile?.age ?? 30) < 21)
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            context.m('Bu boylarla tahminin', 'Your estimate'),
                            textAlign: TextAlign.end,
                            style: yazi(
                              13,
                              k: 560,
                              renk: Renk.ikinci,
                              sat: 1.15,
                            ),
                          ),
                          const SizedBox(height: 3),
                          FittedBox(
                            fit: BoxFit.scaleDown,
                            alignment: AlignmentDirectional.centerEnd,
                            child: SayanSayi(
                              p.potentialHeight,
                              bicim: u.formatHeight,
                              stil: dar(23),
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _satir(
    BuildContext context,
    AileKisi k,
    UnitPrefs u,
    List<Map<String, dynamic>> kardes,
  ) {
    final i = k.kimlik.startsWith('kardes')
        ? int.parse(k.kimlik.substring(6))
        : null;
    final yas = i == null ? null : (kardes[i]['yas'] as num?)?.toInt();
    void ac() => i == null
        ? ebeveynYapragi(context, baba: k.kimlik == 'baba')
        : kardesYapragi(context, sira: i);
    return Container(
      constraints: const BoxConstraints(minHeight: 60),
      child: Row(
        children: [
          Expanded(
            child: Basilir(
              dokun: ac,
              gomul: 1,
              etiket: k.ad,
              child: Container(
                constraints: const BoxConstraints(minHeight: 48),
                alignment: AlignmentDirectional.centerStart,
                child: Text(
                  context.sayi(yas == null ? k.ad : '${k.ad}, $yas'),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: yazi(16, k: 560, sat: 1.2),
                ),
              ),
            ),
          ),
          if (k.belirsiz)
            IkinciDugme(context.m('Boyunu yaz', 'Add height'), dokun: ac)
          else
            ArtiEksi(
              deger: boyKisa(u, k.cm),
              en: u.imperialHeight ? 92 : 72,
              yaz: ac,
              azalt: () => taslak.adim(k.kimlik, -1),
              artir: () => taslak.adim(k.kimlik, 1),
            ),
        ],
      ),
    );
  }
}
