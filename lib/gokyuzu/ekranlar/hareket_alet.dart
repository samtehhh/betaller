import 'package:flutter/material.dart';

import '../../models/routine.dart';
import '../../utils/daily_targets.dart';
import '../../utils/haptics.dart';
import '../parcalar.dart';
import '../tema.dart';

/// Set aletinin ölçüsü: kaç set, sette kaç saniye ya da tekrar.
class SetOlcusu {
  final int set;
  final int? sn;
  final int? tekrar;
  final bool ikiTaraf;
  final int dinlen;
  const SetOlcusu({
    required this.set,
    this.sn,
    this.tekrar,
    this.ikiTaraf = false,
    this.dinlen = 60,
  });

  /// Plandaki dozdan; dozu olmayanda hareketin kendi metninden. Sayılacak
  /// bir şey yoksa (su içmek gibi) null.
  static SetOlcusu? icin(Routine r, MoveDose? d) {
    if (d != null) {
      return SetOlcusu(
        set: d.sets,
        sn: switch (d.kind) {
          DoseKind.reps => null,
          DoseKind.session => d.amount * 60,
          _ => d.amount,
        },
        tekrar: d.kind == DoseKind.reps ? d.amount : null,
        ikiTaraf: d.perSide,
        dinlen: d.restSeconds,
      );
    }
    final s = r.setsReps.toLowerCase();
    final m = RegExp(
      r'(\d+)\s*[x×]\s*(\d+)\s*(sn|saniye|seconds?|sec|s|dk|dakika|minutes?|min)?(?![a-zçğıöşü])',
    ).firstMatch(s);
    if (m != null) {
      final set = int.parse(m[1]!).clamp(1, 20);
      final n = int.parse(m[2]!);
      final b = m[3];
      if (n > 0) {
        if (b == null) return SetOlcusu(set: set, tekrar: n);
        return SetOlcusu(
          set: set,
          sn: b.startsWith(RegExp('d|m')) ? n * 60 : n,
        );
      }
    }
    final t = r.timerSeconds ?? 0;
    if (t > 0) return SetOlcusu(set: 1, sn: t);
    if (r.id.startsWith('custom_') && r.category != 'nutrition') {
      final dk = RegExp(r'(\d+)\s*dk').firstMatch(r.duration);
      if (dk != null) return SetOlcusu(set: 1, sn: int.parse(dk[1]!) * 60);
    }
    return null;
  }
}

enum Evre { calis, gecis, dinlen, bitti }

/// Set sayar, süreyi geri sayar. Kare kare değişen kalan süre [kal]'da,
/// evre ve saniye değişince [notifyListeners].
class SetSayaci extends ChangeNotifier {
  final SetOlcusu o;
  SetSayaci(this.o) : setler = o.set {
    sifirla(sessiz: true);
  }

  int setler;
  int set = 0;
  int taraf = 0;
  Evre evre = Evre.calis;
  bool calisiyor = false;
  bool basladi = false;
  double toplam = 0;
  final kal = ValueNotifier<double>(0);
  int _sonSn = 0;

  /// Şu an süreye bakılıyor mu (tekrarlı sette süre yok).
  bool get sureli => evre == Evre.calis ? o.sn != null : evre != Evre.bitti;

  void _evre(Evre e) {
    evre = e;
    toplam = switch (e) {
      Evre.calis => (o.sn ?? o.tekrar!).toDouble(),
      Evre.gecis => 5,
      Evre.dinlen => o.dinlen.toDouble(),
      Evre.bitti => 0,
    };
    kal.value = toplam;
    _sonSn = toplam.ceil();
  }

  void sifirla({bool sessiz = false}) {
    set = 0;
    taraf = 0;
    setler = o.set;
    calisiyor = false;
    basladi = false;
    _evre(Evre.calis);
    if (!sessiz) notifyListeners();
  }

  void setEkle() {
    setler++;
    if (evre == Evre.bitti) {
      set = setler - 1;
      taraf = 0;
      _evre(Evre.calis);
    }
    notifyListeners();
  }

  void baslatDurdur() {
    if (evre == Evre.bitti) return sifirla();
    if (!sureli) return ileri();
    calisiyor = !calisiyor;
    basladi = true;
    notifyListeners();
  }

  void durdur() {
    if (!calisiyor) return;
    calisiyor = false;
    notifyListeners();
  }

  /// Bu adım bitti: sıradaki taraf, dinlenme ya da sonraki set.
  void ileri() {
    basladi = true;
    switch (evre) {
      case Evre.calis:
        if (o.ikiTaraf && taraf == 0) {
          _evre(Evre.gecis);
          calisiyor = true;
        } else if (set + 1 >= setler) {
          set = setler;
          calisiyor = false;
          _evre(Evre.bitti);
          Haptics.celebrate();
        } else {
          set++;
          taraf = 0;
          _evre(Evre.dinlen);
          calisiyor = true;
        }
      case Evre.gecis:
        taraf = 1;
        _evre(Evre.calis);
        calisiyor = o.sn != null;
      case Evre.dinlen:
        _evre(Evre.calis);
        calisiyor = o.sn != null;
      case Evre.bitti:
        return;
    }
    if (evre != Evre.bitti) Haptics.impact();
    notifyListeners();
  }

  /// Kare: [sn] geçen süre.
  void akit(double sn) {
    if (!calisiyor || !sureli) return;
    kal.value = (kal.value - sn).clamp(0.0, toplam);
    final s = kal.value.ceil();
    if (s != _sonSn) {
      _sonSn = s;
      if (s <= 3 && s > 0) Haptics.tap();
      notifyListeners();
    }
    if (kal.value <= 0) ileri();
  }

  @override
  void dispose() {
    kal.dispose();
    super.dispose();
  }
}

String sayacYaz(double sn, double toplam) {
  final s = sn.ceil();
  if (toplam < 60) return '$s';
  return '${s ~/ 60}:${(s % 60).toString().padLeft(2, '0')}';
}

/// Sayacın dikey cetveli: tepesi setin tamamı, dibi sıfır. Kalan kadarı
/// parlak, ucunda mor işaret. Her çentik gerçek saniye ya da tekrardır.
class DikCetvel extends StatelessWidget {
  final SetSayaci s;
  const DikCetvel(this.s, {super.key});

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: RepaintBoundary(
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: 1),
        duration: const Duration(milliseconds: 900),
        curve: Hareket.agir,
        builder: (_, g, _) => ListenableBuilder(
          listenable: s,
          builder: (context, _) => Ayna(
            child: CustomPaint(
              size: Size.infinite,
              painter: _DikBoya(
                s.kal,
                s.toplam,
                s.sureli,
                s.evre,
                g,
                Ayna.ters(context),
              ),
            ),
          ),
        ),
      ),
    ),
  );
}

class _DikBoya extends CustomPainter {
  final ValueNotifier<double> kal;
  final double toplam;
  final bool sureli;
  final Evre evre;
  final double gir;
  final bool ters;
  _DikBoya(this.kal, this.toplam, this.sureli, this.evre, this.gir, this.ters)
    : super(repaint: kal);

  static final _tp = <String, TextPainter>{};
  static TextPainter _yaz(String t, double a) => _tp.putIfAbsent(
    '$t|$a',
    () => TextPainter(
      text: TextSpan(
        text: t,
        style: yazi(14, k: 650, renk: Renk.kemik.withValues(alpha: a), sat: 1),
      ),
      textDirection: yaziYonu(t),
    )..layout(),
  );

  /// (en küçük, orta, etiketli) çentik aralıkları.
  static (double, double, double) _bolme(double t, bool sure) {
    if (!sure) return t <= 12 ? (1, 1, 2) : (1, 5, 5);
    if (t <= 8) return (.2, 1, 1);
    if (t <= 30) return (.2, 1, 5);
    if (t <= 60) return (1, 5, 10);
    if (t <= 180) return (5, 10, 30);
    if (t <= 720) return (10, 60, 120);
    if (t <= 1800) return (30, 60, 300);
    return (60, 300, 900);
  }

  @override
  void paint(Canvas canvas, Size z) {
    if (toplam <= 0) return;
    final (kucuk, orta, buyuk) = _bolme(toplam, sureli);
    final h = z.height - 16;
    double y(double v) => 8 + h * (1 - v / toplam);
    final p = Paint();
    final n = (toplam / kucuk).round();
    bool kat(double v, double m) => ((v / m) - (v / m).round()).abs() < .001;
    for (var i = 0; i <= n; i++) {
      if (i / n > gir) break;
      final v = i * kucuk;
      final b = kat(v, buyuk) || i == n && kat(v, orta);
      final dolu = v <= kal.value + 1e-6;
      final en = b
          ? 34.0
          : kat(v, orta)
          ? 20.0
          : 10.0;
      p.color = Renk.kemik.withValues(alpha: dolu ? 1 : .32);
      canvas.drawRect(Rect.fromLTWH(z.width - en, y(v) - .8, en, 1.6), p);
      if (kat(v, buyuk)) {
        final m = toplam >= 120 && sureli ? v / 60 : v;
        final t = _yaz(
          m == m.roundToDouble() ? '${m.round()}' : m.toStringAsFixed(1),
          dolu ? 1 : .55,
        );
        aynadaYaz(
          canvas,
          t,
          Offset(z.width - 42 - t.width, y(v) - t.height / 2),
          ters,
        );
      }
    }
    if (gir >= 1) {
      p.color = Renk.mor2;
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(z.width - 38, y(kal.value) - 2, 38, 4),
          const Radius.circular(2),
        ),
        p,
      );
    }
  }

  @override
  bool shouldRepaint(_DikBoya e) =>
      e.toplam != toplam ||
      e.gir != gir ||
      e.ters != ters ||
      e.sureli != sureli ||
      e.evre != evre;
}

/// Videonun altındaki alet: dev sayı, setler, düğmeler.
class SetAleti extends StatelessWidget {
  final SetSayaci s;
  const SetAleti(this.s, {super.key});

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: s,
    builder: (context, _) {
      final o = s.o;
      final bitti = s.evre == Evre.bitti;
      final sn = context.m('sn', 's');
      final birim = bitti
          ? context.m('set bitti', s.setler == 1 ? 'set done' : 'sets done')
          : !s.sureli
          ? context.m('tekrar', 'reps')
          : s.toplam < 60
          ? sn
          : context.m('dk', 'min');
      final evre = switch (s.evre) {
        Evre.bitti => context.m('Setlerin hepsi bitti', 'Every set is done'),
        Evre.dinlen => context.m(
          'Dinlen, sonra ${s.set + 1}. set',
          'Rest, then set {0}',
          [s.set + 1],
        ),
        Evre.gecis => context.m('Taraf değiştir', 'Switch sides'),
        Evre.calis =>
          o.ikiTaraf
              ? s.taraf == 0
                    ? context.m('Önce bir taraf', 'One side first')
                    : context.m('Şimdi öteki taraf', 'Now the other side')
              : s.setler == 1
              ? context.m('Tek set', 'One set')
              : context.m('${s.set + 1}. set', 'Set {0}', [s.set + 1]),
      };
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: 100,
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: AlignmentDirectional.bottomStart,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.baseline,
                          textBaseline: TextBaseline.alphabetic,
                          children: [
                            Text(
                              context.sayi(
                                bitti
                                    ? '${s.setler}'
                                    : s.sureli
                                    ? sayacYaz(s.kal.value, s.toplam)
                                    : '${o.tekrar}',
                              ),
                              style: dar(118, k: 850, g: 64, sat: .86),
                            ),
                            const SizedBox(width: 8),
                            Text(context.sayi(birim), style: yazi(19, k: 650)),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      context.sayi(evre),
                      style: ince(16, const Color(0xFFDDD8CE)),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 14),
              _Setler(s),
            ],
          ),
          const SizedBox(height: 16),
          _dugmeler(context),
        ],
      );
    },
  );

  Widget _dugmeler(BuildContext context) {
    final bitti = s.evre == Evre.bitti;
    final dinlen = s.evre == Evre.dinlen || s.evre == Evre.gecis;
    final ana = bitti
        ? context.m('Baştan', 'Start over')
        : dinlen
        ? context.m('Geç', 'Skip')
        : !s.sureli
        ? s.o.ikiTaraf && s.taraf == 0
              ? context.m('Tarafı bitirdim', 'Side done')
              : context.m('Seti bitirdim', 'Set done')
        : s.calisiyor
        ? context.m('Duraklat', 'Pause')
        : s.basladi
        ? context.m('Devam et', 'Resume')
        : context.m('Başlat', 'Start');
    Widget kare(Cizim c, String e, VoidCallback f) => Padding(
      padding: const EdgeInsetsDirectional.only(start: 8),
      child: IkinciDugme(
        null,
        simge: Simge(c, boy: 21, kalin: 2.2),
        en: 52,
        yuk: 52,
        kose: Olcu.dugmeKose,
        etiket: e,
        dokun: f,
      ),
    );
    return Row(
      children: [
        Expanded(
          child: IkinciDugme(
            ana,
            simge: bitti || dinlen
                ? null
                : Simge(
                    !s.sureli
                        ? Cizim.tik
                        : s.calisiyor
                        ? Cizim.durdur
                        : Cizim.oynat,
                    boy: 19,
                    kalin: 2.4,
                  ),
            genis: true,
            yuk: 52,
            punto: 16.5,
            kose: Olcu.dugmeKose,
            yuz: const Color(0xFF364050),
            dokun: dinlen ? s.ileri : s.baslatDurdur,
          ),
        ),
        if (dinlen)
          kare(
            s.calisiyor ? Cizim.durdur : Cizim.oynat,
            s.calisiyor
                ? context.m('Duraklat', 'Pause')
                : context.m('Devam et', 'Resume'),
            s.baslatDurdur,
          )
        else if (s.sureli && !bitti && s.basladi)
          kare(Cizim.ileri, context.m('Sıradaki', 'Next§coming up'), s.ileri),
        Padding(
          padding: const EdgeInsetsDirectional.only(start: 8),
          child: IkinciDugme(
            context.m('+1 set', '+1 set'),
            en: 76,
            yuk: 52,
            punto: 15,
            kose: Olcu.dugmeKose,
            etiket: context.m('Set ekle', 'Add a set'),
            dokun: s.setEkle,
          ),
        ),
        if (s.basladi && !bitti)
          kare(Cizim.yenile, context.m('Sıfırla', 'Reset'), s.sifirla),
      ],
    );
  }
}

/// Sağdaki set listesi; çok set varsa şimdikinin çevresindeki dördü.
class _Setler extends StatelessWidget {
  final SetSayaci s;
  const _Setler(this.s);

  @override
  Widget build(BuildContext context) {
    if (s.setler < 2) return const SizedBox();
    const enCok = 4;
    var bas = 0;
    if (s.setler > enCok) {
      bas = (s.set - 1).clamp(0, s.setler - enCok);
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        for (var i = bas; i < s.setler && i < bas + enCok; i++)
          Padding(
            padding: EdgeInsets.only(top: i == bas ? 0 : 9),
            child: AnimatedDefaultTextStyle(
              duration: Hareket.kisa,
              style: yazi(
                15.5,
                k: 620,
                sat: 1.1,
                renk: i < s.set
                    ? Renk.ikinci
                    : i == s.set
                    ? Renk.kemik
                    : Renk.sonuk,
              ),
              child: Text(
                i < s.set
                    ? context.m('Set ${i + 1}, bitti', 'Set {0}, done', [i + 1])
                    : context.m('Set ${i + 1}', 'Set {0}', [i + 1]),
              ),
            ),
          ),
      ],
    );
  }
}
