import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart' show ImageSource;
import 'package:provider/provider.dart';

import '../../l10n/app_localizations.dart';
import '../../providers/app_provider.dart';
import '../../utils/haptics.dart';
import '../parcalar.dart';
import '../tema.dart';
import '../yollar.dart' show sahneAc;
import 'durus_cekul.dart';
import 'durus_veri.dart';
import 'fotograf_parca.dart';

/// Duruş testi: yandan fotoğraf, üç soru, sonuç. Her adımda geri dönülür;
/// yarıda çıkarken sorar. Sonuç kaydedildiyse true döner.
class DurusTesti extends StatefulWidget {
  const DurusTesti({super.key});
  @override
  State<DurusTesti> createState() => _DurusTestiState();
}

class _DurusTestiState extends State<DurusTesti> {
  /// 0 fotoğraf, 1-3 sorular, 4 sonuç.
  int _adim = 0;
  bool _ileri = true;
  bool _mesgul = false;
  String? _yol;
  final _cevap = <int?>[null, null, null];
  Map<String, dynamic>? _sonuc;
  int? _onceki;

  Future<void> _al(ImageSource k) async {
    if (_mesgul) return;
    setState(() => _mesgul = true);
    final y = await fotografAl(
      context,
      k,
      klasor: 'posture_photos',
      ek: 'posture',
    );
    if (!mounted) {
      fotografAt(y);
      return;
    }
    setState(() {
      _mesgul = false;
      if (y != null) {
        fotografAt(_yol);
        _yol = y;
      }
    });
    if (y != null) _git(1);
  }

  void _git(int a) => setState(() {
    _ileri = a > _adim;
    _adim = a;
  });

  void _geri() {
    if (_adim == 0) {
      _cik();
    } else if (_adim < 4) {
      _git(_adim - 1);
    } else {
      Navigator.pop(context, true);
    }
  }

  Future<void> _cik() async {
    if (_sonuc != null) {
      Navigator.pop(context, true);
      return;
    }
    if (_yol != null) {
      final evet = await onayAl(
        context,
        soru: context.m('Testten çıkılsın mı?', 'Leave the check?'),
        aciklama: context.m(
          'Fotoğrafın ve cevapların kaydedilmez.',
          'Your photo and answers will not be saved.',
        ),
        evet: context.m('Çık', 'Leave'),
        hayir: context.m('Teste devam et', 'Keep going'),
        sil: true,
      );
      if (!evet || !mounted) return;
      fotografAt(_yol);
    }
    if (mounted) Navigator.pop(context, false);
  }

  Future<void> _cevapla(int soru, int i) async {
    Haptics.select();
    setState(() => _cevap[soru] = i);
    if (soru == 2) return;
    await Future<void>.delayed(const Duration(milliseconds: 300));
    if (mounted && _adim == soru + 1) _git(soru + 2);
  }

  void _kaydet() {
    final p = context.read<AppProvider>();
    if (_cevap.contains(null)) return;
    final eski = p.postureAnalyses.lastOrNull;
    int puan(Bolge b) => b.puanlar[_cevap[b.index]!];
    p.addPostureAnalysis(
      path: _yol!,
      kyphosisScore: puan(Bolge.omuz),
      lordosisScore: puan(Bolge.bel),
      headPosScore: puan(Bolge.bas),
    );
    // Testi yapan bugünün duruş alışkanlığını da yapmış olur.
    final r = p.todayRoutines.where((x) => x.id == 'posture_check').firstOrNull;
    if (r != null && !r.completed) p.toggleRoutine('posture_check');
    Haptics.impact();
    setState(() {
      _onceki = eski == null ? null : durusToplam(eski);
      _sonuc = p.postureAnalyses.last;
      _ileri = true;
      _adim = 4;
    });
  }

  @override
  Widget build(BuildContext context) {
    final pay = MediaQuery.viewPaddingOf(context);
    return PopScope(
      canPop: (_adim == 0 && _yol == null) || _sonuc != null,
      onPopInvokedWithResult: (cikti, _) {
        if (!cikti) _geri();
      },
      child: Scaffold(
        backgroundColor: Renk.zemin,
        body: Stack(
          fit: StackFit.expand,
          children: [
            AnimatedSwitcher(
              duration: Hareket.orta,
              transitionBuilder: (c, a) {
                final giren = c.key == ValueKey(_adim);
                final yon = (giren == _ileri) ? 1.0 : -1.0;
                return FadeTransition(
                  opacity: CurvedAnimation(
                    parent: a,
                    curve: const Interval(.2, 1),
                  ),
                  child: SlideTransition(
                    position: Tween(
                      begin: Offset(.1 * yon, 0),
                      end: Offset.zero,
                    ).animate(CurvedAnimation(parent: a, curve: Hareket.agir)),
                    child: c,
                  ),
                );
              },
              child: KeyedSubtree(
                key: ValueKey(_adim),
                child: switch (_adim) {
                  0 => _FotoAdimi(mesgul: _mesgul, al: _al),
                  4 => _SonucAdimi(
                    kayit: _sonuc!,
                    onceki: _onceki,
                    bitti: () => Navigator.pop(context, true),
                  ),
                  _ => _SoruAdimi(
                    yol: _yol!,
                    bolge: Bolge.values[_adim - 1],
                    cevap: _cevap[_adim - 1],
                    sec: (i) => _cevapla(_adim - 1, i),
                    bitir: _adim == 3 ? _kaydet : null,
                  ),
                },
              ),
            ),
            Positioned(
              left: 12,
              right: 12,
              top: pay.top + 4,
              child: Row(
                children: [
                  if (_adim < 4)
                    YuvarlakDugme(
                      _adim == 0 ? Cizim.kapat : Cizim.geri,
                      etiket: _adim == 0
                          ? context.m('Kapat', 'Close')
                          : context.m('Geri', 'Back'),
                      dokun: _geri,
                    )
                  else
                    const SizedBox(width: 44, height: 44),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Semantics(
                      label: context.m(
                        '4 adımın ${math.min(_adim + 1, 4)}. adımı',
                        'Step {0} of 4',
                        [math.min(_adim + 1, 4)],
                      ),
                      child: SizedBox(
                        height: 14,
                        child: TweenAnimationBuilder<double>(
                          tween: Tween(end: math.min(_adim + 1, 4).toDouble()),
                          duration: Hareket.uzun,
                          curve: Hareket.agir,
                          builder: (_, v, _) =>
                              Ayna(child: CustomPaint(painter: _AdimBoya(v))),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  if (_adim > 0 && _adim < 4)
                    YuvarlakDugme(
                      Cizim.kapat,
                      etiket: context.m('Testten çık', 'Leave the check'),
                      dokun: _cik,
                    )
                  else
                    const SizedBox(width: 44),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Adımlar boyalı direğin dört bandı: geçilen boyanır, kalan çıplak çelik.
class _AdimBoya extends CustomPainter {
  final double v;
  _AdimBoya(this.v) : super(repaint: Dokular.degisti);
  @override
  void paint(Canvas canvas, Size s) {
    final r = Offset.zero & s;
    canvas.save();
    canvas.clipRRect(RRect.fromRectAndRadius(r, Radius.circular(s.height / 2)));
    canvas.drawRect(
      r,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF2B323D), Color(0xFF4A535F), Color(0xFF1D232C)],
          stops: [0, .3, 1],
        ).createShader(r),
    );
    final im = Dokular.yatay;
    final w = s.width / 4;
    for (var i = 0; i < 4; i++) {
      final d = (v - i).clamp(0.0, 1.0);
      if (d > 0 && im != null) {
        canvas.drawImageRect(
          im,
          Rect.fromLTWH(180.0 * i + 3, 0, 174 * d, im.height.toDouble()),
          Rect.fromLTWH(w * i, 0, w * d, s.height),
          Paint()..filterQuality = FilterQuality.medium,
        );
      }
      if (i > 0) {
        canvas.drawRect(
          Rect.fromLTWH(w * i - .75, 0, 1.5, s.height),
          Paint()..color = const Color(0x8C0F131A),
        );
      }
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(_AdimBoya e) => e.v != v;
}

// ── 1: fotoğraf ────────────────────────────────────────────────────────

class _FotoAdimi extends StatelessWidget {
  final bool mesgul;
  final void Function(ImageSource) al;
  const _FotoAdimi({required this.mesgul, required this.al});

  @override
  Widget build(BuildContext context) {
    final pay = MediaQuery.viewPaddingOf(context);
    return Column(
      children: [
        Expanded(
          child: CekulluFoto(
            yol: hareketKapagi('posture_check'),
            bas: .475,
            dip: .8,
            oynat: false,
            hiza: const Alignment(0, .25),
          ),
        ),
        Padding(
          padding: EdgeInsets.fromLTRB(
            Olcu.kenar,
            0,
            Olcu.kenar,
            math.max(18, pay.bottom + 8),
          ),
          child: Center(
            heightFactor: 1,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: Olcu.enGenis),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    context.m(
                      'Yandan bir fotoğraf çek',
                      'Take a photo from the side',
                    ),
                    style: baslik(26),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    context.m(
                      'Telefonu 2 metre uzağa koy, yan dön ve her zamanki gibi dur. Baştan ayağa görün.',
                      'Set the phone 2 meters away, turn sideways and stand as you usually do. Fit in from head to toe.',
                    ),
                    style: ince(16),
                  ),
                  const SizedBox(height: 18),
                  AnaDugme(
                    context.m('Fotoğraf çek', 'Take a photo'),
                    bekle: mesgul,
                    simge: const Simge(
                      Cizim.kamera,
                      boy: 22,
                      renk: Colors.white,
                    ),
                    dokun: () => al(ImageSource.camera),
                  ),
                  const SizedBox(height: 10),
                  IkinciDugme(
                    context.m('Galeriden seç', 'Choose from gallery'),
                    yuk: 52,
                    punto: 16,
                    genis: true,
                    kose: Olcu.dugmeKose,
                    dokun: mesgul ? null : () => al(ImageSource.gallery),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// ── 2-4: sorular ───────────────────────────────────────────────────────

class _SoruAdimi extends StatelessWidget {
  final String yol;
  final Bolge bolge;
  final int? cevap;
  final ValueChanged<int> sec;
  final VoidCallback? bitir;
  const _SoruAdimi({
    required this.yol,
    required this.bolge,
    required this.cevap,
    required this.sec,
    this.bitir,
  });

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final pay = MediaQuery.viewPaddingOf(context);
    final h = MediaQuery.sizeOf(context).height;
    final s = bolge.secenekler(l);
    return CustomScrollView(
      physics: const ClampingScrollPhysics(),
      slivers: [
        SliverFillRemaining(
          hasScrollBody: false,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(
                height:
                    (h *
                            (h < 760
                                ? .3
                                : bitir == null
                                ? .42
                                : .335))
                        .floorToDouble(),
                child: BastanFoto(
                  yol: yol,
                  dip: .88,
                  dokun: () => sahneAc<void>(
                    context,
                    BuyukBak(
                      kareler: [
                        BuyukKare(yol: yol, ust: const SizedBox(), alt: ''),
                      ],
                    ),
                  ),
                ),
              ),
              Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: Olcu.enGenis),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: Olcu.kenar),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          bolge == Bolge.omuz
                              ? context.m(
                                  'Fotoğrafına bak',
                                  'Look at your photo',
                                )
                              : context.m(
                                  'Topukların, kalçan, kürek kemiklerin duvarda dur',
                                  'Stand with heels, hips and shoulder blades on the wall',
                                ),
                          style: ince(15.5),
                        ),
                        const SizedBox(height: 7),
                        Text(context.sayi(bolge.soru(l)), style: baslik(25)),
                        const SizedBox(height: 18),
                        for (var i = 0; i < s.length; i++) ...[
                          if (i > 0) const SizedBox(height: 10),
                          _Secim(
                            bolge: bolge,
                            i: i,
                            ad: s[i],
                            secili: cevap == i,
                            dokun: () => sec(i),
                          ),
                        ],
                        if (bitir != null) ...[
                          const SizedBox(height: 18),
                          AnaDugme(
                            l.postureCheckSave,
                            dokun: cevap == null ? null : bitir,
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(height: math.max(18, pay.bottom + 8)),
            ],
          ),
        ),
      ],
    );
  }
}

class _Secim extends StatelessWidget {
  final Bolge bolge;
  final int i;
  final String ad;
  final bool secili;
  final VoidCallback dokun;
  const _Secim({
    required this.bolge,
    required this.i,
    required this.ad,
    required this.secili,
    required this.dokun,
  });

  @override
  Widget build(BuildContext context) {
    final renk = secili ? Renk.murekkep : Renk.kemik;
    return Basilir(
      dokun: dokun,
      titre: false,
      etiket: ad,
      secili: secili,
      child: CustomPaint(
        painter: YuzeyBoya(
          renkler: secili
              ? const [Color(0xFFFBF6EC), Color(0xFFE9E0CF)]
              : const [Color(0xFF242C38), Color(0xFF1B212B)],
          duraklar: null,
          kose: 18,
          isik: secili ? .9 : .16,
          golge: secili ? .35 : 0,
          altKoyu: .18,
        ),
        child: Container(
          constraints: const BoxConstraints(minHeight: 92),
          padding: const EdgeInsetsDirectional.fromSTEB(8, 6, 16, 6),
          child: Row(
            children: [
              SizedBox(
                width: 84,
                height: 80,
                child: CustomPaint(
                  painter: _CevapBoya(
                    bolge,
                    i,
                    renk,
                    secili ? const Color(0xFFB9702F) : Renk.toprak,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  context.sayi(ad),
                  style: yazi(17, k: 620, renk: renk, sat: 1.25),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Cevabın resmi: duvarla baş, iple omuz, duvarla bel arasındaki yer.
class _CevapBoya extends CustomPainter {
  final Bolge b;
  final int i;
  final Color renk, vurgu;
  const _CevapBoya(this.b, this.i, this.renk, this.vurgu);

  @override
  void paint(Canvas canvas, Size s) {
    canvas.save();
    canvas.clipRect(Offset.zero & s);
    final dolu = Paint()..color = renk;
    final v = Paint()..color = vurgu;
    void duvar() {
      canvas.drawRect(
        const Rect.fromLTWH(11, 4, 6, 72),
        Paint()..color = const Color(0xFF1F5AAE),
      );
      for (final y in const [16.0, 40.0, 64.0]) {
        canvas.drawRect(
          Rect.fromLTWH(11, y, 6, 12),
          Paint()..color = const Color(0xFFD9CFBC),
        );
      }
    }

    switch (b) {
      case Bolge.bas:
        duvar();
        final x = const [34.0, 34.0, 46.0][i];
        final bas = _profil(x, 25)
          ..quadraticBezierTo(x + 5, 50, 52, 56)
          ..quadraticBezierTo(58, 60, 58, 78)
          ..lineTo(20, 78)
          ..lineTo(20, 60)
          ..quadraticBezierTo(20, 53, x - 9, 49)
          ..quadraticBezierTo(x - 6, 47, x - 6, 42)
          ..close();
        canvas.drawPath(bas, dolu);
        if (i == 1) {
          // Zorlanınca değiyor: geriye iten ok.
          final o = Paint()
            ..color = vurgu
            ..style = PaintingStyle.stroke
            ..strokeWidth = 3
            ..strokeCap = StrokeCap.round
            ..strokeJoin = StrokeJoin.round;
          canvas.drawLine(const Offset(78, 24), const Offset(61, 24), o);
          canvas.drawPath(
            Path()
              ..moveTo(67, 18)
              ..lineTo(61, 24)
              ..lineTo(67, 30),
            o,
          );
        }
        if (i == 2) {
          canvas.drawRect(const Rect.fromLTRB(18.5, 22, 30, 26), v);
        }
      case Bolge.omuz:
        final k = const [0.0, 9.0, 19.0][i];
        const ip = 32.0;
        final isaret = Paint()
          ..color = i == 0 ? const Color(0xFF3F7FD0) : vurgu;
        // Kulak ipin üstünde; omuz öne kaydıkça sırt yuvarlanır, göğüs çöker.
        canvas.drawPath(
          _profil(ip, 23)
            ..quadraticBezierTo(ip + 5, 46, ip + 10 + k * .6, 50)
            ..quadraticBezierTo(ip + 16 + k * .7, 56, ip + 13 + k * .35, 80)
            ..lineTo(ip - 11 - k * .1, 80)
            ..cubicTo(
              ip - 15 - k * .35,
              66,
              ip - 14 - k * .3,
              52,
              ip - 7,
              46 - k * .1,
            )
            ..quadraticBezierTo(ip - 6, 43, ip - 6, 40)
            ..close(),
          dolu,
        );
        // Kol, omuzdan aşağı.
        canvas.drawLine(
          Offset(ip + k, 60),
          Offset(ip + k * 1.05, 80),
          Paint()
            ..color = Color.lerp(renk, const Color(0xFF6B6459), .32)!
            ..strokeWidth = 11,
        );
        canvas.drawLine(
          const Offset(ip, 0),
          const Offset(ip, 80),
          isaret..strokeWidth = 2,
        );
        canvas.drawCircle(const Offset(ip, 23), 4, isaret);
        canvas.drawCircle(Offset(ip + k, 59), 6.5, isaret);
      case Bolge.bel:
        duvar();
        final d = const [13.0, 2.0, 27.0][i];
        const x0 = 20.0;
        final yol = Path()
          ..moveTo(x0, 4)
          ..cubicTo(x0, 18, x0 + d, 22, x0 + d, 38)
          ..cubicTo(x0 + d, 54, x0, 56, x0, 76);
        final govde = Path.from(yol)
          ..lineTo(64, 76)
          ..cubicTo(60, 56, 62, 24, 58, 4)
          ..close();
        canvas.drawPath(govde, dolu);
        if (i == 0) {
          canvas.drawRRect(
            RRect.fromLTRBR(19.5, 26, 25.5, 52, const Radius.circular(3)),
            v,
          );
        }
        if (i == 2) {
          canvas.drawRRect(
            RRect.fromLTRBR(20, 26, 41, 49, const Radius.circular(8)),
            v,
          );
        }
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(_CevapBoya e) =>
      e.renk != renk || e.b != b || e.i != i || e.vurgu != vurgu;
}

// ── Sonuç ──────────────────────────────────────────────────────────────

class _SonucAdimi extends StatelessWidget {
  final Map<String, dynamic> kayit;
  final int? onceki;
  final VoidCallback bitti;
  const _SonucAdimi({
    required this.kayit,
    required this.onceki,
    required this.bitti,
  });

  @override
  Widget build(BuildContext context) {
    final pay = MediaQuery.viewPaddingOf(context);
    final h = MediaQuery.sizeOf(context).height;
    final t = durusToplam(kayit);
    final fark = onceki == null ? null : t - onceki!;
    return Stack(
      fit: StackFit.expand,
      children: [
        CustomScrollView(
          physics: const ClampingScrollPhysics(),
          slivers: [
            SliverToBoxAdapter(
              child: SizedBox(
                height: (h * .42).floorToDouble(),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    BastanFoto(
                      yol: kayitYol(kayit),
                      kayit: kayit['id'] as String?,
                      dip: .62,
                      altBas: .45,
                    ),
                    Positioned(
                      left: Olcu.kenar,
                      right: Olcu.kenar,
                      bottom: 4,
                      child: IgnorePointer(
                        child: PuanBasi(
                          puan: t,
                          bastan: true,
                          alt: fark == null
                              ? context.m('İlk puanın', 'Your first score')
                              : fark == 0
                              ? context.m(
                                  'Son testle aynı',
                                  'Same as your last check',
                                )
                              : context.m(
                                  'Son testten ${fark > 0 ? '+' : ''}$fark',
                                  '{0}{1} since your last check',
                                  [fark > 0 ? '+' : '', fark],
                                ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: Olcu.enGenis),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(
                      Olcu.kenar,
                      26,
                      Olcu.kenar,
                      0,
                    ),
                    child: SapmaCizimi(kayit, satir: 72),
                  ),
                ),
              ),
            ),
            SliverToBoxAdapter(child: SizedBox(height: 110 + pay.bottom)),
          ],
        ),
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          child: DipAlan(
            child: AnaDugme(
              context.m('Hareketlerini gör', 'See your moves'),
              dokun: bitti,
            ),
          ),
        ),
      ],
    );
  }
}

/// Toplam puan: büyük sayı, yanında ne demek olduğu.
class PuanBasi extends StatelessWidget {
  final int puan;
  final String alt;

  /// Sıfırdan saysın mı.
  final bool bastan;
  const PuanBasi({
    super.key,
    required this.puan,
    required this.alt,
    this.bastan = false,
  });

  @override
  Widget build(BuildContext context) => Row(
    crossAxisAlignment: CrossAxisAlignment.end,
    children: [
      TweenAnimationBuilder<double>(
        tween: Tween(begin: bastan ? 0 : puan.toDouble(), end: puan.toDouble()),
        duration: const Duration(milliseconds: 1100),
        curve: Hareket.agir,
        builder: (_, v, _) => Text(
          '${v.round()}',
          style: dar(112, sat: .86),
          textScaler: TextScaler.noScaling,
        ),
      ),
      const SizedBox(width: 14),
      Expanded(
        child: Padding(
          padding: const EdgeInsets.only(bottom: 9),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(context.sayi(durusYorum(context, puan)), style: baslik(22)),
              const SizedBox(height: 4),
              Text(context.sayi(alt), style: yazi(15, k: 560, sat: 1.25)),
            ],
          ),
        ),
      ),
    ],
  );
}

/// Adım şeridinin altından başlayan, başı üstte tutan fotoğraf: kulak ve
/// omuz görünür.
class BastanFoto extends StatelessWidget {
  final String yol;
  final String? kayit;
  final double dip, altBas;
  final VoidCallback? dokun;
  const BastanFoto({
    super.key,
    required this.yol,
    this.kayit,
    this.dip = .8,
    this.altBas = .72,
    this.dokun,
  });

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.only(top: MediaQuery.viewPaddingOf(context).top + 26),
    child: Stack(
      fit: StackFit.expand,
      children: [
        CekulluFoto(
          yol: yol,
          kayit: kayit,
          dip: dip,
          perde: false,
          hiza: Alignment.topCenter,
          dokun: dokun,
        ),
        IgnorePointer(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: const [
                  Renk.zemin,
                  Color(0x000F131A),
                  Color(0x000F131A),
                  Renk.zemin,
                ],
                stops: [0, .2, altBas, 1],
              ),
            ),
          ),
        ),
      ],
    ),
  );
}

/// Yandan insan başı, sağa bakar: enseden başlar, boynun önünde biter.
/// [x], [y] kulağın yeri.
Path _profil(double x, double y) => Path()
  ..moveTo(x - 6, y + 17)
  ..cubicTo(x - 8, y + 10, x - 15, y + 6, x - 15, y - 4)
  ..cubicTo(x - 15, y - 15, x - 8, y - 20, x + 1, y - 20)
  ..cubicTo(x + 9, y - 20, x + 13.5, y - 15, x + 13.5, y - 9)
  ..quadraticBezierTo(x + 13.2, y - 6.5, x + 13.6, y - 5)
  ..lineTo(x + 17, y + 1)
  ..quadraticBezierTo(x + 17.2, y + 2.8, x + 14.4, y + 3)
  ..lineTo(x + 15.2, y + 5.6)
  ..lineTo(x + 13.8, y + 7)
  ..lineTo(x + 14.6, y + 8.8)
  ..quadraticBezierTo(x + 13, y + 10.4, x + 14, y + 12.2)
  ..quadraticBezierTo(x + 13.8, y + 15.6, x + 9.6, y + 15.4)
  ..quadraticBezierTo(x + 5, y + 14.6, x + 4, y + 19);
