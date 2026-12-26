import 'dart:math' as math;

import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart' hide TextDirection;

import '../../l10n/app_localizations.dart';
import '../../utils/meal_plan.dart';
import '../../widgets/plan_widgets.dart';
import '../parcalar.dart';
import '../tema.dart';
import '../../utils/num_format.dart';

// Beslenme, Tarifler ve Pro sayfasının ortak çizimleri.

/// "1.300" / "1,300"
String binlik(num v) =>
    NumberFormat.decimalPattern(Intl.defaultLocale ?? 'en').format(v.round());

/// "9" ya da "9,5": tam sayıysa kesirsiz.
String kisaSayi(num v) {
  final f = NumberFormat.decimalPattern(Intl.defaultLocale ?? 'en')
    ..maximumFractionDigits = v.abs() < 10 ? 1 : 0;
  return f.format(v);
}

/// Veri tablolarındaki İngilizce yazılmış miktar ("1,300 mg", "2.6 mg")
/// ekranın diline çevrilir: "1.300 mg", "2,6 mg".
String miktarDili(String s) {
  final d = Intl.defaultLocale ?? 'en';
  return s
      .replaceAll(' RAE', '')
      .replaceAllMapped(RegExp(r'\d[\d,]*(\.\d+)?'), (m) {
        final h = m[0]!.replaceAll(',', '').replaceAll(RegExp(r'\.0+$'), '');
        final n = num.tryParse(h);
        if (n == null) return m[0]!;
        final kesir = h.contains('.') ? h.length - h.indexOf('.') - 1 : 0;
        return (NumberFormat.decimalPattern(d)
              ..minimumFractionDigits = kesir
              ..maximumFractionDigits = kesir)
            .format(n);
      })
      .replaceAllMapped(RegExp(r'[A-Za-z]+'), (m) => birimL(m[0]!))
      .replaceAll(' ', '\u00A0');
}

/// Miktarın içindeki ilk sayı: "~1,000 IU" → 1000.
double miktarSayi(String s) {
  final m = RegExp(r'\d[\d,]*(\.\d+)?').firstMatch(s);
  return m == null ? 0 : double.parse(m[0]!.replaceAll(',', ''));
}

/// Metni ölçüp çizen kısa yol; genişliğini döner.
double yaziCiz(
  Canvas c,
  String s,
  TextStyle stil,
  Offset o, {
  double yasla = 0,
  double enCok = double.infinity,
}) {
  final o1 = siganOran(s, stil, enCok, satir: 1, enAz: .68);
  final t = TextPainter(
    text: TextSpan(
      text: s,
      style: o1 == 1 ? stil : stil.copyWith(fontSize: stil.fontSize! * o1),
    ),
    textDirection: yaziYonu(s),
    maxLines: 1,
    ellipsis: '…',
  )..layout(maxWidth: enCok);
  t.paint(c, o - Offset(t.width * yasla, 0));
  return t.width;
}

/// Bir ölçekte okunur aralık: en çok [n] büyük çentik.
double okunurAdim(double en, [int n = 5]) {
  if (en <= 0) return 1;
  final ham = en / n;
  final us = math.pow(10, (math.log(ham) / math.ln10).floor()).toDouble();
  for (final k in const [1, 2, 5, 10]) {
    if (us * k >= ham) return us * k;
  }
  return us * 10;
}

/// Bir kez dolan çizimlerin ortak canlanması.
class Dolan extends StatelessWidget {
  final Widget Function(double t) yap;
  final Duration sure;
  const Dolan({
    super.key,
    required this.yap,
    this.sure = const Duration(milliseconds: 900),
  });
  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<double>(
    tween: Tween(
      begin: MediaQuery.disableAnimationsOf(context) ? 1 : 0,
      end: 1,
    ),
    duration: sure,
    curve: Hareket.agir,
    builder: (_, t, _) => yap(t),
  );
}

/// Günün proteini cetvelde: her öğün kendi gramı kadar yer kaplar, yenen
/// dolu, kalan çerçeve. Çentik 5 g, uzun çentik 20 g.
class ProteinCetveli extends StatelessWidget {
  final DayMenu menu;
  final int hedef;

  /// Yenen öğünlerin sırası; null ise bütün öğünler dolu çizilir.
  final Set<int>? yenen;
  const ProteinCetveli({
    super.key,
    required this.menu,
    required this.hedef,
    this.yenen,
  });

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    // Dar bloğa "Akşam Yemeği" sığmaz: Türkçede "Öğle", "Ara", "Akşam" yeter.
    // Malaycada "Makan" (yemek) düşer, "Tengah Hari", "Malam" kalır.
    String kisa(String s) => switch (l.localeName) {
      'tr' => s.split(' ').first,
      'ms' when s.startsWith('Makan ') => s[6].toUpperCase() + s.substring(7),
      _ => s,
    };
    return Dolan(
      yap: (t) => CustomPaint(
        size: const Size(double.infinity, 92),
        painter: _ProteinBoya(
          [for (final m in menu.meals) m.protein],
          [for (final m in menu.meals) kisa(mealSlotLabel(l, m.slot))],
          hedef,
          yenen,
          t,
        ),
      ),
    );
  }
}

class _ProteinBoya extends CustomPainter {
  final List<double> gram;
  final List<String> ad;
  final int hedef;
  final Set<int>? yenen;
  final double t;
  const _ProteinBoya(this.gram, this.ad, this.hedef, this.yenen, this.t);

  @override
  void paint(Canvas c, Size s) {
    final toplam = gram.fold(0.0, (a, b) => a + b);
    final uc = math.max(toplam, hedef.toDouble()) + 1;
    double x(double g) => g / uc * s.width;
    const ust = 20.0, yuk = 34.0;
    var g0 = 0.0;
    for (var i = 0; i < gram.length; i++) {
      final a = x(g0) * t, b = x(g0 + gram[i]) * t - 3;
      final dolu = yenen == null || yenen!.contains(i);
      if (b > a) {
        final rr = RRect.fromLTRBR(
          a,
          ust,
          b,
          ust + yuk,
          const Radius.circular(7),
        );
        c.drawRRect(
          rr,
          Paint()
            ..color = dolu ? Renk.toprak : Renk.toprak.withValues(alpha: .2),
        );
        if (t > .7) {
          final o = ((t - .7) / .3).clamp(0.0, 1.0);
          final en = b - a;
          yaziCiz(
            c,
            '${gram[i].round()}',
            dar(
              19,
              renk: (dolu ? Renk.murekkep : Renk.kemik).withValues(alpha: o),
            ),
            Offset(a + 8, ust + 8),
          );
          if (en > 34) {
            yaziCiz(
              c,
              ad[i],
              yazi(12, k: 600, renk: Renk.ikinci.withValues(alpha: o), sat: 1),
              Offset(a + 1, 0),
              enCok: en - 2,
            );
          }
        }
      }
      g0 += gram[i];
    }
    final p = Paint();
    const cy = ust + yuk + 6;
    final hx = math.min(x(hedef.toDouble()), s.width - 2);
    final hedefYazi = '$hedef\u00A0${birimL('g')}';
    final hedefStil = yazi(12.5, k: 700, sat: 1);
    final hedefEn = (TextPainter(
      text: TextSpan(text: hedefYazi, style: hedefStil),
      textDirection: TextDirection.ltr,
    )..layout()).width;
    for (var g = 0; g <= uc; g += 5) {
      final uzun = g % 20 == 0;
      p.color = Renk.kemik.withValues(alpha: uzun ? .6 : .26);
      c.drawRect(Rect.fromLTWH(x(g.toDouble()), cy, 1.5, uzun ? 11 : 6), p);
      // Hedefin yazısı çizgisinin soluna uzanır; ara sayı ona değmez.
      final gx = x(g.toDouble());
      if (uzun && (gx + 14 < hx + 2 - hedefEn || gx - 14 > hx + 2)) {
        yaziCiz(
          c,
          '$g',
          yazi(11.5, k: 560, renk: Renk.sonuk, sat: 1),
          Offset(x(g.toDouble()), cy + 15),
          yasla: g == 0 ? 0 : .5,
        );
      }
    }
    // Hedef çizgisi blokların üstünden geçer.
    p.color = Renk.kemik;
    c.drawRect(Rect.fromLTWH(hx, ust - 4, 2, yuk + 21), p);
    yaziCiz(c, hedefYazi, hedefStil, Offset(hx + 2, cy + 15), yasla: 1);
  }

  @override
  bool shouldRepaint(_ProteinBoya e) =>
      e.t != t ||
      e.hedef != hedef ||
      e.yenen?.length != yenen?.length ||
      e.gram.length != gram.length ||
      e.gram.fold(0.0, (a, b) => a + b) != gram.fold(0.0, (a, b) => a + b);
}

/// 0'dan ihtiyaca giden cetvel. Dolan kısım [var_], uzun çentikte sayı yazar.
class IhtiyacCetveli extends StatelessWidget {
  final double ihtiyac;
  final double? var_;
  final Color renk;
  final double yuk;
  const IhtiyacCetveli({
    super.key,
    required this.ihtiyac,
    this.var_,
    this.renk = Renk.toprak,
    this.yuk = 44,
  });

  @override
  Widget build(BuildContext context) => Dolan(
    yap: (t) => CustomPaint(
      size: Size(double.infinity, yuk),
      painter: _IhtiyacBoya(ihtiyac, (var_ ?? 0) * t, renk, yuk),
    ),
  );
}

class _IhtiyacBoya extends CustomPainter {
  final double ihtiyac, var_, yuk;
  final Color renk;
  const _IhtiyacBoya(this.ihtiyac, this.var_, this.renk, this.yuk);
  @override
  void paint(Canvas c, Size s) {
    final uc = math.max(ihtiyac, var_);
    final adim = okunurAdim(uc, 4);
    final kucuk = adim / 10;
    double x(double v) => v / uc * (s.width - 2);
    final p = Paint();
    final n = (uc / kucuk + 1e-6).floor();
    for (var i = 0; i <= n; i++) {
      final v = i * kucuk;
      final uzun = i % 10 == 0, orta = i % 5 == 0;
      final h = uzun ? 24.0 : (orta ? 18.0 : 13.0);
      p.color = v <= var_ + 1e-6 && var_ > 0
          ? renk
          : Renk.kemik.withValues(alpha: uzun ? .5 : .24);
      c.drawRect(Rect.fromLTWH(x(v), 24 - h, 2, h), p);
      if (uzun && yuk > 36 && x(ihtiyac) - x(v) > 46) {
        yaziCiz(
          c,
          v < 10 && adim < 1 ? kisaSayi(v) : binlik(v),
          yazi(12, k: 560, renk: Renk.sonuk, sat: 1),
          Offset(x(v), 31),
          yasla: i == 0 ? 0 : .5,
        );
      }
    }
    p.color = Renk.kemik;
    c.drawRect(Rect.fromLTWH(x(ihtiyac), -4, 2.5, 32), p);
    if (yuk > 36) {
      yaziCiz(
        c,
        ihtiyac < 10 ? kisaSayi(ihtiyac) : binlik(ihtiyac),
        yazi(12.5, k: 700, sat: 1),
        Offset(math.min(x(ihtiyac) + 2, s.width), 31),
        yasla: x(ihtiyac) > s.width - 20 ? 1 : .5,
      );
    }
  }

  @override
  bool shouldRepaint(_IhtiyacBoya e) =>
      e.var_ != var_ || e.ihtiyac != ihtiyac || e.renk != renk;
}

/// Yana kayan süzgeç sırası; sayfa kenarından taşar.
class YanaSira extends StatelessWidget {
  final List<Widget> cocuklar;
  final double ust;
  const YanaSira({super.key, required this.cocuklar, this.ust = 10});
  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.only(top: ust),
    child: SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: Olcu.kenar),
      child: Row(
        children: [
          for (var i = 0; i < cocuklar.length; i++) ...[
            if (i > 0) const SizedBox(width: 8),
            _Ortala(cocuklar[i]),
          ],
        ],
      ),
    ),
  );
}

/// Metindeki uzun çizgi ve okları gündelik noktalamaya çevirir.
String duzTire(String s, {bool liste = false}) => s
    .replaceAll(' — ', liste ? ': ' : ', ')
    .replaceAll(' → ', ': ')
    .replaceAll('–', '-');

/// Bütünün ne kadarı olduğunu gösteren ince çizgi; çeyreklerde çentik.
class OranCizgi extends StatelessWidget {
  final double oran;
  final Color renk;
  const OranCizgi(this.oran, {super.key, this.renk = Renk.toprak});
  @override
  Widget build(BuildContext context) => Dolan(
    yap: (t) => Ayna(
      child: CustomPaint(
        size: const Size(double.infinity, 12),
        painter: _OranBoya(oran * t, renk),
      ),
    ),
  );
}

class _OranBoya extends CustomPainter {
  final double oran;
  final Color renk;
  const _OranBoya(this.oran, this.renk);
  @override
  void paint(Canvas c, Size s) {
    final p = Paint()..color = Renk.kemik.withValues(alpha: .16);
    c.drawRect(Rect.fromLTWH(0, 5, s.width, 1.5), p);
    for (var i = 1; i <= 4; i++) {
      p.color = Renk.kemik.withValues(alpha: i == 4 ? .8 : .3);
      final h = i == 4 ? 12.0 : 7.0;
      c.drawRect(Rect.fromLTWH(s.width * i / 4 - 2, 5.75 - h / 2, 2, h), p);
    }
    final en = (s.width - 3) * oran.clamp(0.0, 1.0);
    if (en <= 0) return;
    p.color = renk;
    c.drawRRect(
      RRect.fromLTRBR(0, 3, math.max(en, 3), 8.5, const Radius.circular(2.5)),
      p,
    );
  }

  @override
  bool shouldRepaint(_OranBoya e) => e.oran != oran || e.renk != renk;
}

/// Dokunulan süzgeç kenarda kesik duruyorsa ortaya kayar.
class _Ortala extends StatelessWidget {
  final Widget child;
  const _Ortala(this.child);
  @override
  Widget build(BuildContext context) {
    Offset? basi;
    return Listener(
      onPointerDown: (e) => basi = e.position,
      onPointerUp: (e) {
        if (basi == null || (e.position - basi!).distance > 12) return;
        Scrollable.ensureVisible(
          context,
          alignment: .5,
          duration: Hareket.orta,
          curve: Hareket.agir,
        );
      },
      child: child,
    );
  }
}
