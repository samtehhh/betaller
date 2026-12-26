import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../l10n/app_localizations.dart';
import '../../models/user_profile.dart';
import '../../providers/app_provider.dart';
import '../../utils/haptics.dart';
import '../../utils/num_format.dart';
import '../../utils/saat.dart';
import '../../widgets/plan_widgets.dart' show moveTitle;
import '../eylem.dart';
import '../gun.dart';
import '../kilit.dart';
import '../parcalar.dart';
import '../tema.dart';
import '../yollar.dart';
import 'hareket_ortak.dart';
import 'saglik_gok.dart';
import 'saglik_grafik.dart';
import 'saglik_isaret.dart';

/// Kafein, stres ve günün havası; altında son günler.
class SaglikEkrani extends StatefulWidget {
  const SaglikEkrani({super.key});

  @override
  State<SaglikEkrani> createState() => _SaglikEkraniState();
}

class _SaglikEkraniState extends State<SaglikEkrani> {
  final _k = ScrollController();
  final _y = ValueNotifier<double>(0);
  final _not = TextEditingController();

  /// Bu açılışta eklenenler; son ekleneni geri almak için.
  final _eklenen = <int>[];
  int _hava = 0;
  bool _yaziyor = false;
  bool _havaSor = false;
  int _gun = 7;

  static const _icecek = [
    (Icecek.kahve, 95),
    (Icecek.cay, 40),
    (Icecek.kola, 35),
    (Icecek.enerji, 80),
  ];

  @override
  void initState() {
    super.initState();
    _k.addListener(() => _y.value = _k.offset);
    final j = context.read<AppProvider>().todayJournal;
    if (j != null) {
      _hava = (j['mood'] as int?) ?? 0;
      _not.text = (j['note'] as String?) ?? '';
    }
  }

  @override
  void dispose() {
    _k.dispose();
    _y.dispose();
    _not.dispose();
    super.dispose();
  }

  // ── Eylemler ─────────────────────────────────────────────────────────

  bool _ekle(int mg) {
    if (!kapidanGec(context, Ozellik.saglik)) return false;
    context.read<AppProvider>().addCaffeine(mg);
    setState(() => _eklenen.add(mg));
    return true;
  }

  void _geriAl() {
    final p = context.read<AppProvider>();
    final mg = _eklenen.last;
    setState(_eklenen.removeLast);
    p.addCaffeine(-mg.clamp(0, p.todayCaffeine));
  }

  Future<void> _sifirla() async {
    if (!kapidanGec(context, Ozellik.saglik)) return;
    final evet = await onayAl(
      context,
      soru: context.m(
        'Bugünün kafeini silinsin mi?',
        'Clear today\'s caffeine?',
      ),
      aciklama: context.m(
        'Sayaç 0 mg\'dan başlar.',
        'The count starts again at 0 mg.',
      ),
      evet: context.m('Sil', 'Clear'),
      sil: true,
    );
    if (!evet || !mounted) return;
    context.read<AppProvider>().resetTodayCaffeine();
    setState(_eklenen.clear);
  }

  void _stres(int n) {
    if (!kapidanGec(context, Ozellik.saglik)) return;
    context.read<AppProvider>().setTodayStress(n);
  }

  Future<void> _kaydet() async {
    if (_hava == 0) {
      Haptics.warning();
      setState(() => _havaSor = true);
      return;
    }
    if (!kapidanGec(context, Ozellik.saglik)) return;
    FocusScope.of(context).unfocus();
    context.read<AppProvider>().setTodayJournal(
      mood: _hava,
      note: _not.text.trim(),
    );
    Haptics.success();
    setState(() => _yaziyor = false);
    haberVer(
      context,
      context.m('Bugün kaydedildi, 5 XP', 'Today is saved, 5 XP'),
    );
  }

  // ── Çizim ────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final p = context.watch<AppProvider>();
    final ust = MediaQuery.viewPaddingOf(context).top;
    final simdi = DateTime.now();
    final gun = Gun.icin(p.profile, p.latestHeight, simdi);
    final ad = context.m('Sağlık takibi', 'Wellness');
    final acik = acikMi(context, Ozellik.saglik);
    return Scaffold(
      backgroundColor: Renk.zemin,
      body: Stack(
        children: [
          Positioned.fill(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: Olcu.enGenis),
                child: ListView(
                  controller: _k,
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  padding: EdgeInsets.only(
                    bottom: 36 + MediaQuery.viewPaddingOf(context).bottom,
                  ),
                  children: [
                    Stack(
                      children: [
                        Positioned.fill(
                          child: GunGogu(gun: gun, simdi: simdi),
                        ),
                        // Çizimin kendi yeri 206; söz uzarsa gök büyür.
                        Padding(
                          padding: EdgeInsets.fromLTRB(
                            Olcu.kenar,
                            ust + 58,
                            Olcu.kenar,
                            206,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              FittedBox(
                                fit: BoxFit.scaleDown,
                                alignment: AlignmentDirectional.centerStart,
                                child: Text(context.sayi(ad), style: dar(50)),
                              ),
                              const SizedBox(height: 7),
                              Text(
                                context.sayi(_saatSozu(context, gun, simdi)),
                                style: yazi(16, k: 580, sat: 1.32),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    if (!acik) _kilit(context),
                    _kafein(context, p),
                    ..._stresBolumu(context, p),
                    _gunluk(context, p),
                    ..._hafta(context, p, simdi),
                  ],
                ),
              ),
            ),
          ),
          UstPerde(ad: ad, y: _y, bas: 110),
          Positioned(
            left: 12,
            right: 12,
            top: ust + 4,
            child: Row(
              children: [
                YuvarlakDugme(
                  Cizim.geri,
                  etiket: context.m('Geri', 'Back'),
                  dokun: () => Navigator.maybePop(context),
                ),
                const Spacer(),
                YuvarlakDugme(
                  Cizim.yardim,
                  etiket: context.m('Neden takip ediyoruz?', 'Why track this?'),
                  dokun: () => _bilgi(context),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _saatSozu(BuildContext c, Gun gun, DateTime simdi) {
    final son = (gun.yatis - kafeinArasi + 1440) % 1440;
    final d = gun.dakika(simdi);
    final sonD = (son - gun.kalkis) % 1440;
    final yatD = (gun.yatis - gun.kalkis) % 1440;
    if (d < sonD) {
      final s = saatGoster(son);
      final ek = sayiEki(son % 60 == 0 ? son ~/ 60 : son % 60);
      return c.m(
        "Kafeini $s'${ek}n önce bitir, gece rahat uyu.",
        'Finish caffeine before {0} and sleep well tonight.',
        [s],
      );
    }
    if (d < yatD) {
      return c.m(
        'Kahve saati geçti. Şimdi içersen uykun bölünür.',
        'Coffee time is over. A cup now would break up your sleep.',
      );
    }
    return c.m(
      'Yatış saatin geçti, telefonu bırakma vakti.',
      'It is past your bedtime. Time to put the phone down.',
    );
  }

  Widget _kilit(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(Olcu.kenar, 10, Olcu.kenar, 0),
    child: Satir(
      ad: context.m('Kayıt tutmak Pro\'da', 'Logging is part of Pro'),
      alt: context.m(
        'Kafein, stres ve günün havası',
        'Caffeine, stress and your day',
      ),
      ok: true,
      dokun: () => kapidanGec(context, Ozellik.saglik),
    ),
  );

  Widget _kafein(BuildContext context, AppProvider p) {
    final mg = p.todayCaffeine, sinir = p.caffeineLimit;
    final o = sinir <= 0 ? 0.0 : mg / sinir;
    final soz = mg == 0
        ? context.m('Bugün hiç kafein yok', 'No caffeine today')
        : o < .5
        ? context.m('Sınırın çok altındasın', 'Well under your limit')
        : mg <= sinir
        ? context.m(
            'Sınırına ${sinir - mg}\u00A0mg kaldı',
            '{0}\u00A0mg left to your limit',
            [sinir - mg],
          )
        : context.m(
            'Sınırını ${mg - sinir}\u00A0mg geçtin, bugünlük yeter',
            '{0}\u00A0mg over your limit, enough for today',
            [mg - sinir],
          );
    return Kart(
      ic: const EdgeInsets.fromLTRB(18, 18, 18, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(context.m('Kafein', 'Caffeine'), style: baslik(22)),
          const SizedBox(height: 8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              SayanSayi(
                mg.toDouble(),
                bicim: (v) => '${v.round()}',
                stil: dar(68, k: 850, g: 64),
              ),
              const SizedBox(width: 7),
              Text(birimL('mg'), style: yazi(18, k: 640)),
              const SizedBox(width: 14),
              Expanded(
                child: Text(
                  context.sayi(soz),
                  style: ince(15.5, mg > sinir ? Renk.kizil : Renk.ikinci),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          KafeinCetveli(
            mg: mg,
            sinir: sinir,
            sinirAd: context.m('Sınırın $sinir', 'Your limit {0}', [sinir]),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              for (var i = 0; i < _icecek.length; i++) ...[
                if (i > 0) const SizedBox(width: 8),
                Expanded(child: _icecekTusu(context, _icecek[i])),
              ],
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: IkinciDugme(
                  context.m('Başka', 'Other'),
                  genis: true,
                  dokun: () => _baskaMiktar(context),
                ),
              ),
              if (_eklenen.isNotEmpty) ...[
                const SizedBox(width: 8),
                Expanded(
                  child: IkinciDugme(
                    context.m('Geri al', 'Undo'),
                    genis: true,
                    dokun: _geriAl,
                  ),
                ),
              ],
              if (mg > 0) ...[
                const SizedBox(width: 8),
                Expanded(
                  child: IkinciDugme(
                    context.m('Sıfırla', 'Reset'),
                    genis: true,
                    dokun: _sifirla,
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }

  Widget _icecekTusu(BuildContext context, (Icecek, int) x) {
    final l = AppLocalizations.of(context)!;
    final ad = switch (x.$1) {
      Icecek.kahve => l.wtCoffee,
      Icecek.cay => l.wtTea,
      Icecek.kola => l.wtCola,
      Icecek.enerji => l.wtEnergyDrink,
    };
    final iki = l.wtEnergyDrink.length > 10 && l.wtEnergyDrink.contains(' ');
    return Basilir(
      etiket: '$ad, ${x.$2} ${birimL('mg')}',
      dokun: () => _ekle(x.$2),
      child: CustomPaint(
        painter: const YuzeyBoya(
          renkler: [Color(0xFF303947), Renk.tus],
          duraklar: null,
          kose: 14,
          isik: .2,
          golge: .25,
          altKoyu: .2,
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(4, 12, 4, 11),
          child: Column(
            children: [
              CustomPaint(size: const Size(34, 34), painter: KapBoya(x.$1)),
              const SizedBox(height: 8),
              // Uzun adda dört düğme birden iki satırlık olur.
              SizedBox(
                height: MediaQuery.textScalerOf(context).scale(iki ? 32 : 17),
                child: Center(
                  child: SiganYazi(
                    ad,
                    yazi(14, k: 640, sat: 1.12),
                    satir: iki ? 2 : 1,
                    hiza: TextAlign.center,
                  ),
                ),
              ),
              const SizedBox(height: 2),
              FittedBox(
                child: Text(
                  context.sayi('+${x.$2}\u00A0${birimL('mg')}'),
                  style: yazi(13, k: 560, renk: Renk.ikinci, sat: 1.15),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _baskaMiktar(BuildContext context) async {
    if (!kapidanGec(context, Ozellik.saglik)) return;
    var mg = 60;
    await yaprakAc<void>(
      context,
      baslikYazi: context.m('Kaç mg kafein?', 'How much caffeine?'),
      altYazi: context.m(
        'Kutunun ya da paketin üstünde yazar.',
        'It is printed on the can or the pack.',
      ),
      yap: (c) => StatefulBuilder(
        builder: (c, kur) => Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: ArtiEksi(
                deger: '$mg ${birimL('mg')}',
                en: 150,
                azalt: mg > 5 ? () => kur(() => mg -= 5) : null,
                artir: mg < 500 ? () => kur(() => mg += 5) : null,
              ),
            ),
            const SizedBox(height: 22),
            AnaDugme(
              c.m('Ekle', 'Add'),
              dokun: () {
                Navigator.pop(c);
                if (_ekle(mg)) {
                  haberVer(
                    context,
                    context.m('$mg mg eklendi', '{0} mg added', [mg]),
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _stresBolumu(BuildContext context, AppProvider p) {
    final n = p.todayStress;
    return [
      BolumBasi(
        context.m('Bugün ne kadar gerginsin?', 'How tense are you today?'),
        alt: n == 0
            ? context.m(
                'Soldaki en sakin, sağdaki en gergin',
                'Calmest on the left, most tense on the right',
              )
            : stresAdi(context, n),
      ),
      Padding(
        padding: const EdgeInsets.fromLTRB(Olcu.kenar, 14, Olcu.kenar, 0),
        child: StresSecici(secili: n, sec: _stres),
      ),
    ];
  }

  Widget _gunluk(BuildContext context, AppProvider p) {
    final j = p.todayJournal;
    final kayitli = j != null && !_yaziyor;
    return Kart(
      dis: const EdgeInsets.fromLTRB(Olcu.kenar, 28, Olcu.kenar, 0),
      child: AnimatedSize(
        duration: Hareket.orta,
        curve: Hareket.agir,
        alignment: Alignment.topCenter,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              context.m(
                'Bugün içinde hava nasıl?',
                'What is your weather today?',
              ),
              style: baslik(22),
            ),
            const SizedBox(height: 16),
            if (kayitli) ...[
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  HavaIsareti((j['mood'] as int?) ?? 0, boy: 58, kalin: 1.5),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          context.sayi(
                            havaAdi(context, (j['mood'] as int?) ?? 0),
                          ),
                          style: dar(32, g: 72),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          '${j['note'] ?? ''}'.isEmpty
                              ? context.m('Not yazmadın', 'No note')
                              : '${j['note']}',
                          style: ince(16),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              IkinciDugme(
                context.m('Değiştir', 'Change'),
                genis: true,
                dokun: () {
                  if (!kapidanGec(context, Ozellik.saglik)) return;
                  setState(() {
                    _yaziyor = true;
                    _hava = (j['mood'] as int?) ?? 0;
                    _not.text = '${j['note'] ?? ''}';
                  });
                },
              ),
            ] else ...[
              HavaSecici(
                secili: _hava,
                sec: (n) {
                  Haptics.select();
                  setState(() {
                    _hava = n;
                    _havaSor = false;
                  });
                },
              ),
              if (_havaSor) ...[
                const SizedBox(height: 9),
                Text(
                  context.m('Önce havayı seç', 'Pick the weather first'),
                  style: yazi(14, k: 560, renk: Renk.kizil, sat: 1.3),
                ),
              ],
              const SizedBox(height: 12),
              YaziAlani(
                denetci: _not,
                ipucu: context.m('Bugün nasıldı?', 'How was today?'),
                enCok: 140,
                satir: 2,
              ),
              const SizedBox(height: 14),
              AnaDugme(context.m('Kaydet', 'Save'), yuk: 52, dokun: _kaydet),
            ],
          ],
        ),
      ),
    );
  }

  // ── Son günler ───────────────────────────────────────────────────────

  static List<SaglikGunu> _gunler(AppProvider p, DateTime simdi, int n) => [
    for (var i = n - 1; i >= 0; i--)
      () {
        final t = DateTime(simdi.year, simdi.month, simdi.day - i);
        final k = gunAnahtari(t);
        final s = p.stressByDate[k];
        final j = p.journalByDate[k];
        final h = (j?['mood'] as int?) ?? 0;
        return SaglikGunu(
          t,
          p.caffeineByDate[k],
          (s ?? 0) > 0 ? s : null,
          h > 0 ? h : null,
          '${j?['note'] ?? ''}',
        );
      }(),
  ];

  static double? _ort(Iterable<int?> l) {
    final d = l.whereType<int>().toList();
    return d.isEmpty ? null : d.fold(0, (a, b) => a + b) / d.length;
  }

  List<Widget> _hafta(BuildContext context, AppProvider p, DateTime simdi) {
    final yedi = _gunler(p, simdi, 7);
    final kayit = yedi.fold(
      0,
      (t, g) =>
          t +
          (g.mg != null ? 1 : 0) +
          (g.stres != null ? 1 : 0) +
          (g.hava != null ? 1 : 0),
    );
    final mg = _ort(yedi.map((g) => g.mg));
    final stres = _ort(yedi.map((g) => g.stres));
    final hava = _ort(yedi.map((g) => g.hava));
    final sinir = p.caffeineLimit;

    // Öncelik eski ekrandaki gibi: kafein, stres, hava, her şey yolunda.
    var esne = false;
    final String soz;
    if (kayit < 3) {
      soz = context.m(
        'Haftanın yorumu için 3 kayıt yeter. Şu an $kayit kaydın var.',
        'Three logs are enough for a weekly note. You have {0} so far.',
        [kayit],
      );
    } else if ((mg ?? 0) > sinir * .9) {
      soz = context.m(
        'Bu hafta kafeinin yüksek. İkinci bardağı bırakırsan daha kolay uyursun.',
        'Your caffeine is high this week. Drop the second cup and you will fall asleep faster.',
      );
    } else if ((stres ?? 0) >= 4) {
      esne = true;
      soz = context.m(
        'Bu hafta gerginsin. Akşam birkaç dakika esnemek seni yavaşlatır.',
        'You are tense this week. A few minutes of evening stretching slows you down.',
      );
    } else if (hava != null && hava <= 2.5) {
      soz = context.m(
        'Son günlerin kapalı geçmiş. Gün ışığı, uyku ve biraz hareket iyi gelir.',
        'Your last days were grey. Daylight, sleep and some movement help.',
      );
    } else if ((mg ?? 0) < sinir * .5 &&
        (stres == null || stres <= 2) &&
        (hava == null || hava >= 4)) {
      soz = context.m(
        'Bu hafta kafeinin az, kafan rahat. Böyle devam et.',
        'Low caffeine and a clear head this week. Keep it up.',
      );
    } else {
      soz = context.m(
        'Haftan normal geçiyor. Her gün yazarsan neyin seni yorduğunu görürsün.',
        'A normal week. Log every day and you will see what wears you out.',
      );
    }

    final l = AppLocalizations.of(context)!;
    final veri = _gunler(p, simdi, 14).any((g) => !g.bos);
    final yoga = p.allRoutines.where((r) => r.id == 'evening_yoga').firstOrNull;
    return [
      Padding(
        padding: const EdgeInsets.fromLTRB(Olcu.kenar, 34, Olcu.kenar, 0),
        child: Row(
          children: [
            Expanded(
              child: Text(
                context.m('Son günlerin', 'Your last days'),
                style: baslik(22),
              ),
            ),
            if (veri)
              Parcali(
                secenekler: [
                  context.m('7 gün', '7 days'),
                  context.m('14 gün', '14 days'),
                ],
                secili: _gun == 7 ? 0 : 1,
                sec: (i) => setState(() => _gun = i == 0 ? 7 : 14),
              ),
          ],
        ),
      ),
      Padding(
        padding: const EdgeInsets.fromLTRB(Olcu.kenar, 14, Olcu.kenar, 0),
        child: Text(context.sayi(soz), style: yazi(18, k: 540, sat: 1.4)),
      ),
      if (esne && yoga != null)
        Padding(
          padding: const EdgeInsets.fromLTRB(Olcu.kenar, 14, Olcu.kenar, 0),
          child: Align(
            alignment: AlignmentDirectional.centerStart,
            child: IkinciDugme(
              moveTitle(l, yoga.id),
              dokun: () => hareketAc(context, yoga),
            ),
          ),
        ),
      if (veri) ...[
        Padding(
          padding: const EdgeInsets.fromLTRB(Olcu.kenar, 20, Olcu.kenar, 0),
          child: SaglikGrafik(gunler: _gunler(p, simdi, _gun), sinir: sinir),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(Olcu.kenar, 22, Olcu.kenar, 0),
          child: Text(
            context.m('7 günün ortalaması', 'Average of 7 days'),
            style: ince(15),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(Olcu.kenar, 10, Olcu.kenar, 0),
          child: Row(
            children: [
              _ortalama(
                context.m('Kafein', 'Caffeine'),
                mg == null ? null : '${mg.round()}',
                birimL('mg'),
              ),
              _ortalama(context.m('Stres', 'Stress'), stres?.fixedL(1), '/ 5'),
              _ortalama(context.m('Hava', 'Mood'), hava?.fixedL(1), '/ 5'),
            ],
          ),
        ),
      ],
    ];
  }

  Widget _ortalama(String ad, String? v, String birim) => Expanded(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.sayi(ad),
          style: yazi(14, k: 560, renk: Renk.ikinci, sat: 1.2),
        ),
        const SizedBox(height: 5),
        Row(
          textDirection: TextDirection.ltr,
          mainAxisAlignment: context.sagdan
              ? MainAxisAlignment.end
              : MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Text(
              v ?? context.m('Yok', 'None'),
              style: dar(v == null ? 22 : 32),
            ),
            if (v != null) ...[
              const SizedBox(width: 4),
              Text(
                context.sayi(birim),
                style: yazi(13.5, k: 560, renk: Renk.ikinci, sat: 1),
              ),
            ],
          ],
        ),
      ],
    ),
  );

  void _bilgi(BuildContext context) {
    final p = context.read<AppProvider>();
    final y = UserProfile.parseTime(p.profile?.bedtime ?? '23:00') ?? (23, 0);
    final son = saatGoster((y.$1 * 60 + y.$2 - kafeinArasi + 1440) % 1440);
    Widget madde(String ad, String metin) => Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(context.sayi(ad), style: yazi(17, k: 700, sat: 1.25)),
          const SizedBox(height: 4),
          Text(context.sayi(metin), style: ince(16)),
        ],
      ),
    );
    yaprakAc<void>(
      context,
      baslikYazi: context.m('Neden takip ediyoruz?', 'Why track this?'),
      yap: (c) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          madde(
            c.m('Kafein', 'Caffeine'),
            c.m(
              'Büyüme hormonu en çok derin uykuda salgılanır. Kafein içtikten 6 saat sonra bile o uykuyu böler, o yüzden son kahven $son. Yaşına göre günlük sınırın ${p.caffeineLimit}\u00A0mg.',
              'Most growth hormone is released in deep sleep. Caffeine still breaks that sleep up 6 hours later, so your last coffee is at {0}. At your age the daily limit is {1}\u00A0mg.',
              [son, p.caffeineLimit],
            ),
          ),
          madde(
            c.m('Stres', 'Stress'),
            c.m(
              'Uzun süren gerginlik uykuyu ve iştahı bozar. Hangi günlerde arttığını görünce nedenini bulmak kolaylaşır.',
              'Long stretches of tension spoil sleep and appetite. Seeing which days it rises makes the cause easier to find.',
            ),
          ),
          madde(
            c.m('Hava', 'Mood'),
            c.m(
              'Bir kelime ve bir not. İki hafta sonra kötü günlerin uykuyla mı kahveyle mi geldiğini görürsün.',
              'One word and one note. In two weeks you see whether bad days follow poor sleep or coffee.',
            ),
          ),
          IkinciDugme(
            c.m('Tamam', 'OK'),
            genis: true,
            yuk: 52,
            punto: 16,
            kose: Olcu.dugmeKose,
            dokun: () => Navigator.pop(c),
          ),
        ],
      ),
    );
  }
}
