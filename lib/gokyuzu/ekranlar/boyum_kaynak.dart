import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';
import '../parcalar.dart';
import '../tema.dart';
import '../yollar.dart';
import 'boyum_bolum.dart' show Canlan, bosluksuz;
import 'boyum_hesap.dart';
import 'olc_direk.dart';

/// "Santimler nereden geliyor": bugünkü boyla tahmin arası, direğin üstünde
/// gerçek oranıyla üç renge boyanır.
Future<void> kaynakYapragi(BuildContext context, BoyVeri v) {
  final u = v.p.units;
  final l = AppLocalizations.of(context)!;
  final t = v.p.prediction;
  final gen = t?.geneticGain ?? 0;
  final durus = math.min(t?.postureGain ?? 0.0, t?.lifestyleGain ?? 0.0);
  final yasam = math.max(0.0, (t?.lifestyleGain ?? 0) - durus);
  final top = gen + durus + yasam;
  // Paylar ekrandaki farka ölçeklenir; toplam hep tutar.
  final k = top <= 0 ? 0.0 : v.kalan / top;
  final paylar = [
    _Pay(
      l.anSourcesPosture,
      durus * k,
      Renk.mavi,
      const Color(0xFF3E7DBB),
      context.m(
        'Dik durunca hemen görünen kısım',
        'The part that shows as soon as you stand straight',
      ),
    ),
    _Pay(
      l.anSourcesHabits,
      yasam * k,
      Renk.toprak,
      const Color(0xFFA9713F),
      context.m('Her gün yaptıkların', 'What you do every day'),
    ),
    _Pay(
      l.anSourcesGenes,
      gen * k,
      Renk.kemik,
      const Color(0xFFB9AE99),
      v.yetiskin
          ? context.m('Ailenden gelen', 'What runs in your family')
          : context.m(
              'Annenle babanın boyu ve önündeki yıllar',
              'Your parents\' height and the years ahead',
            ),
    ),
  ].where((p) => p.cm >= .05).toList();

  return yaprakAc<void>(
    context,
    baslikYazi: context.m(
      'Kalan ${bosluksuz(u.formatHeightAmount(v.kalan))}',
      '{0} to go',
      [bosluksuz(u.formatHeightAmount(v.kalan))],
    ),
    altYazi: context.m(
      'Bugün ${bosluksuz(u.formatHeight(v.boy))}, ${v.yetiskin ? 'ulaşabileceğin' : '21 yaşında'} ${bosluksuz(u.formatHeight(v.pot))}',
      v.yetiskin ? '{0} today, {1} within reach' : '{0} today, {1} at 21',
      [bosluksuz(u.formatHeight(v.boy)), bosluksuz(u.formatHeight(v.pot))],
    ),
    yap: (c) => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _Kaynak(
          v: v,
          paylar: paylar,
          yaz: (x) => bosluksuz(u.formatHeightAmount(x)),
        ),
        const SizedBox(height: 22),
        if (paylar.any((p) => p.renk == Renk.mavi))
          IkinciDugme(
            c.m('Duruşunu kontrol et', 'Check your posture'),
            genis: true,
            yuk: 52,
            punto: 16,
            kose: Olcu.dugmeKose,
            dokun: () {
              Navigator.pop(c);
              durusAc(context);
            },
          ),
      ],
    ),
  );
}

class _Pay {
  final String ad, alt;
  final double cm;
  final Color renk, koyu;
  const _Pay(this.ad, this.cm, this.renk, this.koyu, this.alt);
}

class _Kaynak extends StatelessWidget {
  final BoyVeri v;
  final List<_Pay> paylar;
  final String Function(double) yaz;
  const _Kaynak({required this.v, required this.paylar, required this.yaz});

  static const _satir = 82.0;

  @override
  Widget build(BuildContext context) {
    final olc = MediaQuery.textScalerOf(context).scale(1).clamp(1.0, 1.3);
    final satir = _satir * olc;
    final yuk = math.max(250.0, paylar.length * satir + 34);
    // Renkli kısım 34 (altta direğin bugünkü boyu) ile tepe arasında.
    final cm = (yuk - 44) / math.max(.1, v.kalan);
    // Etiketler payların ortasında durur, sıkışınca açılır. Alttan yukarı.
    final orta = <double>[];
    var y = yuk - 34;
    for (final p in paylar) {
      orta.add(y - p.cm * cm / 2);
      y -= p.cm * cm;
    }
    final yer = [...orta];
    for (var i = 0; i < yer.length; i++) {
      final enAlt = i == 0 ? yuk - satir / 2 : yer[i - 1] - satir;
      yer[i] = math.min(yer[i], enAlt);
    }
    for (var i = yer.length - 1; i >= 0; i--) {
      final enUst = i == yer.length - 1 ? satir / 2 : yer[i + 1] + satir;
      yer[i] = math.max(yer[i], enUst);
    }
    return SizedBox(
      height: yuk,
      child: Stack(
        children: [
          Positioned(
            left: 0,
            top: 0,
            bottom: 0,
            width: 122,
            child: Canlan(
              yuk: yuk,
              boya: (f) => _KaynakBoya(
                v: v,
                paylar: paylar,
                cm: cm,
                f: f,
                orta: orta,
                yer: yer,
              ),
            ),
          ),
          for (var i = 0; i < paylar.length; i++)
            Positioned(
              left: 130,
              right: 0,
              top: yer[i] - satir / 2,
              height: satir,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.sayi('+${yaz(paylar[i].cm)}'),
                    style: dar(27, renk: paylar[i].renk),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    context.sayi(paylar[i].ad),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: yazi(15.5, k: 650, sat: 1.2),
                  ),
                  Text(
                    context.sayi(paylar[i].alt),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: yazi(13.5, renk: Renk.ikinci, sat: 1.2),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _KaynakBoya extends CustomPainter {
  final BoyVeri v;
  final List<_Pay> paylar;
  final double cm, f;
  final List<double> orta, yer;
  const _KaynakBoya({
    required this.v,
    required this.paylar,
    required this.cm,
    required this.f,
    required this.orta,
    required this.yer,
  });

  @override
  void paint(Canvas c, Size z) {
    const w = 72.0;
    final y0 = z.height - 34;
    final tam = Rect.fromLTRB(0, 10, w, z.height);
    c.save();
    c.clipRRect(
      RRect.fromRectAndCorners(
        tam,
        topLeft: const Radius.circular(3),
        topRight: const Radius.circular(3),
      ),
    );
    direkCiz(c, tam, ustDeger: v.boy + (y0 - 10) / cm, cm: cm);
    // Henüz uzanmamış yer koyu durur, paylar alttan sırayla boyanır.
    c.drawRect(
      Rect.fromLTRB(0, 10, w, y0),
      Paint()..color = const Color(0xD912161D),
    );
    var y = y0;
    var kalan = v.kalan * f;
    for (final p in paylar) {
      final h = math.min(p.cm, kalan) * cm;
      if (h <= 0) break;
      final r = Rect.fromLTRB(0, y - h, w, y);
      c.drawRect(r, Paint()..color = p.renk);
      if (DirekResim.golge != null) {
        resimCiz(c, DirekResim.golge!, r);
        resimCiz(c, DirekResim.parla!, r, saydam: .7);
      }
      y -= h;
      kalan -= p.cm;
    }
    // çentikler: her yarım santim
    final adim = cm > 60 ? .1 : .5;
    final p = Paint();
    for (var h = (v.boy / adim).ceil() * adim; h < v.pot; h += adim) {
      final yy = y0 - (h - v.boy) * cm;
      final t = (h - h.round()).abs() < .01;
      c.drawRect(
        Rect.fromLTWH(w - (t ? 22 : 11), yy - .7, t ? 22 : 11, 1.4),
        p..color = const Color(0xB31A2230),
      );
    }
    c.restore();
    c.drawRect(Rect.fromLTWH(0, y0 - 1.6, w + 8, 3.2), p..color = Renk.mor2);
    // paydan etiketine ince bağ
    for (var i = 0; i < paylar.length; i++) {
      final yol = Path()
        ..moveTo(w + 6, orta[i])
        ..cubicTo(w + 24, orta[i], w + 26, yer[i], w + 44, yer[i]);
      c.drawPath(
        yol,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.4
          ..color = paylar[i].renk.withValues(alpha: .6 * yumusak(f, .5, 1)),
      );
    }
  }

  @override
  bool shouldRepaint(_KaynakBoya e) => e.f != f;
}
