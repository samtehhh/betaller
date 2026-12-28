import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/app_provider.dart';
import '../../utils/haptics.dart';
import '../olcek.dart';
import '../parcalar.dart';
import '../tema.dart';
import '../yollar.dart';

/// Turun işaret ettiği yerler.
class TurYeri {
  TurYeri._();
  static final rakam = GlobalKey(debugLabel: 'tur.rakam');
  static final olc = GlobalKey(debugLabel: 'tur.olc');
  static final antrenman = GlobalKey(debugLabel: 'tur.antrenman');
  static final uclu = GlobalKey(debugLabel: 'tur.uclu');
  static final boyumGrafik = GlobalKey(debugLabel: 'tur.boyumGrafik');
  static final planBugun = GlobalKey(debugLabel: 'tur.planBugun');
}

class _Durak {
  final GlobalKey yer;
  final int sekmeNo;
  final (String, String) ad, soz;

  const _Durak(this.yer, this.sekmeNo, this.ad, this.soz);
}

/// [kilitli]: antrenmanlar ve öğünler kapalıysa tur onları göstermez.
List<_Durak> _durakListesi(bool kilitli) => [
  _Durak(
    TurYeri.rakam,
    0,
    ('Boyun şu an bu', 'This is your height right now'),
    (
      'Gün içinde kısalırsın, uyuyunca geri gelir. Sayı ve gökyüzü saate göre değişir.',
      'You shrink through the day and get it back in your sleep. The number and the sky follow the clock.',
    ),
  ),
  _Durak(
    TurYeri.olc,
    0,
    ('Boyunu buradan ölçersin', 'Measure your height here'),
    (
      'Haftada bir, sabah kalkınca. Aynı saatte ölçersen fark gerçek olur.',
      'Once a week, right after you get up. Same time each week keeps the change real.',
    ),
  ),
  if (!kilitli)
    _Durak(
      TurYeri.antrenman,
      0,
      ('Bugünün antrenmanı', 'Today\'s workout'),
      (
        'Başla\'ya bas, hareketleri sırayla gösterip süreyi tutar.',
        'Press start. It walks you through each move and keeps the time.',
      ),
    ),
  if (kilitli)
    _Durak(
      TurYeri.uclu,
      0,
      ('Su ve uyku', 'Water and sleep'),
      (
        'İkisini de buradan yazarsın. Hedefine varınca o iş kendiliğinden tiklenir.',
        'Log both here. Hit the target and the habit ticks itself.',
      ),
    )
  else
    _Durak(
      TurYeri.uclu,
      0,
      ('Su, öğün ve uyku', 'Water, meals and sleep'),
      (
        'Üçünü de buradan yazarsın. Hedefine varınca o iş kendiliğinden tiklenir.',
        'Log all three here. Hit the target and the habit ticks itself.',
      ),
    ),
  _Durak(
    TurYeri.boyumGrafik,
    1,
    ('Ölçümlerin burada birikir', 'Your readings build up here'),
    (
      'Yılda kaç santim uzadığını ve hangi boya gittiğini Boyum\'da görürsün.',
      'My height shows how fast you grow and where you are heading.',
    ),
  ),
  _Durak(
    TurYeri.planBugun,
    2,
    ('Haftanın programı', 'Your week'),
    (
      'Hangi gün ne var, Plan\'da yazar. Günleri ve hareketleri değiştirebilirsin.',
      'Plan shows what each day holds. You can change the days and the moves.',
    ),
  ),
];

/// Uygulama turu: sekmelerin üstünde durur, bitince [bitti].
class TurKatmani extends StatefulWidget {
  final VoidCallback bitti;
  const TurKatmani({super.key, required this.bitti});
  @override
  State<TurKatmani> createState() => _TurKatmaniState();
}

class _TurKatmaniState extends State<TurKatmani> with TickerProviderStateMixin {
  late final _perde = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 420),
  );
  late final _kay = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 520),
  );
  late final _perdeEgri = CurvedAnimation(
    parent: _perde,
    curve: Curves.easeOut,
  );
  late final _kayEgri = CurvedAnimation(parent: _kay, curve: Hareket.agir);

  /// -1: güncellemeyle gelenlere yenilikleri söyleyen ilk kart.
  int _i = 0;
  Rect? _eski, _yeni;
  bool _mesgul = true;
  bool _bitti = false;
  late final bool _yenilik;
  late final List<_Durak> _duraklar;

  @override
  void initState() {
    super.initState();
    final p = context.read<AppProvider>();
    _yenilik = p.shouldShowWhatsNewTour;
    _duraklar = _durakListesi(p.movesLocked);
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted) return;
      if (_yenilik) {
        setState(() {
          _i = -1;
          _mesgul = false;
        });
        unawaited(_perde.forward());
      } else {
        await _git(0);
      }
    });
  }

  @override
  void dispose() {
    _perdeEgri.dispose();
    _kayEgri.dispose();
    _perde.dispose();
    _kay.dispose();
    super.dispose();
  }

  BuildContext? _hedef(_Durak d) {
    final c = d.yer.currentContext;
    if (c != null || d.yer != TurYeri.olc) return c;
    // Ölç düğmesinin kendi anahtarı bağlı değilse sahnenin içinden bulunur.
    final kok = TurYeri.rakam.currentContext;
    if (kok == null) return null;
    final olc = context.m('Şimdi ölç', 'Measure now');
    Element? bulunan;
    void ara(Element e) {
      if (bulunan != null) return;
      final w = e.widget;
      if (w is Basilir && w.etiket != null) {
        final ad = w.etiket!;
        if (ad == olc) {
          bulunan = e;
          return;
        }
      }
      e.visitChildren(ara);
    }

    (kok as Element).visitChildren(ara);
    return bulunan;
  }

  /// Hedefin yeri. Ekrandan uzunsa yalnız üst parçası açık kalır.
  Rect? _olcu(BuildContext c) {
    final b = c.findRenderObject();
    final kat = context.findRenderObject();
    if (b is! RenderBox || !b.attached || !b.hasSize || b.size.isEmpty) {
      return null;
    }
    if (kat is! RenderBox) return null;
    final o = ekranYeri(b);
    final k = ekranYeri(kat);
    var r = (o - k) & b.size;
    final ekran = Offset.zero & kat.size;
    r = Rect.fromLTRB(
      math.max(r.left - 6, 8),
      math.max(r.top - 6, 8),
      math.min(r.right + 6, ekran.right - 8),
      r.bottom + 6,
    );
    if (r.height > 430) r = Rect.fromLTWH(r.left, r.top, r.width, 430);
    if (r.top > ekran.bottom - 60 || r.bottom < 60) return null;
    return r;
  }

  Future<void> _git(int i) async {
    _mesgul = true;
    for (var n = i; n < _duraklar.length; n++) {
      final d = _duraklar[n];
      if (sekme.value != d.sekmeNo) {
        if (d.sekmeNo == 2) planSekmesi.value = 0;
        sekme.value = d.sekmeNo;
      }
      BuildContext? c;
      // Sekme ilk kez açılıyorsa kurulması birkaç kare sürer.
      for (var k = 0; k < 7 && c == null; k++) {
        await Future<void>.delayed(Duration(milliseconds: k == 0 ? 30 : 100));
        if (!mounted || _bitti) return;
        c = _hedef(d);
      }
      if (c == null || !c.mounted) continue;
      final kutu = c.findRenderObject();
      if (kutu is RenderBox && kutu.hasSize) {
        final uzun = kutu.size.height > MediaQuery.sizeOf(context).height * .5;
        await Scrollable.ensureVisible(
          c,
          alignment: uzun ? 0 : .28,
          duration: const Duration(milliseconds: 420),
          curve: Hareket.agir,
        );
      }
      if (!mounted || _bitti) return;
      if (!c.mounted) continue;
      final r = _olcu(c);
      if (r == null) continue;
      setState(() {
        _i = n;
        _eski = _yeni ?? r.deflate(-18);
        _yeni = r;
        _mesgul = false;
      });
      if (_perde.value == 0) unawaited(_perde.forward());
      unawaited(_kay.forward(from: 0));
      return;
    }
    await _bitir();
  }

  void _ileri() {
    if (_mesgul || _bitti) return;
    Haptics.select();
    unawaited(_git(_i + 1));
  }

  Future<void> _bitir() async {
    if (_bitti) return;
    _bitti = true;
    await _perde.reverse();
    // Kullanıcı turdan Bugün'ün başında çıkar.
    final c = TurYeri.rakam.currentContext;
    if (c != null && c.mounted) Scrollable.maybeOf(c)?.position.jumpTo(0);
    widget.bitti();
  }

  @override
  Widget build(BuildContext context) {
    final boy = MediaQuery.sizeOf(context);
    final pay = MediaQuery.viewPaddingOf(context);
    final hedef = _yeni;
    // Söz kartı hedefin altına sığmıyorsa üstüne geçer.
    final altBos = hedef == null ? 0.0 : boy.height - pay.bottom - hedef.bottom;
    final ustBos = hedef == null ? 0.0 : hedef.top - pay.top;
    final altta = altBos >= 236 || altBos >= ustBos;
    return Semantics(
      scopesRoute: true,
      explicitChildNodes: true,
      child: Material(
        type: MaterialType.transparency,
        child: FadeTransition(
          opacity: _perdeEgri,
          child: Stack(
            children: [
              Positioned.fill(
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: _ileri,
                  child: RepaintBoundary(
                    child: CustomPaint(painter: _Perde(_kayEgri, _eski, _yeni)),
                  ),
                ),
              ),
              if (_i == -1)
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: pay.bottom + 20,
                  child: _SozKarti(
                    ad: context.m(
                      'Uygulama yenilendi',
                      'The app has a new look',
                    ),
                    soz: context.m(
                      'Boyun, ölçümlerin ve ayarların yerinde duruyor. Yeni yerlerini kısaca göstereyim.',
                      'Your height, readings and settings are all still here. Let me show you where things moved.',
                    ),
                    adim: 0,
                    toplam: _duraklar.length,
                    ileri: context.m('Göster', 'Show me'),
                    ileriBas: _ileri,
                    gec: _bitir,
                  ),
                )
              else if (hedef != null)
                AnimatedPositioned(
                  duration: const Duration(milliseconds: 460),
                  curve: Hareket.agir,
                  left: 0,
                  right: 0,
                  top: altta ? hedef.bottom + 14 : null,
                  bottom: altta ? null : boy.height - hedef.top + 14,
                  child: _SozKarti(
                    key: ValueKey(altta),
                    ad: context.m(_duraklar[_i].ad.$1, _duraklar[_i].ad.$2),
                    soz: context.m(_duraklar[_i].soz.$1, _duraklar[_i].soz.$2),
                    adim: _i + 1,
                    toplam: _duraklar.length,
                    ileri: _i == _duraklar.length - 1
                        ? context.m('Tamam', 'Done')
                        : context.m('İleri', 'Next'),
                    ileriBas: _ileri,
                    gec: _i == _duraklar.length - 1 ? null : _bitir,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SozKarti extends StatelessWidget {
  final String ad, soz, ileri;
  final int adim, toplam;
  final VoidCallback ileriBas;
  final VoidCallback? gec;
  const _SozKarti({
    super.key,
    required this.ad,
    required this.soz,
    required this.ileri,
    required this.adim,
    required this.toplam,
    required this.ileriBas,
    required this.gec,
  });

  @override
  Widget build(BuildContext context) => Center(
    child: ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: Olcu.enGenis),
      child: Kart(
        dis: const EdgeInsets.symmetric(horizontal: 14),
        ic: const EdgeInsetsDirectional.fromSTEB(18, 18, 12, 12),
        child: AnimatedSize(
          duration: Hareket.kisa,
          curve: Hareket.agir,
          alignment: Alignment.topCenter,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(context.sayi(ad), style: baslik(23)),
              const SizedBox(height: 6),
              Padding(
                padding: const EdgeInsetsDirectional.only(end: 6),
                child: Text(context.sayi(soz), style: ince(15.5)),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  if (adim > 0)
                    Semantics(
                      label: '$adim / $toplam',
                      child: CustomPaint(
                        size: const Size(76, 26),
                        painter: _Adim(adim, toplam),
                      ),
                    ),
                  // Uzun dilde iki düğme birlikte küçülür.
                  Expanded(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: AlignmentDirectional.centerEnd,
                      child: Row(
                        children: [
                          if (gec != null)
                            Basilir(
                              dokun: gec,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 13,
                                ),
                                child: Text(
                                  context.m('Geç', 'Skip'),
                                  style: yazi(16, k: 600, renk: Renk.ikinci),
                                ),
                              ),
                            ),
                          AnaDugme(
                            ileri,
                            dokun: ileriBas,
                            yuk: 48,
                            punto: 17,
                            genis: false,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

/// Kaçıncı durakta olduğunu gösteren küçük cetvel.
class _Adim extends CustomPainter {
  final int i, n;
  const _Adim(this.i, this.n);
  @override
  void paint(Canvas c, Size s) {
    final ara = s.width / (n - 1) * .92;
    for (var k = 0; k < n; k++) {
      final simdi = k == i - 1;
      final h = simdi ? 24.0 : (k < i ? 15.0 : 10.0);
      c.drawRect(
        Rect.fromLTWH(k * ara, s.height - h, simdi ? 3 : 2, h),
        Paint()
          ..color = simdi
              ? const Color(0xFF8B52F6)
              : Renk.kemik.withValues(alpha: k < i ? .85 : .32),
      );
    }
  }

  @override
  bool shouldRepaint(_Adim e) => e.i != i || e.n != n;
}

class _Perde extends CustomPainter {
  final Animation<double> a;
  final Rect? eski, yeni;
  _Perde(this.a, this.eski, this.yeni) : super(repaint: a);

  @override
  void paint(Canvas c, Size s) {
    final boya = Paint()..color = const Color(0xD1070A10);
    final r = Rect.lerp(eski, yeni, a.value);
    if (r == null) {
      c.drawRect(Offset.zero & s, boya);
      return;
    }
    final delik = RRect.fromRectAndRadius(r, const Radius.circular(26));
    c.drawPath(
      Path()
        ..fillType = PathFillType.evenOdd
        ..addRect(Offset.zero & s)
        ..addRRect(delik),
      boya,
    );
    c.drawRRect(
      delik,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5
        ..color = Renk.kemik.withValues(alpha: .55),
    );
  }

  @override
  bool shouldRepaint(_Perde e) => e.eski != eski || e.yeni != yeni;
}
