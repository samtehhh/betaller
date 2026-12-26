import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/height_record.dart';
import '../../providers/app_provider.dart';
import '../../services/analytics.dart';
import '../../utils/haptics.dart';
import '../depo.dart';
import '../eylem.dart';
import '../gun.dart';
import '../ilk_gun_veri.dart';
import '../kabuk.dart';
import '../parcalar.dart';
import '../tema.dart';
import 'ilk_gun.dart';
import 'olc_sahne.dart';
import 'olc_sonuc.dart';
import 'olc_yaz.dart';

/// Ölç: direk parmakla kayar, kol başa iner, kaydedince boyun direğe
/// boyanır. [zorunlu] kipte (haftalık ölçüm günü) kapatma yoktur. [deney]
/// verilirse ölçüm ilk günün deneyine aittir: akşamki yalnız deneyde durur,
/// büyüme çizgisine girmez; sabahki ikisine de yazılır.
class OlcEkrani extends StatefulWidget {
  final bool zorunlu;
  final DeneyAdimi? deney;
  const OlcEkrani({super.key, this.zorunlu = false, this.deney});
  @override
  State<OlcEkrani> createState() => _OlcEkraniState();
}

class _OlcEkraniState extends State<OlcEkrani> with TickerProviderStateMixin {
  late final OlcDenetci _d;
  late final AnimationController _kayit;
  late final AnimationController _acilis;
  late double _ham; // ellenmemiş değer, cm
  var _an = Kabuk.saat();
  late var _adim = widget.deney;
  late final AppLifecycleListener _donus;
  late DateTime _gun = DateTime(_an.year, _an.month, _an.day);
  final _tikli = <int>{};
  bool _mesgul = false;
  bool _yazildi = false;
  OlcSonucu? _sonuc;
  DeneySonucu? _deneySonuc;

  bool get _bitti => _sonuc != null || _deneySonuc != null;

  /// Takvimden eski bir gün seçilirse ölçüm deneyin değildir.
  DeneyAdimi? get _deney => _bugun ? _adim : null;

  /// Deneyin akşam ölçümü: sabahın karşılaştırılacağı sayı.
  double? get _aksam => (Depo.i.ilkGun['aksam'] as num?)?.toDouble();

  @override
  void initState() {
    super.initState();
    final p = context.read<AppProvider>();
    _donus = AppLifecycleListener(onResume: _tazele);
    _ham = _baslangic(p);
    final b = OlcBirim(p.units.imperialHeight);
    _d = OlcDenetci(this, b, b.birime(_ham));
    _acilis =
        AnimationController(
          vsync: this,
          duration: const Duration(milliseconds: 1050),
        )..addListener(() {
          _d.acilis = Hareket.agir.transform(
            const Interval(.18, 1).transform(_acilis.value),
          );
          _d.haber();
        });
    _d.acilis = 0;
    _acilis.forward();
    _kayit = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1700),
    )..addListener(_kayitKare);
  }

  /// Sabah direk dün geceki çizgiden başlar; akşam düzeltilirken yazılandan.
  double _baslangic(AppProvider p) {
    final d = _adim == null ? null : ilkGunOku(p);
    if (d?.adim == DeneyAdimi.sabah && d?.aksam != null) return d!.aksam!;
    return p.latestHeight > 0 ? p.latestHeight : 165;
  }

  /// Saatlerce açık kalan ekran günü ve deneyin adımını yeniden okur: akşam
  /// açılıp sabah kaydedilen ölçüm akşama yazılmaz.
  void _tazele() {
    final n = Kabuk.saat();
    if (!mounted || _mesgul || _bitti) return;
    if (n.difference(_an) < const Duration(hours: 1)) return;
    final p = context.read<AppProvider>();
    final bugundu = _bugun;
    setState(() {
      _an = n;
      if (bugundu) _gun = DateTime(n.year, n.month, n.day);
      _adim = widget.zorunlu ? null : ilkGunOlcumu(p);
      _izBellek = null;
      if (bugundu && !_d.oynadi) {
        _ham = _baslangic(p);
        _d.yerlestir(_d.birim.birime(_ham));
      }
    });
  }

  @override
  void dispose() {
    _donus.dispose();
    _kayit.dispose();
    _acilis.dispose();
    _d.dispose();
    super.dispose();
  }

  bool get _bugun => gunAnahtari(_gun) == gunAnahtari(_an);

  double get _cm => _d.oynadi ? _d.birim.cmye(_d.adim / 10) : _ham;

  /// Kol kalkar, ağırca başa oturur, çizgi boyanır, kol yukarı çekilir.
  void _kayitKare() {
    final t = _kayit.value;
    double a(double x, double y) => ((t - x) / (y - x)).clamp(0.0, 1.0);
    final kalk = Curves.easeOut.transform(a(0, .13));
    final in_ = Curves.easeInCubic.transform(a(.13, .27));
    final don = Hareket.agir.transform(a(.27, .46));
    final cek = Hareket.agir.transform(a(.5, 1));
    _d
      ..kal = 13 * kalk * (1 - in_) + 70 * cek
      ..basis = in_ * (1 - .55 * don) * (1 - cek)
      ..cizgi = Curves.easeInOut.transform(a(.44, .74))
      ..haber();
    if (!_yazildi && t >= .27) {
      _yazildi = true;
      _yaz();
    }
  }

  void _yaz() {
    final p = context.read<AppProvider>();
    if (_deney == DeneyAdimi.aksam) return _aksamYaz();
    final once = [
      for (final r in p.heightRecords)
        HeightRecord(date: r.date, height: r.height),
    ];
    final eski = p.potentialHeight;
    final cm = _cm;
    final n = Kabuk.saat();
    final aksam = _deney == DeneyAdimi.sabah ? _aksam : null;
    if (aksam != null) {
      Depo.i.ilkGunYaz(IlkGun.sabahYaz(Depo.i.ilkGun, cm, n));
      Analytics.track('first_day', {'step': 'morning'});
    }
    olcumKaydet(
      context,
      cm,
      gun: _bugun ? n : _gun,
      dakika: _bugun
          ? n.hour * 60 + n.minute
          : Depo.i.olcumSaati(gunAnahtari(_gun)),
    );
    setState(() {
      _mesgul = false;
      if (aksam != null) {
        _deneySonuc = DeneySonucu.sabah(
          aksam: aksam,
          sabah: double.parse(cm.toStringAsFixed(1)),
          sonraki: DateTime(n.year, n.month, n.day + 7),
        );
        return;
      }
      _sonuc = OlcSonucu.hesapla(
        cm: double.parse(cm.toStringAsFixed(1)),
        gun: _gun,
        bugun: _bugun,
        once: once,
        eskiTahmin: eski,
        yeniTahmin: p.potentialHeight,
      );
    });
  }

  void _aksamYaz() {
    final p = context.read<AppProvider>();
    // Düzeltme aynı gecenin ölçümüdür: saati değişmez, ikinci kez sayılmaz.
    final duzeltme = ilkGunOku(p)?.adim == DeneyAdimi.sabah;
    final eski = DateTime.tryParse('${Depo.i.ilkGun['aksamAn']}');
    final k = IlkGun.aksamYaz(
      Depo.i.ilkGun,
      _cm,
      duzeltme && eski != null ? eski : _an,
    );
    Depo.i.ilkGunYaz(k);
    if (!duzeltme) Analytics.track('first_day', {'step': 'evening'});
    final d = ilkGunOku(p);
    setState(() {
      _mesgul = false;
      _deneySonuc = DeneySonucu.aksam(
        aksam: k['aksam'] as double,
        kalkis: d?.sabahAn,
      );
    });
  }

  /// Seçili güne en yakın öteki ölçüm.
  HeightRecord? _yakin(AppProvider p) {
    HeightRecord? e;
    var az = 1 << 30;
    for (final r in p.heightRecords) {
      final t = DateTime.tryParse(r.date);
      if (t == null) continue;
      final f = t.difference(_gun).inDays.abs();
      if (f <= az) {
        az = f;
        e = r;
      }
    }
    return e;
  }

  Future<void> _kaydet() async {
    if (_mesgul || _bitti) return;
    _tazele();
    final p = context.read<AppProvider>();
    final cm = _cm;
    // Sabah ölçümü dün geceki sayıya, ötekiler en yakın kayda bakar.
    final dun = _deney == DeneyAdimi.sabah ? _aksam : null;
    final y = dun == null ? _yakin(p) : null;
    final once = dun ?? y?.height;
    if (once != null && (cm - once).abs() > 3) {
      final u = p.units;
      final fark = u.formatHeightAmount((cm - once).abs());
      final eski = u.formatHeight(once);
      final gun = y == null ? '' : gunAy(context, DateTime.parse(y.date));
      Haptics.warning();
      final evet = await onayAl(
        context,
        soru: context.m('${u.formatHeight(cm)} doğru mu?', 'Is {0} right?', [
          u.formatHeight(cm),
        ]),
        aciklama: y == null
            ? context.m(
                'Dün gece $eski ölçmüştün. Arada $fark var.',
                'You measured {0} last night. That is {1} apart.',
                [eski, fark],
              )
            : context.m(
                '$gun günü $eski ölçmüştün. Arada $fark var.',
                'You measured {0} on {1}. That is {2} apart.',
                [eski, gun, fark],
              ),
        evet: context.m('Evet, kaydet', 'Yes, save it'),
        hayir: context.m('Tekrar bakayım', 'Let me check'),
      );
      if (!evet || !mounted) return;
    }
    _d
      ..durdur()
      ..kilitli = true;
    if (_d.oynadi) _d.oturt();
    setState(() => _mesgul = true);
    unawaited(_kayit.forward());
  }

  Future<void> _elleYaz() async {
    final v = await boyYaz(
      context,
      cm: _cm,
      ad: context.m('Boyunu yaz', 'Type your height'),
    );
    if (v == null || !mounted) return;
    if ((v - _cm).abs() < .001) return;
    _d.git(_d.birim.birime(v));
  }

  Future<void> _gunSec() async {
    final t = await gunSec(context, _gun);
    if (t == null || !mounted) return;
    final p = context.read<AppProvider>();
    final var_ = _kayitli(p, t);
    setState(() => _gun = t);
    // O günün kaydı varsa direk ona döner.
    if (var_ != null && !_d.oynadi) {
      _ham = var_;
      _d.yerlestir(_d.birim.birime(var_));
    } else if (_bugun && !_d.oynadi) {
      _ham = p.latestHeight;
      _d.yerlestir(_d.birim.birime(_ham));
    }
  }

  double? _kayitli(AppProvider p, DateTime t) {
    final k = gunAnahtari(t);
    for (final r in p.heightRecords) {
      if (r.date == k) return r.height;
    }
    return null;
  }

  void _ertele() {
    context.read<AppProvider>().postponeMeasure();
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final p = context.watch<AppProvider>();
    final bitti = _bitti;
    final sa = _an.hour;
    return PopScope(
      canPop: bitti || (!widget.zorunlu && !_mesgul),
      child: Scaffold(
        backgroundColor: Renk.zemin,
        resizeToAvoidBottomInset: false,
        body: Column(
          children: [
            Expanded(
              child: OlcSahne(
                d: _d,
                vakit: sa < 12 && sa >= 4
                    ? 0
                    : sa < 20 && sa >= 12
                    ? 1
                    : 2,
                izler: _izler(context, p),
                ustu: (y) => _ustu(context, p, y),
              ),
            ),
            AnimatedSize(
              duration: Hareket.uzun,
              curve: Hareket.agir,
              alignment: Alignment.topCenter,
              child: AnimatedSwitcher(
                duration: Hareket.orta,
                // Önce eskisi çekilir, sonra yenisi gelir; yazılar binmez.
                switchInCurve: const Interval(.4, 1, curve: Hareket.agir),
                switchOutCurve: const Interval(.6, 1, curve: Curves.easeIn),
                transitionBuilder: (c, a) => FadeTransition(
                  opacity: a,
                  child: SlideTransition(
                    position: Tween(
                      begin: const Offset(0, .12),
                      end: Offset.zero,
                    ).animate(a),
                    child: c,
                  ),
                ),
                layoutBuilder: (c, eski) => Stack(
                  alignment: Alignment.bottomCenter,
                  children: [
                    for (final e in eski)
                      Positioned(left: 0, right: 0, bottom: 0, child: e),
                    ?c,
                  ],
                ),
                child: bitti
                    ? _dip(
                        const ValueKey(1),
                        _deneySonuc != null
                            ? DeneySonucPaneli(_deneySonuc!)
                            : OlcSonucPaneli(_sonuc!),
                      )
                    : _dip(const ValueKey(0), _panel(context, p)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _dip(Key k, Widget c) => Center(
    key: k,
    heightFactor: 1,
    child: ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: Olcu.enGenis),
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          Olcu.kenar,
          4,
          Olcu.kenar,
          math.max(16, MediaQuery.viewPaddingOf(context).bottom + 10),
        ),
        child: c,
      ),
    ),
  );

  List<OlcIzi>? _izBellek;
  int _izSayi = -1;
  String _izGun = '';

  /// Eski ölçümler direkte çizgi olarak durur; sık olanların tarihi yazılmaz.
  List<OlcIzi> _izler(BuildContext context, AppProvider p) {
    if (_bitti || _mesgul) {
      final l = _izBellek ?? const <OlcIzi>[];
      // Yeni çizgi dün gecekinin dibindeyse yazısının üstünden geçer.
      return _deney == DeneyAdimi.sabah &&
              l.isNotEmpty &&
              (l.first.deger - _d.birim.birime(_cm)).abs() < .35
          ? [OlcIzi(l.first.deger, '', one: true), ...l.skip(1)]
          : l;
    }
    final g = gunAnahtari(_gun);
    if (_izBellek != null && _izSayi == p.heightRecords.length && _izGun == g) {
      return _izBellek!;
    }
    _izSayi = p.heightRecords.length;
    _izGun = g;
    final l = <OlcIzi>[];
    double? son;
    final dun = _deney == DeneyAdimi.sabah ? _aksam : null;
    if (dun != null) {
      son = _d.birim.birime(dun);
      l.add(OlcIzi(son, context.m('dün gece', 'last night'), one: true));
    }
    for (final r in p.heightRecords.reversed) {
      if (r.date == g) continue;
      final t = DateTime.tryParse(r.date);
      final v = _d.birim.birime(r.height);
      if (t == null || (son != null && (son - v).abs() < .13)) continue;
      // Dün gecenin çizgisi yakınındakilerle karışmasın.
      if (dun != null && (v - _d.birim.birime(dun)).abs() < .5) continue;
      son = v;
      l.add(OlcIzi(v, gunAyKisa(context, t)));
    }
    return _izBellek = l;
  }

  List<Widget> _ustu(BuildContext context, AppProvider p, OlcYeri y) {
    final kapali = _mesgul || _bitti;
    final sa = _an.hour;
    final gec = p.daysSinceMeasurement;
    final String ad;
    if (_deney == DeneyAdimi.aksam) {
      ad = context.m('Akşam boyun', 'Bedtime height');
    } else if (_bitti) {
      ad = context.m('Direğe yazıldı', 'On the post');
    } else if (_deney == DeneyAdimi.sabah) {
      ad = context.m('Sabah boyun', 'Morning height');
    } else if (!_bugun) {
      ad = context.m('Eski ölçüm', 'Past reading');
    } else if (widget.zorunlu && gec > 0) {
      ad = context.m('$gec gündür ölçmedin', '{0} days since the last one', [
        gec,
      ]);
    } else {
      ad = sa >= 4 && sa < 12
          ? context.m('Sabah ölçümü', 'Morning reading')
          : sa >= 12 && sa < 18
          ? context.m('Gündüz ölçümü', 'Daytime reading')
          : context.m('Akşam ölçümü', 'Evening reading');
    }
    final gunYazi = _bugun
        ? context.m('Bugün, ${gunAy(context, _gun)}', 'Today, {0}', [
            gunAy(context, _gun),
          ])
        : gunAyYil(context, _gun);
    return [
      Positioned(
        left: y.x(148),
        right: y.sol + 20 * y.s + (widget.zorunlu ? 0 : 50),
        top: y.y(54) - 4,
        child: Basilir(
          dokun: kapali || widget.zorunlu ? null : _gunSec,
          etiket: '$ad, $gunYazi',
          child: Container(
            constraints: const BoxConstraints(minHeight: 48),
            padding: const EdgeInsetsDirectional.only(start: 4),
            alignment: AlignmentDirectional.centerStart,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TekSatir(ad, yazi(16, k: 660, sat: 1.2)),
                const SizedBox(height: 1),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Flexible(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: AlignmentDirectional.centerStart,
                        child: Text(
                          gunYazi,
                          maxLines: 1,
                          style: yazi(
                            14,
                            k: 560,
                            renk: const Color(0xFFDDE4EC),
                            sat: 1.2,
                          ),
                        ),
                      ),
                    ),
                    if (!kapali && !widget.zorunlu) ...[
                      const SizedBox(width: 3),
                      const Simge(Cizim.asagi, boy: 15, kalin: 2.6),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
      if (!widget.zorunlu || _bitti)
        Positioned(
          right: y.sol + 20 * y.s,
          top: y.y(54) - 2,
          child: YuvarlakDugme(
            Cizim.kapat,
            etiket: context.m('Kapat', 'Close'),
            dokun: _mesgul ? null : () => Navigator.maybePop(context),
          ),
        ),
      Positioned(
        left: y.x(152),
        right: y.sol + 20 * y.s,
        top: y.y(218),
        child: IgnorePointer(
          ignoring: kapali,
          child: AnimatedOpacity(
            opacity: kapali ? 0 : 1,
            duration: Hareket.kisa,
            child: Row(
              children: [
                _Adim(
                  Cizim.eksi,
                  context.m('0,1 azalt', '0.1 less'),
                  () => _d.kaydirAdim(-1),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: IkinciDugme(
                    context.m('Elle yaz', 'Type it'),
                    simge: MediaQuery.textScalerOf(context).scale(15) > 17
                        ? null
                        : const Simge(Cizim.kalem, boy: 17, kalin: 2.1),
                    genis: true,
                    punto: 15,
                    yuz: const Color(0xE61C2430),
                    dokun: _elleYaz,
                  ),
                ),
                const SizedBox(width: 8),
                _Adim(
                  Cizim.arti,
                  context.m('0,1 artır', '0.1 more'),
                  () => _d.kaydirAdim(1),
                ),
              ],
            ),
          ),
        ),
      ),
    ];
  }

  Widget _panel(BuildContext context, AppProvider p) {
    final adim = [
      context.m('Ayakların çıplak', 'Bare feet'),
      context.m('Topuk, kalça, sırt duvarda', 'Heels, hips, back on the wall'),
      context.m('Çenen yere paralel', 'Chin level'),
      context.m('Başında düz bir kitap', 'Flat book on your head'),
    ];
    final var_ = _kayitli(p, _gun);
    Widget kutu(int i) => Expanded(
      child: Basilir(
        dokun: () => setState(
          () => _tikli.contains(i) ? _tikli.remove(i) : _tikli.add(i),
        ),
        etiket: adim[i],
        secili: _tikli.contains(i),
        gomul: 1,
        child: Container(
          constraints: const BoxConstraints(minHeight: 48),
          child: Row(
            children: [
              Tik(acik: _tikli.contains(i)),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  context.sayi(adim[i]),
                  style: yazi(
                    15,
                    k: 540,
                    sat: 1.2,
                    renk: _tikli.contains(i)
                        ? Renk.kemik
                        : const Color(0xFFDAD5CB),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
    return IgnorePointer(
      ignoring: _mesgul,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(children: [kutu(0), const SizedBox(width: 12), kutu(1)]),
          const SizedBox(height: 2),
          Row(children: [kutu(2), const SizedBox(width: 12), kutu(3)]),
          const SizedBox(height: 14),
          AnaDugme(
            _deney == DeneyAdimi.aksam
                ? context.m('Akşam boyumu kaydet', 'Save my bedtime height')
                : _deney == DeneyAdimi.sabah
                ? context.m('Sabah boyumu kaydet', 'Save my morning height')
                : var_ == null
                ? context.m('Kaydet', 'Save')
                : context.m(
                    '${p.units.formatHeight(var_)} yerine kaydet',
                    'Save instead of {0}',
                    [p.units.formatHeight(var_)],
                  ),
            dokun: _kaydet,
          ),
          if (widget.zorunlu && p.canPostponeMeasure) ...[
            const SizedBox(height: 4),
            VazgecDugmesi(
              yazi_: context.m('Bugün ölçemiyorum', 'I can\'t measure today'),
              dokun: _ertele,
            ),
          ],
        ],
      ),
    );
  }
}

/// − / + : bir dokunuş onda bir, basılı tutunca hızlanır.
class _Adim extends StatefulWidget {
  final Cizim cizim;
  final String ad;
  final VoidCallback is_;
  const _Adim(this.cizim, this.ad, this.is_);
  @override
  State<_Adim> createState() => _AdimState();
}

class _AdimState extends State<_Adim> {
  Timer? _t;
  double _ara = 150;

  void _dongu() {
    widget.is_();
    _ara = math.max(34, _ara * .9);
    _t = Timer(Duration(milliseconds: _ara.round()), _dongu);
  }

  void _dur() {
    _t?.cancel();
    _t = null;
    _ara = 150;
  }

  @override
  void dispose() {
    _t?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => GestureDetector(
    onLongPressStart: (_) => _dongu(),
    onLongPressEnd: (_) => _dur(),
    onLongPressCancel: _dur,
    child: IkinciDugme(
      null,
      simge: Simge(widget.cizim, boy: 21, kalin: 2.5),
      en: 48,
      yuz: const Color(0xE61C2430),
      etiket: widget.ad,
      dokun: widget.is_,
    ),
  );
}
