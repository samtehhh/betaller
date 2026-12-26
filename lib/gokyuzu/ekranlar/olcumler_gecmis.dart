import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/app_provider.dart';
import '../../utils/height_reference.dart';
import '../../utils/num_format.dart';
import '../parcalar.dart';
import '../tema.dart';
import 'boyum_bolum.dart' show bosluksuz;
import 'boyum_hesap.dart' show BoyVeri;
import 'olc_direk.dart';
import 'olc_sonuc.dart' show isaretli;
import 'olc_yaz.dart';

/// Eski boylar: her yaşın boyu yazıldıkça üstteki yol çizilir. Bilinmeyen
/// yaş boş kalır.
class GecmisBoylarEkrani extends StatefulWidget {
  const GecmisBoylarEkrani({super.key});
  @override
  State<GecmisBoylarEkrani> createState() => _GecmisBoylarEkraniState();
}

class _GecmisBoylarEkraniState extends State<GecmisBoylarEkrani> {
  late final Map<int, double> _ilk;
  late final Map<int, double> _boy;
  late final List<int> _yaslar;
  late final double _yas, _bugun;
  late final bool _erkek;

  @override
  void initState() {
    super.initState();
    unawaited(DirekResim.yukle());
    final p = context.read<AppProvider>();
    _ilk = Map.of(p.pastHeights);
    _boy = Map.of(_ilk);
    _yas = (p.profile?.ageInMonths ?? 192) / 12;
    _bugun = p.latestHeight;
    _erkek = p.profile?.gender != 'female';
    final y = p.profile?.age ?? 16;
    final (az, cok) = y > 20 ? (10, 20) : (math.min(8, y - 3), y - 1);
    _yaslar = [for (var a = cok; a >= math.max(2, az); a--) a];
  }

  bool get _degisti =>
      _boy.length != _ilk.length ||
      _boy.entries.any((e) => _ilk[e.key] != e.value);

  /// Yazı kutusunun açılış değeri: en yakın bilinen boyla aynı sıradaki
  /// yaşıtın boyu. Kaydedilmez, yalnız başlangıçtır.
  double _baslangic(int yas) {
    var a = _yas, h = _bugun;
    for (final e in _boy.entries) {
      if ((e.key - yas).abs() < (a - yas).abs()) {
        a = e.key.toDouble();
        h = e.value;
      }
    }
    double ay(double y) => (y * 12)
        .clamp(HeightReference.minMonths, HeightReference.maxMonths)
        .toDouble();
    final z = HeightReference.zScore(h, ay(a), _erkek).clamp(-2.5, 2.5);
    return (HeightReference.heightAtZ(
      z.toDouble(),
      ay(yas.toDouble()),
      _erkek,
    )).roundToDouble();
  }

  Future<void> _yaz(int yas) async {
    final cm = await boyYaz(
      context,
      cm: _boy[yas] ?? _baslangic(yas),
      ad: context.m('$yas yaşındaki boyun', 'Your height at {0}', [yas]),
    );
    if (cm != null && mounted) setState(() => _boy[yas] = cm);
  }

  void _adim(int yas, double d) => setState(
    () => _boy[yas] = ((_boy[yas]! + d) * 10).round().clamp(500, 2300) / 10,
  );

  void _kaydet() {
    // savePastHeights haritanın tamamını yazar; burada görünmeyen yaşlar
    // da _boy'da durduğu için kaybolmaz.
    context.read<AppProvider>().savePastHeights(Map.of(_boy));
    haberVer(
      context,
      context.m('Eski boyların kaydedildi', 'Past heights saved'),
      alt: 110,
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final u = context.read<AppProvider>().units;
    final adim = u.imperialHeight ? 2.54 / 4 : .5;
    final satirlar = <Widget>[];
    for (final (i, a) in _yaslar.indexed) {
      final h = _boy[a];
      final once = (_boy.keys.where((k) => k < a).toList()..sort()).lastOrNull;
      final f = h == null || once == null ? null : h - _boy[once]!;
      final ters = f != null && f < -.05 || h != null && h > _bugun + .05;
      final String? alt = h == null
          ? null
          : h > _bugun + .05
          ? context.m('Bugünkünden uzun', 'Taller than today')
          : f == null
          ? null
          : f < -.05
          ? context.m('$once yaştakinden kısa', 'Shorter than at {0}', [once])
          : a - once! > 1
          ? context.m(
              '${isaretli(u.heightNumber(f))}\u00A0${u.heightLabel}\n$once yaştan beri',
              '{0}\u00A0{1}\nsince {2}',
              [isaretli(u.heightNumber(f)), u.heightLabel, once],
            )
          : '${isaretli(u.heightNumber(f))}\u00A0${u.heightLabel}';
      satirlar.add(
        Container(
          constraints: const BoxConstraints(minHeight: 66),
          decoration: i == 0
              ? null
              : const BoxDecoration(
                  border: Border(top: BorderSide(color: Color(0x12FFECD6))),
                ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.m('$a yaş', 'Age {0}', [a]),
                      style: yazi(
                        17,
                        k: h == null ? 520 : 680,
                        renk: h == null ? Renk.ikinci : Renk.kemik,
                        sat: 1.2,
                      ),
                    ),
                    if (alt != null)
                      Text(
                        context.sayi(alt),
                        style: yazi(
                          14,
                          k: 560,
                          sat: 1.25,
                          renk: ters ? Renk.kizil : Renk.ikinci,
                        ),
                      ),
                  ],
                ),
              ),
              if (h == null)
                IkinciDugme(
                  context.m('Ekle', 'Add'),
                  simge: const Simge(Cizim.arti, boy: 16, kalin: 2.4),
                  etiket: context.m(
                    '$a yaşındaki boyunu ekle',
                    'Add your height at {0}',
                    [a],
                  ),
                  dokun: () => _yaz(a),
                )
              else ...[
                ArtiEksi(
                  deger: u.imperialHeight ? u.formatHeight(h) : h.fixedL(1),
                  en: 72,
                  azalt: () => _adim(a, -adim),
                  artir: () => _adim(a, adim),
                  yaz: () => _yaz(a),
                ),
                Basilir(
                  dokun: () => setState(() => _boy.remove(a)),
                  etiket: context.m(
                    '$a yaşındaki boyu kaldır',
                    'Remove the height at {0}',
                    [a],
                  ),
                  child: const SizedBox(
                    width: 40,
                    height: 44,
                    child: Align(
                      alignment: AlignmentDirectional.centerEnd,
                      child: Simge(Cizim.kapat, boy: 17, renk: Renk.sonuk),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      );
    }
    return PopScope(
      canPop: !_degisti,
      onPopInvokedWithResult: (gitti, _) async {
        if (gitti) return;
        final cik = await onayAl(
          context,
          soru: context.m('Kaydetmeden çıkılsın mı?', 'Leave without saving?'),
          aciklama: context.m(
            'Az önce yazdığın boylar gider.',
            'The heights you just typed will be lost.',
          ),
          evet: context.m('Çık', 'Leave'),
          hayir: context.m('Burada kal', 'Stay here'),
          sil: true,
        );
        if (cik && context.mounted) {
          setState(() {
            _boy
              ..clear()
              ..addAll(_ilk);
          });
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (context.mounted) Navigator.pop(context);
          });
        }
      },
      child: AltSayfa(
        ad: context.m('Eski boyların', 'Past heights'),
        alt: context.m(
          'Bildiklerini yaz, bilmediğin yaşı boş bırak',
          'Fill in what you know, leave the rest',
        ),
        dilimler: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(
                Olcu.kenar,
                8,
                0,
                8,
              ),
              child: TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: 1),
                duration: const Duration(milliseconds: 900),
                curve: Hareket.agir,
                builder: (_, f, _) => RepaintBoundary(
                  child: CustomPaint(
                    size: const Size(double.infinity, 214),
                    painter: _YolBoya(
                      boy: Map.of(_boy),
                      ilkYas: _yaslar.last,
                      yas: _yas,
                      bugun: _bugun,
                      erkek: _erkek,
                      f: f,
                      sen: context.m('Bugün', 'Today'),
                      orta: context.m(
                        'Yaşıtlarının ortası',
                        'Middle of your age',
                      ),
                      sayi: (x) =>
                          u.imperialHeight ? u.formatHeight(x) : x.fixedL(1),
                    ),
                  ),
                ),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: Olcu.kenar),
            sliver: SliverList.list(
              children: [
                ...satirlar,
                Padding(
                  padding: const EdgeInsets.only(top: 14),
                  child: Text(
                    context.m(
                      'Karnende, sağlık ocağı kaydında ya da kapı pervazındaki çizgilerde yazar. Bugünkü boyun ${bosluksuz(u.formatHeight(_bugun))}.',
                      'Check school cards, doctor records or the marks on a door frame. You are {0} today.',
                      [bosluksuz(u.formatHeight(_bugun))],
                    ),
                    style: ince(15),
                  ),
                ),
              ],
            ),
          ),
        ],
        dip: AnaDugme(
          context.m('Kaydet', 'Save'),
          dokun: _degisti ? _kaydet : null,
        ),
      ),
    );
  }
}

class _YolBoya extends CustomPainter {
  final Map<int, double> boy;
  final int ilkYas;
  final double yas, bugun, f;
  final bool erkek;
  final String sen, orta;
  final String Function(double) sayi;
  const _YolBoya({
    required this.boy,
    required this.ilkYas,
    required this.yas,
    required this.bugun,
    required this.erkek,
    required this.f,
    required this.sen,
    required this.orta,
    required this.sayi,
  });

  double _ort(double a) => HeightReference.heightAtPercentile(
    50,
    (a * 12)
        .clamp(HeightReference.minMonths, HeightReference.maxMonths)
        .toDouble(),
    erkek,
  );

  @override
  void paint(Canvas c, Size z) {
    const alt = 26.0, pw = 30.0;
    final sag = z.width - pw - 20;
    final son = math.min(yas, 21.0);
    final n = [
      for (final e in boy.entries)
        if (e.key < yas && e.key >= ilkYas) (e.key.toDouble(), e.value),
    ]..sort((a, b) => a.$1.compareTo(b.$1));
    var az = math.min(_ort(ilkYas.toDouble()), bugun);
    var cok = math.max(bugun, _ort(son));
    for (final (_, h) in n) {
      az = math.min(az, h);
      cok = math.max(cok, h);
    }
    final cm = (z.height - alt - 44) / math.max(6, cok - az);
    double y(double h) => z.height - alt - 8 - (h - az) * cm;
    double x(double a) => 4 + (a - ilkYas) / (son - ilkYas) * (sag - 34);

    final d = Rect.fromLTWH(z.width - pw - 20, 0, pw, z.height);
    direkGolgesi(c, d, g: .45, bul: 8);
    direkCiz(c, d, ustDeger: bugun + y(bugun) / cm, cm: cm, bant: 5);

    // yaşıtların ortası
    final o = Path();
    for (var i = 0; i <= 40; i++) {
      final a = ilkYas + (son - ilkYas) * i / 40;
      i == 0 ? o.moveTo(x(a), y(_ort(a))) : o.lineTo(x(a), y(_ort(a)));
    }
    c.drawPath(
      o,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.6
        ..color = Renk.kemik.withValues(alpha: .3),
    );

    final hep = [...n, (son, bugun)];
    if (hep.length > 1) {
      final yol = Path()..moveTo(x(hep.first.$1), y(hep.first.$2));
      for (final (a, h) in hep.skip(1)) {
        yol.lineTo(x(a), y(h));
      }
      var ciz = yol;
      if (f < 1) {
        ciz = Path();
        for (final m in yol.computeMetrics()) {
          ciz.addPath(m.extractPath(0, m.length * f), Offset.zero);
        }
      }
      c.drawPath(
        ciz,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round
          ..strokeWidth = 4.4
          ..color = Renk.kemik,
      );
    }
    final p = Paint();
    final dolu = <Rect>[
      Rect.fromCenter(
        center: Offset(x(son), y(bugun) - 12),
        width: 60,
        height: 50,
      ),
    ];
    for (final (a, h) in n.reversed) {
      final q = Offset(x(a), y(h));
      c.drawCircle(q, 5.4, p..color = Renk.kemik);
      final st = yazi(13.5, k: 700);
      final w = metin(sayi(h), st).width;
      final k = Rect.fromLTWH(q.dx + 11, q.dy - 1, w, 16);
      if (k.right > sag - 4 || dolu.any((r) => r.overlaps(k))) continue;
      dolu.add(k);
      metinCiz(c, sayi(h), k.left, q.dy + 13, st, saydam: yumusak(f, .4, 1));
    }
    // İnce yolun adı, altında ilk boş yerde.
    final os = yazi(13.5, k: 600, renk: Renk.ikinci);
    final ow = metin(orta, os).width;
    var adli = false;
    for (final o in const [.3, .45, .12, .58]) {
      final a = ilkYas + (son - ilkYas) * o;
      final k = Rect.fromLTWH(x(a) + 14, y(_ort(a)) + 10, ow, 18);
      final altta = n.every((e) => (e.$1 - a).abs() > 2.5) || n.isEmpty;
      if (altta && k.right < sag - 4 && !dolu.any((r) => r.overlaps(k))) {
        metinCiz(c, orta, k.left, k.bottom - 4, os);
        adli = true;
        break;
      }
    }
    // Altı doluysa üstüne; kendi yolu oradan geçmiyorsa.
    for (final o in const [.5, .62, .4]) {
      if (adli) break;
      final a = ilkYas + (son - ilkYas) * o;
      final k = Rect.fromLTWH(x(a) - ow - 14, y(_ort(a)) - 24, ow, 18);
      final benim = BoyVeri.aradaOku(hep, a);
      if (k.left < 0 || benim == null || y(benim) < k.bottom + 2) continue;
      metinCiz(c, orta, k.left, k.bottom - 4, os);
      adli = true;
    }
    final u = Offset(x(son), y(bugun));
    c.drawCircle(u, 9, p..color = Renk.kemik);
    c.drawCircle(u, 6.2, p..color = Renk.mor2);
    metinCiz(c, sayi(bugun), u.dx + 9, u.dy - 17, dar(22), yan: 1);
    c.drawRect(
      Rect.fromLTWH(d.left - 3, u.dy - 1.6, pw + 3, 3.2),
      p..color = Renk.mor2,
    );
    final adim = (son - ilkYas) > 9 ? 2 : 1;
    for (var a = ilkYas; a < son - .25; a += adim) {
      metinCiz(
        c,
        '$a',
        x(a.toDouble()),
        z.height - 6,
        yazi(13, k: 620, renk: boy.containsKey(a) ? Renk.kemik : Renk.sonuk),
        yan: a == ilkYas ? .2 : .5,
      );
    }
  }

  @override
  bool shouldRepaint(_YolBoya e) => true;
}
