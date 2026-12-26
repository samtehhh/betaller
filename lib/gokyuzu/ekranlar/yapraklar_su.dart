import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../providers/app_provider.dart';
import '../../utils/haptics.dart';
import '../../utils/num_format.dart';
import '../../utils/units.dart';
import '../eylem.dart';
import '../parcalar.dart';
import '../tema.dart';
import 'bugun_alt_cizim.dart';
import 'yapraklar_hafta.dart';

/// Bugün eklenen miktarlar; yaprak kapanıp açılsa da geri alınabilir.
String _eklenenGun = '';
final _eklenen = <double>[];

class SuYapragi extends StatefulWidget {
  const SuYapragi({super.key});
  @override
  State<SuYapragi> createState() => _SuYapragiState();
}

class _SuYapragiState extends State<SuYapragi> {
  final _d = TextEditingController();
  bool _elle = false;
  String? _hata;

  @override
  void initState() {
    super.initState();
    final g = gunAnahtari(DateTime.now());
    final su = context.read<AppProvider>().todayWater;
    if (_eklenenGun != g || _eklenen.fold(0.0, (a, b) => a + b) > su + .01) {
      _eklenen.clear();
      _eklenenGun = g;
    }
  }

  @override
  void dispose() {
    _d.dispose();
    super.dispose();
  }

  bool _ekle(double litre) {
    if (!suEkle(context, litre)) return false;
    _eklenen.add(litre);
    return true;
  }

  /// Bu yapraktan eklenen son miktar; yoksa en küçük hızlı miktar kadar.
  double _sonEklenen(AppProvider p) => _eklenen.isNotEmpty
      ? _eklenen.last
      : math.min(p.todayWater, p.units.waterQuickAmounts.first);

  void _geriAl(AppProvider p) {
    final v = _sonEklenen(p);
    if (_eklenen.isNotEmpty) _eklenen.removeLast();
    suEkle(context, -v);
  }

  void _elleEkle(UnitPrefs u) {
    final n = double.tryParse(_d.text.replaceAll(',', '.'));
    final litre = n == null
        ? 0.0
        : u.flOz
        ? UnitPrefs.flOzToLitres(n)
        : n / 1000;
    if (litre <= 0 || litre > 3) {
      Haptics.warning();
      setState(
        () => _hata = u.flOz
            ? context.m('1 ile 100 arasında yaz', 'Enter 1 to 100')
            : context.m('1 ile 3000 arasında yaz', 'Enter 1 to 3000'),
      );
      return;
    }
    if (!_ekle(litre)) return;
    FocusScope.of(context).unfocus();
    _d.clear();
    setState(() {
      _elle = false;
      _hata = null;
    });
  }

  String _miktar(UnitPrefs u, double l) => u.flOz
      ? '${UnitPrefs.flOzRounded(l)}\u00A0oz'
      : l >= 1 && (l * 10).roundToDouble() == l * 10
      ? '${l.fixedL(l == l.roundToDouble() ? 0 : 1)}\u00A0${birimL('L')}'
      : '${(l * 1000).round()}\u00A0${birimL('ml')}';

  @override
  Widget build(BuildContext context) {
    final p = context.watch<AppProvider>();
    final u = p.units;
    final su = p.todayWater, hedef = p.waterGoal;
    final kalan = hedef - su;
    final doldu = kalan <= .003;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              flex: 46,
              child: AspectRatio(
                aspectRatio: 158 / 262,
                child: Semantics(
                  label: '${u.formatWater(su)} / ${u.formatWaterTarget(hedef)}',
                  child: SuSurahi(litre: su, hedef: hedef, oz: u.flOz),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              flex: 54,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: AlignmentDirectional.centerStart,
                    child: Row(
                      textDirection: TextDirection.ltr,
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        SayanSayi(
                          su,
                          bicim: u.waterValue,
                          stil: dar(76, k: 850, g: 66, sat: 1),
                          sure: Hareket.uzun,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          context.sayi(
                            '/ ${u.waterTargetValue(hedef)} ${u.waterUnit}',
                          ),
                          style: yazi(17, k: 580, renk: Renk.ikinci),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    doldu
                        ? context.m(
                            'Bugünkü suyun tamam',
                            'That is all your water for today',
                          )
                        : context.m(
                            '${bagla(u.formatWater(kalan))} kaldı',
                            '{0} to go',
                            [bagla(u.formatWater(kalan))],
                          ),
                    style: ince(16),
                  ),
                  const SizedBox(height: 18),
                  for (var s = 0; s < 2; s++) ...[
                    if (s > 0) const SizedBox(height: 8),
                    Row(
                      children: [
                        for (var i = 0; i < 2; i++) ...[
                          if (i > 0) const SizedBox(width: 8),
                          Expanded(
                            child: IkinciDugme(
                              _miktar(u, u.waterQuickAmounts[s * 2 + i]),
                              genis: true,
                              yuk: 52,
                              punto: 16,
                              kose: Olcu.dugmeKose,
                              etiket: context.m(
                                '${_miktar(u, u.waterQuickAmounts[s * 2 + i])} ekle',
                                'Add {0}',
                                [_miktar(u, u.waterQuickAmounts[s * 2 + i])],
                              ),
                              dokun: () =>
                                  _ekle(u.waterQuickAmounts[s * 2 + i]),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        AnimatedSize(
          duration: Hareket.kisa,
          curve: Hareket.agir,
          alignment: Alignment.topCenter,
          child: _elle
              ? Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: YaziAlani(
                        denetci: _d,
                        odak: true,
                        ipucu: u.flOz
                            ? context.m('Kaç oz?', 'How many oz?')
                            : context.m('Kaç ml?', 'How many ml?'),
                        tur: TextInputType.number,
                        bicim: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(4),
                        ],
                        hata: _hata,
                        bitti: () => _elleEkle(u),
                      ),
                    ),
                    const SizedBox(width: 10),
                    AnaDugme(
                      context.m('Ekle', 'Add'),
                      genis: false,
                      yuk: 52,
                      dokun: () => _elleEkle(u),
                    ),
                  ],
                )
              : Row(
                  children: [
                    Expanded(
                      child: _Sessiz(
                        cizim: Cizim.kalem,
                        yazi_: context.m('Kendim yazayım', 'Type an amount'),
                        dokun: () => setState(() => _elle = true),
                      ),
                    ),
                    if (su > .004) ...[
                      const SizedBox(width: 8),
                      Expanded(
                        child: _Sessiz(
                          cizim: Cizim.yenile,
                          yazi_: context.m(
                            '${_miktar(u, _sonEklenen(p))} geri al',
                            'Undo {0}',
                            [_miktar(u, _sonEklenen(p))],
                          ),
                          dokun: () => _geriAl(p),
                        ),
                      ),
                    ],
                  ],
                ),
        ),
        const SizedBox(height: 22),
        Text(context.m('Son 7 gün', 'Last 7 days'), style: baslik(19)),
        const SizedBox(height: 10),
        YediGun(
          kayit: p.waterLog,
          hedef: hedef,
          hedefYazi: context.m(
            'hedef ${bagla(u.formatWaterTarget(hedef))}',
            'goal {0}',
            [bagla(u.formatWaterTarget(hedef))],
          ),
          renk: Renk.mavi,
          yaz: u.waterValue,
        ),
      ],
    );
  }
}

/// Yüzeysiz, simgeli eylem.
class _Sessiz extends StatelessWidget {
  final Cizim cizim;
  final String yazi_;
  final VoidCallback dokun;
  const _Sessiz({
    required this.cizim,
    required this.yazi_,
    required this.dokun,
  });
  @override
  Widget build(BuildContext context) => Basilir(
    dokun: dokun,
    etiket: yazi_,
    child: SizedBox(
      height: 48,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Simge(cizim, boy: 18, renk: Renk.ikinci),
          const SizedBox(width: 8),
          Flexible(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(yazi_, style: yazi(15, k: 600, renk: Renk.ikinci)),
            ),
          ),
        ],
      ),
    ),
  );
}

/// Ölçekli cam sürahi. Çentikler gerçek mililitre (ya da oz); su ağırca
/// yükselir, dökülürken yüzeyi hafif çalkalanır.
class SuSurahi extends StatefulWidget {
  final double litre, hedef;
  final bool oz;
  const SuSurahi({
    super.key,
    required this.litre,
    required this.hedef,
    required this.oz,
  });
  @override
  State<SuSurahi> createState() => _SuSurahiState();
}

class _SuSurahiState extends State<SuSurahi>
    with SingleTickerProviderStateMixin {
  late final _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1150),
  );
  double _bas = 0;

  double get _simdi =>
      _bas + (widget.litre - _bas) * Hareket.agir.transform(_c.value);

  @override
  void initState() {
    super.initState();
    _c.forward();
  }

  @override
  void didUpdateWidget(SuSurahi e) {
    super.didUpdateWidget(e);
    if (e.litre != widget.litre) {
      _bas = _bas + (e.litre - _bas) * Hareket.agir.transform(_c.value);
      _c.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => RepaintBoundary(
    child: CustomPaint(
      painter: _SurahiBoya(
        c: _c,
        deger: () => _simdi,
        artiyor: widget.litre > _bas + .001,
        hedef: widget.hedef,
        enCok: math.max(widget.hedef, widget.litre),
        oz: widget.oz,
        hedefYazi: context.m('hedef', 'goal'),
      ),
    ),
  );
}

class _SurahiBoya extends CustomPainter {
  final AnimationController c;
  final double Function() deger;
  final bool artiyor;
  final double hedef, enCok;
  final bool oz;
  final String hedefYazi;
  _SurahiBoya({
    required this.c,
    required this.deger,
    required this.artiyor,
    required this.hedef,
    required this.enCok,
    required this.oz,
    required this.hedefYazi,
  }) : super(repaint: c);

  @override
  void paint(Canvas k, Size s) {
    k.scale(s.width / 158);
    const ustY = 30.0, altY = 250.0, dipY = 240.0;
    const tavan = 52.0; // en üst çentiğin yeri
    double sol(double y) => 12 + 9 * (y - ustY) / (altY - ustY);
    double sag(double y) => 118 - 9 * (y - ustY) / (altY - ustY);

    // Ölçek: ml'de her 100, oz'da her 4; sayılar 500 ml ve 16 oz'da bir.
    final birim = oz ? 4 * 29.5735 / 1000 : .1;
    final buyuk = oz ? 4 : 5;
    final adet = (enCok / birim - .01).ceil();
    final kap = adet * birim;
    double y(double l) => dipY - (dipY - tavan) * (l / kap).clamp(0.0, 1.06);

    final govde = Path()
      ..moveTo(sol(ustY) - 9, ustY - 9)
      ..quadraticBezierTo(sol(ustY) - 1, ustY - 2, sol(ustY + 14), ustY + 14)
      ..lineTo(sol(altY - 14), altY - 14)
      ..quadraticBezierTo(sol(altY), altY, sol(altY) + 14, altY)
      ..lineTo(sag(altY) - 14, altY)
      ..quadraticBezierTo(sag(altY), altY, sag(altY - 14), altY - 14)
      ..lineTo(sag(ustY), ustY - 6);

    // Tezgâhtaki gölge.
    k.drawOval(
      const Rect.fromLTWH(2, 242, 118, 15),
      Paint()
        ..color = const Color(0x80000000)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 7),
    );

    // Kulp.
    final kulp = Path()
      ..moveTo(sag(58), 58)
      ..cubicTo(152, 50, 156, 78, 152, 118)
      ..cubicTo(149, 152, 134, 172, sag(182), 180);
    k.drawPath(
      kulp,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 11
        ..color = const Color(0x33DCE8F5),
    );
    k.drawPath(
      kulp.shift(const Offset(3.4, -1)),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.6
        ..color = const Color(0x99FFF3E0),
    );

    // Camın içi.
    k.drawPath(
      Path.from(govde)..close(),
      Paint()
        ..shader = const LinearGradient(
          colors: [Color(0x26DCE8F5), Color(0x0ADCE8F5), Color(0x33FFF0DC)],
          stops: [0, .5, 1],
        ).createShader(const Rect.fromLTRB(12, 0, 118, 250)),
    );

    // Su.
    final v = deger();
    final t = c.value;
    final yuzey = y(v);
    if (v > .002) {
      final dalga = c.isAnimating
          ? (1 - t) * (1 - t) * 5.5 * (artiyor ? 1 : .6)
          : 0.0;
      final l = sol(yuzey) + 4, r = sag(yuzey) - 4;
      double yy(double u) =>
          yuzey +
          dalga * math.sin(u * math.pi * 2.2 + t * 15) +
          dalga * .4 * math.sin(u * math.pi * 5 - t * 21);
      final su = Path()..moveTo(l, yy(0));
      for (var i = 1; i <= 16; i++) {
        su.lineTo(l + (r - l) * i / 16, yy(i / 16));
      }
      final b = math.max(yuzey, dipY - 12);
      su
        ..lineTo(sag(b) - 4, b)
        ..quadraticBezierTo(sag(dipY) - 4, dipY, sag(dipY) - 17, dipY)
        ..lineTo(sol(dipY) + 17, dipY)
        ..quadraticBezierTo(sol(dipY) + 4, dipY, sol(b) + 4, b)
        ..close();
      // Dökülen su.
      if (artiyor && c.isAnimating && t < .52) {
        final g = yumusak(t, 0, .06) * (1 - yumusak(t, .38, .52));
        final bas = -20 + (yuzey + 14) * yumusak(t, .3, .52);
        k.drawRRect(
          RRect.fromLTRBR(
            61 - 3.5 * g,
            bas,
            61 + 3.5 * g,
            yuzey + 6,
            const Radius.circular(3),
          ),
          Paint()..color = const Color(0xFF8FC6F5).withValues(alpha: .8 * g),
        );
      }
      k.drawPath(
        su,
        Paint()
          ..shader = LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: const [
              Color(0xE673B5EE),
              Color(0xF23B7FC4),
              Color(0xFF24599A),
            ],
            stops: const [0, .45, 1],
          ).createShader(Rect.fromLTRB(l, yuzey, r, dipY)),
      );
      // Sağdan gelen ışık suyun içinde.
      k.drawRect(
        Rect.fromLTRB(r - 13, yuzey + 6, r - 8, dipY - 14),
        Paint()..color = const Color(0x2EFFF3E0),
      );
      k.drawOval(
        Rect.fromLTRB(l, yuzey - 4 + dalga * .3, r, yuzey + 4 + dalga * .3),
        Paint()..color = const Color(0xFFA8D5FA),
      );
    }

    // Camın üstüne basılı ölçek.
    for (var i = 1; i <= adet; i++) {
      final yy = y(i * birim);
      final b = i % buyuk == 0;
      final x = sol(yy) + 8;
      k.drawRect(
        Rect.fromLTWH(x, yy - .75, b ? 20 : 11, 1.5),
        Paint()..color = Renk.kemik.withValues(alpha: b ? .95 : .6),
      );
      if (b && (yy - y(hedef)).abs() > 13) {
        final n = i * birim;
        tuvalYaz(
          k,
          oz ? '${(n * 1000 / 29.5735).round()}' : n.fixedL(1),
          x + 25,
          yy + 5.5,
          dar(16, k: 750),
        );
      }
    }
    // Hedef çizgisi.
    final hy = y(hedef);
    k.drawRect(
      Rect.fromLTRB(sol(hy) + 8, hy - 1.2, sag(hy) - 7, hy + 1.2),
      Paint()..color = Renk.kemik,
    );
    // Su çizgiyi geçince yazı yüzeye değmesin diye çizginin altına iner.
    final hyy = deger() > hedef - .02 ? hy + 15 : hy - 5;
    tuvalYaz(k, hedefYazi, sag(hy) - 9, hyy, yazi(12.5, k: 650), hiza: 2);

    // Camın kenarı ve parlaması.
    k.drawPath(
      govde,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.4
        ..strokeJoin = StrokeJoin.round
        ..strokeCap = StrokeCap.round
        ..shader = const LinearGradient(
          colors: [Color(0x80DCE8F5), Color(0x59DCE8F5), Color(0xE6FFF3E0)],
        ).createShader(const Rect.fromLTRB(4, 0, 120, 250)),
    );
    k.drawOval(
      Rect.fromLTRB(sol(ustY) - 4, ustY - 12, sag(ustY), ustY),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.8
        ..color = const Color(0x8CE8EEF6),
    );
    k.drawLine(
      const Offset(107, 62),
      const Offset(101.5, 196),
      Paint()
        ..strokeWidth = 3
        ..strokeCap = StrokeCap.round
        ..color = const Color(0x40FFF6E8),
    );
  }

  @override
  bool shouldRepaint(_SurahiBoya e) =>
      e.enCok != enCok ||
      e.hedef != hedef ||
      e.oz != oz ||
      e.artiyor != artiyor;
}
