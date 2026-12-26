import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/app_provider.dart';
import '../../utils/num_format.dart';
import '../../utils/saat.dart';
import '../depo.dart';
import '../eylem.dart';
import '../gun.dart';
import '../parcalar.dart';
import '../tema.dart';
import '../yollar.dart';
import 'boyum_bolum.dart' show bosluksuz;
import 'olc_direk.dart';
import 'olc_sonuc.dart' show isaretli;
import 'olc_yaz.dart';

export 'olcumler_gecmis.dart';

/// Bütün ölçümler: her biri direğin üstünde kendi yerinde boyalı bir çizgi.
/// Direk gerçek ölçekli; satırlar çizgilerine bağlı, sığmayan açılır.
class OlcumlerEkrani extends StatefulWidget {
  const OlcumlerEkrani({super.key});
  @override
  State<OlcumlerEkrani> createState() => _OlcumlerEkraniState();
}

class _Kayit {
  final String gun;
  final DateTime t;
  final double cm;

  /// Bir öncekine göre fark; ilk ölçümde null.
  final double? fark;

  /// O gün yapılan ölçümler (dakika, cm), erkenden geçe.
  final List<(int?, double)> hepsi;
  const _Kayit(this.gun, this.t, this.cm, this.fark, this.hepsi);

  int? get dakika => hepsi.last.$1 ?? Depo.i.olcumSaati(gun);
  bool get cok => hepsi.length > 1;
}

/// Çizgilerin ve satırların yerleri.
class _Yer {
  static const satir = 66.0, ust = 40.0;
  final double cm, enUst, yuk;
  final Map<String, double> cizgi, orta;
  const _Yer(this.cm, this.enUst, this.yuk, this.cizgi, this.orta);

  factory _Yer.kur(List<_Kayit> l) {
    final cok = l.map((k) => k.cm).reduce(math.max);
    final az = l.map((k) => k.cm).reduce(math.min);
    final n = l.length;
    final cm = cok - az < .05
        ? 60.0
        : ((n - 1) * satir * 1.04 / (cok - az)).clamp(
            9.0,
            n > 8 ? 900.0 : 110.0,
          );
    double y(double h) => ust + (cok - h) * cm;
    // Satırlar çizgisine en yakın yerde, sıraları bozulmadan ve en az bir
    // satır arayla: ardışık öbeklerin ortalaması.
    final obek = <(double, int)>[];
    for (var i = 0; i < n; i++) {
      var o = (y(l[i].cm) - i * satir, 1);
      while (obek.isNotEmpty && obek.last.$1 > o.$1) {
        final s = obek.removeLast();
        o = ((s.$1 * s.$2 + o.$1 * o.$2) / (s.$2 + o.$2), s.$2 + o.$2);
      }
      obek.add(o);
    }
    final orta = <String, double>{};
    var i = 0;
    for (final (t, k) in obek) {
      for (var j = 0; j < k; j++, i++) {
        orta[l[i].gun] = math.max(t, 34) + i * satir;
      }
    }
    final alt = math.max(y(az), orta.values.last) + 44;
    return _Yer(cm, cok + ust / cm, math.max(alt, 300), {
      for (final k in l) k.gun: y(k.cm),
    }, orta);
  }

  static _Yer ara(_Yer a, _Yer b, double f) {
    double r(double x, double y) => x + (y - x) * f;
    Map<String, double> esle(Map<String, double> p, Map<String, double> q) => {
      for (final e in q.entries) e.key: r(p[e.key] ?? e.value, e.value),
    };
    return _Yer(
      r(a.cm, b.cm),
      r(a.enUst, b.enUst),
      r(a.yuk, b.yuk),
      esle(a.cizgi, b.cizgi),
      esle(a.orta, b.orta),
    );
  }
}

class _OlcumlerEkraniState extends State<OlcumlerEkrani>
    with TickerProviderStateMixin {
  late final _gir = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1000),
  );
  late final _kay = AnimationController(
    vsync: this,
    duration: Hareket.orta,
    value: 1,
  );
  _Yer? _eski, _yeni;
  String _imza = '';

  @override
  void initState() {
    super.initState();
    unawaited(DirekResim.yukle());
    _gir.forward();
  }

  @override
  void dispose() {
    _gir.dispose();
    _kay.dispose();
    super.dispose();
  }

  double get _f => Hareket.agir.transform(_kay.value);

  void _yerles(List<_Kayit> l) {
    final im = l.map((k) => '${k.gun}${k.cm}${k.hepsi.length}').join();
    if (im == _imza) return;
    _imza = im;
    if (l.isEmpty) {
      _eski = _yeni = null;
      return;
    }
    final once = _yeni == null ? null : _Yer.ara(_eski ?? _yeni!, _yeni!, _f);
    _yeni = _Yer.kur(l);
    _eski = once ?? _yeni;
    if (once != null) _kay.forward(from: 0);
  }

  String _ad(_Kayit k) {
    final n = DateTime.now();
    if (k.gun == gunAnahtari(n)) return context.m('Bugün', 'Today');
    return gunAyYil(context, k.t);
  }

  String _cm(double x) =>
      bosluksuz(context.read<AppProvider>().units.formatHeight(x));

  Future<bool> _silinsinMi(_Kayit k, bool tek) => onayAl(
    context,
    soru: context.m('${_cm(k.cm)} silinsin mi?', 'Delete {0}?', [_cm(k.cm)]),
    aciklama: tek
        ? context.m(
            '${_ad(k)} yazdığın tek ölçüm bu. Boyun ${_cm(k.cm)} olarak kalır, çizgisi silinir.',
            'This is your only reading, from {0}. Your height stays {1}, the line goes.',
            [_ad(k), _cm(k.cm)],
          )
        : context.m(
            '${_ad(k)} çizgisi direkten silinir, farkların ve tahminin yeniden hesaplanır.',
            'The line from {0} leaves the post. Your changes and estimate are worked out again.',
            [_ad(k)],
          ),
    evet: context.m('Sil', 'Delete'),
    sil: true,
  );

  void _sil(_Kayit k) {
    olcumSil(context, k.gun, dakika: k.cok ? k.dakika : null);
    haberVer(
      context,
      context.m('${_cm(k.cm)} silindi', '{0} deleted', [_cm(k.cm)]),
      alt: 110,
    );
  }

  Future<void> _duzelt(_Kayit k) async {
    final cm = await boyYaz(
      context,
      cm: k.cm,
      ad: context.m('Doğrusunu yaz', 'Type the right height'),
      alt: _ad(k),
    );
    if (cm == null || !mounted || (cm - k.cm).abs() < .05) return;
    final saat = k.dakika;
    // Eski sürümün saatsiz kaydı: yenisi yanına eklenmesin, yerine geçsin.
    if (k.hepsi.last.$1 == null) {
      context.read<AppProvider>().deleteHeightRecord(k.gun);
    }
    olcumKaydet(context, cm, gun: k.t, dakika: saat);
    haberVer(
      context,
      context.m('${_ad(k)} artık ${_cm(cm)}', '{0} is now {1}', [
        _ad(k),
        _cm(cm),
      ]),
      alt: 110,
    );
  }

  Future<void> _menu(_Kayit k, bool tek) async {
    final i = await yaprakAc<int>(
      context,
      baslikYazi: context.sayi(_cm(k.cm)),
      altYazi: _ad(k),
      yap: (c) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Satir(
            bas: const Simge(Cizim.kalem, boy: 22),
            ad: context.m('Boyu düzelt', 'Correct the height'),
            dokun: () => Navigator.pop(c, 0),
          ),
          Satir(
            bas: const Simge(Cizim.cop, boy: 22, renk: Renk.kizil),
            ad: context.m('Ölçümü sil', 'Delete the reading'),
            adRenk: Renk.kizil,
            cizgi: true,
            dokun: () => Navigator.pop(c, 1),
          ),
          const SizedBox(height: 6),
        ],
      ),
    );
    if (!mounted) return;
    if (i == 0) await _duzelt(k);
    if (i == 1 && await _silinsinMi(k, tek) && mounted) _sil(k);
  }

  @override
  Widget build(BuildContext context) {
    final p = context.watch<AppProvider>();
    final u = p.units;
    final r = p.heightRecords;
    final l = <_Kayit>[
      for (var i = r.length - 1; i >= 0; i--)
        if (DateTime.tryParse(r[i].date) case final t?)
          _Kayit(
            r[i].date,
            t,
            r[i].height,
            i == 0 ? null : r[i].height - r[i - 1].height,
            [for (final o in r[i].readings) (o.minute, o.height)],
          ),
    ];
    _yerles(l);
    final n = l.length;
    final f = p.totalGrowth;
    return AltSayfa(
      ad: context.m('Ölçümler', 'Readings'),
      alt: n == 0
          ? null
          : n == 1
          ? context.m('Direkte bir çizgin var', 'One line on the post')
          : f >= .05
          ? context.m(
              '$n çizgi, ${aydanBeri(context, l.last.t)} ${bosluksuz(u.formatHeightAmount(f))}',
              '{0} lines, {1} since the first',
              [n, bosluksuz(u.formatHeightAmount(f))],
            )
          : context.m('Direkte $n çizgin var', '{0} lines on the post', [n]),
      dilimler: [
        SliverToBoxAdapter(
          child: n == 0
              ? _bos(p.latestHeight > 0 ? p.latestHeight : 165)
              : ListenableBuilder(
                  listenable: _kay,
                  builder: (context, _) =>
                      _direk(l, _Yer.ara(_eski!, _yeni!, _f)),
                ),
        ),
      ],
      dip: AnaDugme(
        n == 0
            ? context.m('İlk çizgini çek', 'Draw your first line')
            : context.m('Yeni ölçüm', 'New reading'),
        dokun: () => olcAc(context),
      ),
    );
  }

  /// Hiç ölçüm yokken: çizgisiz direk, tam boyunun hizasında.
  Widget _bos(double boy) => SizedBox(
    height: 380,
    child: Stack(
      children: [
        Positioned.fill(
          child: RepaintBoundary(
            child: CustomPaint(
              painter: _DirekBoya(
                y: _Yer(84, boy + 2.1, 380, const {}, const {}),
                sira: const [],
                gir: _gir,
                inc: context.read<AppProvider>().useImperial,
              ),
            ),
          ),
        ),
        Positioned(
          left: _DirekBoya.sag + 24,
          right: Olcu.kenar,
          top: 34,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.m('Direk bomboş', 'The post is bare'),
                style: baslik(24),
              ),
              const SizedBox(height: 8),
              Text(
                context.m(
                  'Ölçtüğün her boy buraya tarihiyle bir çizgi olur. Sabah ölç, gün içinde boy 1 cm kadar kısalır.',
                  'Every height you measure becomes a dated line here. Measure in the morning, you shrink about 1 cm through the day.',
                ),
                style: ince(16),
              ),
            ],
          ),
        ),
      ],
    ),
  );

  Widget _direk(List<_Kayit> l, _Yer y) => SizedBox(
    height: y.yuk,
    child: Stack(
      children: [
        Positioned.fill(
          child: RepaintBoundary(
            child: CustomPaint(
              painter: _DirekBoya(
                y: y,
                sira: [for (final k in l) k.gun],
                gir: _gir,
                inc: context.read<AppProvider>().useImperial,
              ),
            ),
          ),
        ),
        for (final k in l)
          Positioned(
            key: ValueKey('${k.gun}-${l.length}'),
            left: _DirekBoya.sag + 26,
            // Soldan sağa dilde satır menü noktalarıyla kenara dayanır.
            right: context.sagdan ? Olcu.kenar : 0,
            top: y.orta[k.gun]! - _Yer.satir / 2,
            height: _Yer.satir,
            child: _SatirGecidi(
              k: k,
              ad: _ad(k),
              ilk: k == l.first,
              silinsinMi: () => _silinsinMi(k, l.length == 1),
              sil: () => _sil(k),
              menu: () => _menu(k, l.length == 1),
            ),
          ),
      ],
    ),
  );
}

class _SatirGecidi extends StatelessWidget {
  final _Kayit k;
  final String ad;
  final bool ilk;
  final Future<bool> Function() silinsinMi;
  final VoidCallback sil, menu;
  const _SatirGecidi({
    required this.k,
    required this.ad,
    required this.ilk,
    required this.silinsinMi,
    required this.sil,
    required this.menu,
  });

  @override
  Widget build(BuildContext context) {
    final u = context.read<AppProvider>().units;
    final f = k.fark;
    String yaz(double cm) =>
        u.imperialHeight ? u.formatHeight(cm) : cm.fixedL(1);
    final sayi = yaz(k.cm);
    // Gün içinde boy kısalır: aynı günün ölçümleri saatleriyle yan yana.
    final saatler = k.cok
        ? [
            for (final (dk, cm) in k.hepsi)
              '${dk == null ? '' : '${saatGoster(dk)}\u00A0'}${yaz(cm)}',
          ].join('   ')
        : k.dakika == null
        ? null
        : saatGoster(k.dakika!);
    return ClipRect(
      child: Dismissible(
        key: ValueKey('kaydir-${k.gun}-${k.hepsi.length}'),
        direction: DismissDirection.endToStart,
        dismissThresholds: const {DismissDirection.endToStart: .35},
        resizeDuration: null,
        confirmDismiss: (_) => silinsinMi(),
        onDismissed: (_) => sil(),
        background: Container(
          alignment: AlignmentDirectional.centerEnd,
          padding: const EdgeInsetsDirectional.only(end: 26),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Simge(Cizim.cop, boy: 22, renk: Renk.kizil),
              const SizedBox(width: 8),
              Text(
                context.m('Sil', 'Delete'),
                style: yazi(16, k: 700, renk: Renk.kizil),
              ),
            ],
          ),
        ),
        child: Basilir(
          dokun: menu,
          gomul: 1,
          etiket: '$ad, $sayi',
          child: ColoredBox(
            color: Renk.zemin.withValues(alpha: 0),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        context.sayi(ad),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: yazi(16, k: ilk ? 720 : 580, sat: 1.2),
                      ),
                      if (saatler != null) ...[
                        const SizedBox(height: 2),
                        TekSatir(
                          context.sayi(saatler),
                          yazi(14, renk: Renk.ikinci, sat: 1.2),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(context.sayi(sayi), style: dar(ilk ? 32 : 27)),
                    const SizedBox(height: 3),
                    Text(
                      f == null
                          ? context.m('ilk çizgi', 'first line')
                          : f.abs() < .05
                          ? context.m('aynı', 'same')
                          : context.sayi(
                              '${isaretli(u.heightNumber(f))}\u00A0${u.heightLabel}',
                            ),
                      style: yazi(
                        14,
                        k: 600,
                        sat: 1.2,
                        renk: ilk ? Renk.lila : Renk.ikinci,
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  width: 46,
                  height: 44,
                  child: CustomPaint(painter: _UcNokta()),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Satırda bir menü olduğunu gösteren üç nokta.
class _UcNokta extends CustomPainter {
  const _UcNokta();
  @override
  void paint(Canvas c, Size z) {
    final p = Paint()..color = Renk.sonuk;
    for (var i = -1; i < 2; i++) {
      c.drawCircle(z.center(Offset(2, i * 6.0)), 1.9, p);
    }
  }

  @override
  bool shouldRepaint(_UcNokta e) => false;
}

class _DirekBoya extends CustomPainter {
  static const sol = 20.0, en = 88.0, sag = sol + en;
  final _Yer y;
  final List<String> sira;
  final Animation<double> gir;
  final bool inc;
  _DirekBoya({
    required this.y,
    required this.sira,
    required this.gir,
    required this.inc,
  }) : super(repaint: Listenable.merge([gir, DirekResim.degisti]));

  @override
  void paint(Canvas c, Size z) {
    final d = Rect.fromLTWH(sol, 0, en, z.height);
    direkGolgesi(c, d, g: .55, bul: 12);
    // Bant bir santim; ölçek büyüdükçe yarım santim, milimetre; küçülünce 5.
    final bant = y.cm >= 230
        ? .1
        : y.cm >= 130
        ? .5
        : y.cm >= 22
        ? 1.0
        : 5.0;
    direkCiz(c, d, ustDeger: y.enUst, cm: y.cm, bant: bant);
    int bandi(double h) => (h / bant + .01).floor();
    double yer(double h) => (y.enUst - h) * y.cm;
    final p = Paint();
    final alt = y.enUst - z.height / y.cm;
    final adim = y.cm >= 48
        ? 1
        : y.cm >= 22
        ? 5
        : 10; // mm
    for (
      var k = (y.enUst * 10 / adim).floor() * adim;
      k > alt * 10;
      k -= adim
    ) {
      final yy = yer(k / 10);
      final u = k % (y.cm >= 22 ? 10 : 50) == 0
          ? 26.0
          : k % 5 == 0
          ? 16.0
          : 9.0;
      final mavi = maviBant(bandi(k / 10));
      c.drawRect(
        Rect.fromLTWH(sag - u, yy - .6, u, 1.2),
        p
          ..color = (mavi ? Renk.kemik : const Color(0xFF1A2230)).withValues(
            alpha: .8,
          ),
      );
    }
    // Santim sayıları; çizgiye denk gelen yazılmaz.
    if (!inc) {
      final her = y.cm >= 44
          ? 1
          : y.cm >= 22
          ? 2
          : 5;
      for (var h = (y.enUst / her).floor() * her; h > alt; h -= her) {
        final yy = yer(h.toDouble());
        // Sayı çizginin üstünde durur; orası boyalıysa altına iner.
        bool bos(double a, double b) =>
            a > 2 &&
            b < z.height - 2 &&
            !y.cizgi.values.any((q) => q > a - 4 && q < b + 4);
        final ustte = bos(yy - 21, yy - 4);
        if (!ustte && !bos(yy + 4, yy + 21)) continue;
        metinCiz(
          c,
          '$h',
          sol + 9,
          ustte ? yy - 5 : yy + 20,
          dar(
            22,
            renk: maviBant(bandi(ustte ? h + .02 : h - .02))
                ? Renk.kemik
                : const Color(0xFF1A2230),
          ),
          saydam: .9,
        );
      }
    }
    // Direk sayfanın zemininden çıkıp ona karışır.
    for (final (r, ters) in [
      (Rect.fromLTWH(sol - 1, -1, en + 2, 22), false),
      (Rect.fromLTWH(sol - 1, z.height - 30, en + 2, 31), true),
    ]) {
      c.drawRect(
        r,
        Paint()
          ..shader = LinearGradient(
            begin: ters ? Alignment.bottomCenter : Alignment.topCenter,
            end: ters ? Alignment.topCenter : Alignment.bottomCenter,
            colors: const [Renk.zemin, Color(0x000F131A)],
          ).createShader(r),
      );
    }
    for (var i = sira.length - 1; i >= 0; i--) {
      final k = sira[i];
      final yy = y.cizgi[k], o = y.orta[k];
      if (yy == null || o == null) continue;
      final ilk = i == 0;
      final n = math.min(12, i);
      final g = yumusak(gir.value * 1.7 - n * .07, 0, .8);
      // Fırça çizgisinin altında ince gölge: kemik bantta da seçilsin.
      fircaCizgisi(
        c,
        sol,
        sag + 9,
        yy + 1.6,
        renk: const Color(0x66101520),
        kalin: ilk ? 5 : 4,
        f: g,
      );
      fircaCizgisi(
        c,
        sol,
        sag + 9,
        yy,
        renk: ilk ? Renk.mor2 : const Color(0xFFFBF6EC),
        kalin: ilk ? 5 : 3.6,
        f: g,
      );
      final yol = Path()
        ..moveTo(sag + 9, yy)
        ..cubicTo(sag + 18, yy, sag + 12, o, sag + 21, o);
      c.drawPath(
        yol,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.2
          ..color = (ilk ? Renk.lila : Renk.kemik).withValues(alpha: .42 * g),
      );
    }
  }

  @override
  bool shouldRepaint(_DirekBoya e) => e.y != y || e.inc != inc;
}
