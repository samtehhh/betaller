import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../l10n/app_localizations.dart';
import '../../providers/app_provider.dart';
import '../../utils/haptics.dart';
import '../../utils/localized_data.dart';
import '../kilit.dart';
import '../parcalar.dart';
import '../tema.dart';
import 'hareket_ortak.dart';
import 'rutin_kur_cetvel.dart';
import 'rutin_kur_simge.dart';
import '../gun.dart';

/// Kendi hareketini kurma. Yazdıkça tepedeki fotoğraf, ad ve altındaki
/// Plan satırı değişir.
class RutinKurEkrani extends StatefulWidget {
  const RutinKurEkrani({super.key});

  @override
  State<RutinKurEkrani> createState() => _RutinKurEkraniState();
}

enum _Sayim { yok, tekrar, sure }

class _RutinKurEkraniState extends State<RutinKurEkrani> {
  final _k = ScrollController();
  final _y = ValueNotifier<double>(0);
  final _ad = TextEditingController();
  final _not = TextEditingController();
  final _nasil = TextEditingController();
  final _adYeri = GlobalKey();
  final _turYeri = GlobalKey();

  String _tur = '';
  String _simge = '';
  int _dk = 10;
  _Sayim _sayim = _Sayim.yok;
  int _set = 3;
  int _tekrar = 10;
  int _sn = 30;
  String _zorluk = 'beginner';

  bool _denendi = false;
  bool _bitti = false;

  static const _turler = ['exercise', 'posture', 'nutrition', 'sleep'];
  static const _turSimge = {
    'exercise': '💪',
    'posture': '🧘',
    'nutrition': '🍎',
    'sleep': '🌙',
  };

  @override
  void initState() {
    super.initState();
    _k.addListener(() => _y.value = _k.offset);
  }

  @override
  void dispose() {
    _k.dispose();
    _y.dispose();
    _ad.dispose();
    _not.dispose();
    _nasil.dispose();
    super.dispose();
  }

  bool get _dolu =>
      _ad.text.trim().isNotEmpty ||
      _not.text.trim().isNotEmpty ||
      _nasil.text.trim().isNotEmpty ||
      _tur.isNotEmpty;

  String get _gorsel => switch (_tur) {
    'exercise' => 'assets/gokyuzu/ufuk-saha.webp',
    'nutrition' => 'assets/gokyuzu/ufuk-sahan.webp',
    'sleep' => 'assets/gokyuzu/gok-gece.webp',
    'posture' => 'assets/gokyuzu/levha-sabah.webp',
    _ => 'assets/gokyuzu/levha-ikindi.webp',
  };

  /// Plan'da ve set aletinde okunan biçim: "3x10 tekrar", "3x30 sn".
  String _setYazi(BuildContext c) => switch (_sayim) {
    _Sayim.yok => '',
    _Sayim.tekrar => '${_set}x$_tekrar ${c.m('tekrar', 'reps')}',
    _Sayim.sure => '${_set}x$_sn ${c.m('sn', 's')}',
  };

  Future<void> _kaydet() async {
    final adVar = _ad.text.trim().isNotEmpty;
    if (!adVar || _tur.isEmpty) {
      Haptics.warning();
      setState(() => _denendi = true);
      final yer = (adVar ? _turYeri : _adYeri).currentContext;
      if (yer != null) {
        await Scrollable.ensureVisible(
          yer,
          alignment: .3,
          duration: Hareket.uzun,
          curve: Hareket.agir,
        );
      }
      return;
    }
    if (!kapidanGec(context, Ozellik.kendiRutinin)) return;
    FocusScope.of(context).unfocus();
    await WidgetsBinding.instance.endOfFrame;
    if (!mounted) return;
    final ad = _ad.text.trim();
    context.read<AppProvider>().addCustomRoutine({
      'title': ad,
      'description': _not.text.trim(),
      'category': _tur,
      // Eski veriyle aynı biçim; ekranda dile göre yazılır.
      'duration': '$_dk dk',
      'icon': _simge,
      'difficulty': _zorluk,
      'setsReps': _setYazi(context),
      'formDescription': _nasil.text.trim(),
      'scientificBasis': '',
      'musclesTargeted': <String>[],
      'timerSeconds': _sayim == _Sayim.sure ? _set * _sn : 0,
    });
    Haptics.success();
    haberVer(
      context,
      context.m('$ad Plan\'a eklendi', '{0} is in your plan', [ad]),
    );
    setState(() => _bitti = true);
    await WidgetsBinding.instance.endOfFrame;
    if (mounted) Navigator.pop(context);
  }

  Future<void> _cik() async {
    final evet = await onayAl(
      context,
      soru: context.m('Kaydetmeden çıkılsın mı?', 'Leave without saving?'),
      aciklama: context.m(
        'Yazdıkların silinir.',
        'What you wrote will be lost.',
      ),
      evet: context.m('Çık', 'Leave'),
      hayir: context.m('Yazmaya devam et', 'Keep writing'),
      sil: true,
    );
    if (!evet || !mounted) return;
    setState(() => _bitti = true);
    await WidgetsBinding.instance.endOfFrame;
    if (mounted) Navigator.pop(context);
  }

  void _turSec(String t) => setState(() {
    // Simgeyi kullanıcı seçmediyse türünki gelir.
    if (_simge.isEmpty || _simge == _turSimge[_tur]) _simge = _turSimge[t]!;
    _tur = t;
  });

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final ust = MediaQuery.viewPaddingOf(context).top;
    final klavye = MediaQuery.viewInsetsOf(context).bottom > 0;
    final ad = _ad.text.trim();
    final baslikYazi = ad.isEmpty
        ? context.m('Kendi hareketin', 'Your own move')
        : ad;
    return PopScope(
      canPop: _bitti || !_dolu,
      onPopInvokedWithResult: (oldu, _) {
        if (!oldu) _cik();
      },
      child: Scaffold(
        backgroundColor: Renk.zemin,
        body: Stack(
          children: [
            Positioned.fill(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: Olcu.enGenis),
                  child: SingleChildScrollView(
                    controller: _k,
                    keyboardDismissBehavior:
                        ScrollViewKeyboardDismissBehavior.onDrag,
                    padding: EdgeInsets.only(
                      bottom:
                          (klavye ? 24 : 124) +
                          MediaQuery.viewPaddingOf(context).bottom,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _bas(context, baslikYazi, ust),
                        _onizleme(context, l, ad),
                        ..._form(context, l),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            UstPerde(ad: baslikYazi, y: _y, bas: 150),
            PositionedDirectional(
              start: 12,
              top: ust + 4,
              child: YuvarlakDugme(
                Cizim.geri,
                etiket: context.m('Geri', 'Back'),
                dokun: () => Navigator.maybePop(context),
              ),
            ),
            // Klavye açıkken dipteki düğme yazılan alanı örtmesin.
            if (!klavye)
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: DipAlan(
                  child: AnaDugme(
                    context.m('Plan\'a ekle', 'Add to plan'),
                    dokun: _kaydet,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _bas(BuildContext context, String ad, double ust) => SizedBox(
    height: ust + 214,
    child: Stack(
      fit: StackFit.expand,
      children: [
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 700),
          switchInCurve: Curves.easeInOut,
          switchOutCurve: Curves.easeInOut,
          layoutBuilder: (a, b) =>
              Stack(fit: StackFit.expand, children: [...b, ?a]),
          child: Image.asset(
            _gorsel,
            key: ValueKey(_gorsel),
            fit: BoxFit.cover,
            alignment: const Alignment(0, .1),
            cacheWidth: 1100,
            excludeFromSemantics: true,
          ),
        ),
        const DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color(0x590F131A),
                Color(0x1F0F131A),
                Color(0x8C0F131A),
                Renk.zemin,
              ],
              stops: [0, .3, .68, .985],
            ),
          ),
        ),
        Positioned(
          left: Olcu.kenar,
          right: Olcu.kenar,
          bottom: 26,
          child: SiganYazi(
            ad,
            dar(
              ad.length > 26
                  ? 34
                  : ad.length > 15
                  ? 42
                  : 54,
            ),
            enAz: .6,
          ),
        ),
      ],
    ),
  );

  Widget _onizleme(BuildContext context, AppLocalizations l, String ad) {
    final alt = [
      localizedDuration(l, '$_dk dk'),
      if (_sayim != _Sayim.yok) _setYazi(context),
    ].join(virgul(context));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: Olcu.kenar),
          child: Text(
            context.m('Plan\'da böyle duracak', 'This is how it looks in Plan'),
            style: ince(15),
          ),
        ),
        Kart(
          dis: const EdgeInsets.fromLTRB(Olcu.kenar, 10, Olcu.kenar, 0),
          ic: const EdgeInsetsDirectional.fromSTEB(14, 8, 16, 8),
          child: Satir(
            bas: SimgeKutusu(_simge.isEmpty ? '💪' : _simge),
            ad: ad.isEmpty ? context.m('Adı', 'Name§routine') : ad,
            adRenk: ad.isEmpty ? Renk.sonuk : Renk.kemik,
            alt: alt,
            son: const Tik(acik: false),
          ),
        ),
      ],
    );
  }

  Widget _etiket(String s, {double ust = 0}) => Padding(
    padding: EdgeInsets.only(top: ust, bottom: 9),
    child: Text(context.sayi(s), style: yazi(16, k: 640, sat: 1.2)),
  );

  Widget _kenar(Widget c) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: Olcu.kenar),
    child: c,
  );

  List<Widget> _form(BuildContext context, AppLocalizations l) {
    final simgeler = rutinSimgeleri(_tur.isEmpty ? 'exercise' : _tur);
    return [
      _kenar(
        Column(
          key: _adYeri,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _etiket(context.m('Adı ne?', 'What is it called?'), ust: 26),
            YaziAlani(
              denetci: _ad,
              ipucu: context.m('Basketbol', 'Basketball'),
              enCok: 40,
              degis: (_) => setState(() {}),
              hata: _denendi && _ad.text.trim().isEmpty
                  ? context.m('Bir ad yaz', 'Give it a name')
                  : null,
            ),
          ],
        ),
      ),
      _kenar(
        Column(
          key: _turYeri,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _etiket(context.m('Hangi türden?', 'What kind?'), ust: 22),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final t in _turler)
                  Secenek(
                    localizedCategory(l, t),
                    secili: _tur == t,
                    dokun: () => _turSec(t),
                  ),
              ],
            ),
            if (_denendi && _tur.isEmpty) ...[
              const SizedBox(height: 9),
              Text(
                context.m('Birini seç', 'Pick one'),
                style: yazi(14, k: 560, renk: Renk.kizil, sat: 1.3),
              ),
            ],
          ],
        ),
      ),
      _kenar(_etiket(context.m('Simgesi', 'Symbol'), ust: 24)),
      SizedBox(
        height: 56,
        child: ListView.separated(
          key: ValueKey('simge$_tur'),
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: Olcu.kenar),
          itemCount: simgeler.length,
          separatorBuilder: (_, _) => const SizedBox(width: 8),
          itemBuilder: (context, i) {
            final e = simgeler[i];
            return Basilir(
              etiket: '${context.m('Simge', 'Symbol')} ${i + 1}',
              secili: e == _simge,
              dokun: () => setState(() => _simge = e),
              child: SimgeKutusu(e, boy: 56, secili: e == _simge),
            );
          },
        ),
      ),
      _kenar(
        Padding(
          padding: const EdgeInsets.only(top: 28),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  context.m('Ne kadar sürer?', 'How long does it take?'),
                  style: yazi(16, k: 640, sat: 1.2),
                ),
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Text('$_dk', style: dar(48)),
                  const SizedBox(width: 6),
                  Text(context.m('dk', 'min'), style: yazi(17, k: 620)),
                ],
              ),
            ],
          ),
        ),
      ),
      const SizedBox(height: 14),
      DakikaCetveli(dakika: _dk, sec: (v) => setState(() => _dk = v)),
      Kart(
        dis: const EdgeInsets.fromLTRB(Olcu.kenar, 18, Olcu.kenar, 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              context.m('İstersen ekle', 'Add if you like'),
              style: baslik(22),
            ),
            _etiket(context.m('Set sayılsın mı?', 'Count sets?'), ust: 18),
            Parcali(
              genis: true,
              secenekler: [
                context.m('Hayır', 'No'),
                context.m('Tekrar', 'Reps'),
                context.m('Süre', 'Time'),
              ],
              secili: _sayim.index,
              sec: (i) => setState(() => _sayim = _Sayim.values[i]),
            ),
            AnimatedSize(
              duration: Hareket.orta,
              curve: Hareket.agir,
              alignment: Alignment.topCenter,
              child: _sayim == _Sayim.yok
                  ? const SizedBox(width: double.infinity)
                  : Column(
                      children: [
                        const SizedBox(height: 14),
                        _miktar(
                          context.m('Set', 'Sets'),
                          '$_set',
                          _set > 1 ? () => setState(() => _set--) : null,
                          _set < 10 ? () => setState(() => _set++) : null,
                        ),
                        const SizedBox(height: 8),
                        if (_sayim == _Sayim.tekrar)
                          _miktar(
                            context.m('Bir sette tekrar', 'Reps per set'),
                            '$_tekrar',
                            _tekrar > 1
                                ? () => setState(() => _tekrar--)
                                : null,
                            _tekrar < 100
                                ? () => setState(() => _tekrar++)
                                : null,
                          )
                        else
                          _miktar(
                            context.m('Bir sette saniye', 'Seconds per set'),
                            '$_sn',
                            _sn > 5 ? () => setState(() => _sn -= 5) : null,
                            _sn < 600 ? () => setState(() => _sn += 5) : null,
                          ),
                      ],
                    ),
            ),
            _etiket(context.m('Zorluğu', 'Difficulty'), ust: 20),
            Parcali(
              genis: true,
              secenekler: [
                l.difficultyBeginner,
                l.difficultyIntermediate,
                l.difficultyAdvanced,
              ],
              secili: const [
                'beginner',
                'intermediate',
                'advanced',
              ].indexOf(_zorluk),
              sec: (i) => setState(
                () =>
                    _zorluk = const ['beginner', 'intermediate', 'advanced'][i],
              ),
            ),
            _etiket(context.m('Kısa not', 'Short note'), ust: 20),
            YaziAlani(
              denetci: _not,
              ipucu: context.m('Okul çıkışı saha', 'Court after school'),
              enCok: 120,
              satir: 2,
              degis: (_) => setState(() {}),
            ),
            _etiket(
              context.m('Nasıl yapılıyor?', 'How do you do it?'),
              ust: 20,
            ),
            YaziAlani(
              denetci: _nasil,
              ipucu: context.m(
                'Önce ısın, sonra 20 dakika maç',
                'Warm up, then play for 20 minutes',
              ),
              enCok: 300,
              satir: 4,
              degis: (_) => setState(() {}),
            ),
          ],
        ),
      ),
    ];
  }

  Widget _miktar(
    String ad,
    String deger,
    VoidCallback? az,
    VoidCallback? cok,
  ) => Row(
    children: [
      Expanded(
        child: Text(context.sayi(ad), style: yazi(16, k: 540, sat: 1.2)),
      ),
      ArtiEksi(deger: deger, azalt: az, artir: cok, en: 58),
    ],
  );
}

/// Simgenin durduğu taş. Plan'daki satırda da bu kullanılabilir.
class SimgeKutusu extends StatelessWidget {
  final String emoji;
  final double boy;
  final bool secili;
  const SimgeKutusu(
    this.emoji, {
    super.key,
    this.boy = 46,
    this.secili = false,
  });

  @override
  Widget build(BuildContext context) => CustomPaint(
    painter: YuzeyBoya(
      renkler: secili
          ? const [Color(0xFFFBF6EC), Color(0xFFE9E0CF)]
          : const [Color(0xFF2E3643), Renk.tus],
      duraklar: null,
      kose: 14,
      isik: secili ? .9 : .18,
      golge: secili ? .3 : 0,
      altKoyu: .18,
    ),
    child: SizedBox(
      width: boy,
      height: boy,
      child: Center(
        child: RutinSimge(
          emoji,
          boy: boy * .54,
          renk: secili ? Renk.murekkep : Renk.kemik,
        ),
      ),
    ),
  );
}
