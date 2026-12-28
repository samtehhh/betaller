import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../l10n/app_localizations.dart';
import '../../models/routine.dart';
import '../../providers/app_provider.dart';
import '../../utils/daily_targets.dart';
import '../../utils/haptics.dart';
import '../../widgets/plan_widgets.dart' show doseLabel, moveTitle;
import '../gun.dart';
import '../kilit.dart';
import '../parcalar.dart';
import '../tema.dart';
import '../yollar.dart';
import 'durus_cekul.dart';
import 'durus_test.dart';
import 'durus_veri.dart';
import 'fotograf_liste.dart' show gunKisa;
import 'fotograf_parca.dart';

/// Duruş: fotoğrafın önünden sarkan çekül, üç bölgenin ipe göre yeri, her
/// bölgenin iki hareketi, tekrar zamanı ve puanların çizgisi.
class DurusEkrani extends StatefulWidget {
  const DurusEkrani({super.key});
  @override
  State<DurusEkrani> createState() => _DurusEkraniState();
}

class _DurusEkraniState extends State<DurusEkrani> {
  /// Bakılan test; boşsa sonuncusu.
  String? _secili;

  Future<void> _test() async {
    if (!kapidanGec(context, Ozellik.durus)) return;
    final oldu = await sahneAc<bool>(context, const DurusTesti());
    if (oldu == true && mounted) setState(() => _secili = null);
  }

  Future<bool> _sil(BuildContext c, Map<String, dynamic> k) async {
    Haptics.warning();
    final t = kayitGun(k);
    final p = c.read<AppProvider>();
    final evet = await onayAl(
      c,
      soru: c.m('Bu test silinsin mi?', 'Delete this check?'),
      aciklama: t == null
          ? null
          : c.m(
              '${gunAy(c, t)} testinin puanı ve fotoğrafı listeden çıkar.',
              'The score and photo from {0} leave the list.',
              [gunAy(c, t)],
            ),
      evet: c.m('Testi sil', 'Delete check'),
      sil: true,
    );
    if (!evet || !mounted) return false;
    p.deletePostureAnalysis(k['id'] as String);
    fotografAt(kayitYol(k));
    setState(() => _secili = null);
    if (c.mounted) haberVer(c, c.m('Test silindi', 'Check deleted'));
    return true;
  }

  void _bak(Map<String, dynamic> k) {
    final t = kayitGun(k);
    sahneAc<void>(
      context,
      BuyukBak(
        kareler: [
          BuyukKare(
            yol: kayitYol(k),
            ust: Text('${durusToplam(k)}', style: dar(56)),
            alt: t == null
                ? ''
                : context.m(
                    '${gunAy(context, t)} testi, 100 üzerinden',
                    '{0} check, out of 100',
                    [gunAy(context, t)],
                  ),
            sil: (c) => _sil(c, k),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final hepsi = context.watch<AppProvider>().postureAnalyses;
    final h = FotoSayfa.yukseklik(context);
    final ad = context.m('Duruş', 'Posture');
    final nasil = YuvarlakDugme(
      Cizim.yardim,
      etiket: context.m('Test nasıl çalışır', 'How the check works'),
      dokun: () => nasilCalisir(context),
    );

    if (hepsi.isEmpty) {
      return FotoSayfa(
        ad: ad,
        sag: nasil,
        kahramanYuk: h + 10,
        kahraman: CekulluFoto(
          yol: hareketKapagi('posture_check'),
          bas: .475,
          dip: .8,
          hiza: const Alignment(0, .25),
        ),
        dilimler: [dilim(const _BosAnlati())],
        dip: AnaDugme(
          context.m('Testi başlat', 'Start the check'),
          dokun: _test,
        ),
      );
    }

    var i = _secili == null
        ? hepsi.length - 1
        : hepsi.indexWhere((k) => k['id'] == _secili);
    if (i < 0) i = hepsi.length - 1;
    final k = hepsi[i];
    final sonMu = i == hepsi.length - 1;
    final t = kayitGun(k);
    final fark = i == 0 ? null : durusToplam(k) - durusToplam(hepsi[i - 1]);
    final sira = bolgeSirasi(k);
    final iyi = sira.first.puan(k) >= 80;

    final son = kayitGun(hepsi.last) ?? DateTime.now();
    final gecen = gunFarki(son, DateTime.now());
    final vakti = gecen >= durusAraligi;

    final gunYazi = t == null ? '' : gunAy(context, t);
    final farkYazi = fark == null || fark == 0
        ? ''
        : context.m(
            ', öncekinden ${fark > 0 ? '+' : ''}$fark',
            ', {0}{1} from the one before',
            [fark > 0 ? '+' : '', fark],
          );

    return FotoSayfa(
      ad: ad,
      sag: nasil,
      kahramanYuk: h,
      kahraman: Stack(
        fit: StackFit.expand,
        children: [
          CekulluFoto(
            key: ValueKey(k['id']),
            yol: kayitYol(k),
            kayit: k['id'] as String?,
            dip: .7,
            dokun: () => _bak(k),
          ),
          Positioned(
            left: Olcu.kenar,
            right: Olcu.kenar,
            bottom: 6,
            child: IgnorePointer(
              child: PuanBasi(puan: durusToplam(k), alt: '$gunYazi$farkYazi'),
            ),
          ),
        ],
      ),
      dilimler: [
        dilim(
          Padding(
            padding: const EdgeInsets.fromLTRB(Olcu.kenar, 30, Olcu.kenar, 0),
            child: SapmaCizimi(k),
          ),
        ),
        dilim(_IlkBolge(kayit: k, bolge: sira.first, iyi: iyi)),
        dilim(_Digerleri(kayit: k, bolgeler: sira.sublist(1))),
        dilim(
          _Tekrar(
            son: son,
            gecen: gecen,
            vakti: vakti,
            kilitli: !acikMi(context, Ozellik.durus),
            test: _test,
          ),
        ),
        dilim(
          _Gecmis(
            hepsi: hepsi,
            secili: k,
            sonMu: sonMu,
            sec: (id) => setState(() => _secili = id),
            bak: () => _bak(k),
            sil: () => _sil(context, k),
          ),
        ),
      ],
    );
  }
}

void _hareketeGit(BuildContext context, String id) {
  final p = context.read<AppProvider>();
  final Routine? r = p.allRoutines.where((x) => x.id == id).firstOrNull;
  if (r == null) return;
  final bugun = p.todayMoves.where((m) => m.routineId == id).firstOrNull;
  hareketAc(context, r, doz: bugun ?? moveDose(id));
}

/// En zayıf bölge: cümlesi ve büyük kapaklarıyla iki hareketi.
class _IlkBolge extends StatelessWidget {
  final Map<String, dynamic> kayit;
  final Bolge bolge;
  final bool iyi;
  const _IlkBolge({
    required this.kayit,
    required this.bolge,
    required this.iyi,
  });

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final h = bolge.hareketler(kayit);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        BolumBasi(
          iyi
              ? context.m('Üçü de yerinde', 'All three are in line')
              : switch (bolge) {
                  Bolge.bas => context.m('Önce başın', 'Head first'),
                  Bolge.omuz => context.m('Önce omuzların', 'Shoulders first'),
                  Bolge.bel => context.m('Önce belin', 'Lower back first'),
                },
          alt: bolge.anlam(context, kayit),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(Olcu.kenar, 16, Olcu.kenar, 0),
          child: Row(
            children: [
              for (final (i, id) in h.indexed) ...[
                if (i > 0) const SizedBox(width: 12),
                Expanded(
                  child: HareketKaresi(
                    id: id,
                    ad: moveTitle(l, id),
                    alt: acikMi(context, Ozellik.antrenman)
                        ? _doz(l, id)
                        : null,
                    dokun: () => _hareketeGit(context, id),
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

String? _doz(AppLocalizations l, String id) {
  final d = moveDose(id);
  return d == null ? null : doseLabel(l, d);
}

/// Öteki iki bölge, tek kartta.
class _Digerleri extends StatelessWidget {
  final Map<String, dynamic> kayit;
  final List<Bolge> bolgeler;
  const _Digerleri({required this.kayit, required this.bolgeler});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    return Kart(
      dis: const EdgeInsets.fromLTRB(Olcu.kenar, 24, Olcu.kenar, 0),
      ic: const EdgeInsets.fromLTRB(18, 20, 18, 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final (i, b) in bolgeler.indexed) ...[
            if (i > 0) ...[
              const SizedBox(height: 8),
              Container(height: 1, color: const Color(0x17FFECD6)),
              const SizedBox(height: 20),
            ],
            Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Text(context.sayi(b.ad(l)), style: baslik(21)),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    context.sayi(b.durum(context, kayit)),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.end,
                    style: yazi(
                      14.5,
                      k: 580,
                      renk: b.puan(kayit) >= 80 ? Renk.ikinci : Renk.toprak,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(context.sayi(b.anlam(context, kayit)), style: ince(15)),
            const SizedBox(height: 8),
            for (final id in b.hareketler(kayit))
              Satir(
                bas: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(
                    hareketKapagi(id),
                    width: 48,
                    height: 60,
                    fit: BoxFit.cover,
                    cacheWidth: 160,
                    excludeFromSemantics: true,
                  ),
                ),
                ad: moveTitle(l, id),
                alt: acikMi(context, Ozellik.antrenman) ? _doz(l, id) : null,
                ok: true,
                enAz: 76,
                dokun: () => _hareketeGit(context, id),
              ),
          ],
        ],
      ),
    );
  }
}

/// Bir haftalık ara: kaç gün geçtiği yedi çentikli ölçekte.
class _Tekrar extends StatelessWidget {
  final DateTime son;
  final int gecen;
  final bool vakti, kilitli;
  final VoidCallback test;
  const _Tekrar({
    required this.son,
    required this.gecen,
    required this.vakti,
    required this.kilitli,
    required this.test,
  });

  @override
  Widget build(BuildContext context) {
    final kalan = durusAraligi - gecen;
    final gun = son.add(const Duration(days: durusAraligi));
    return Padding(
      padding: const EdgeInsets.fromLTRB(Olcu.kenar, 32, Olcu.kenar, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  vakti
                      ? context.m(
                          'Testi yenileme zamanı',
                          'Time to check again',
                        )
                      : kalan == 1
                      ? context.m('Yarın yeniden bak', 'Check again tomorrow')
                      : context.m(
                          '$kalan gün sonra yeniden bak',
                          'Check again in {0} days',
                          [kalan],
                        ),
                  style: baslik(22),
                ),
              ),
              const SizedBox(width: 16),
              SizedBox(
                width: 84,
                child: CentikOlcek(
                  oran: gecen / durusAraligi,
                  renk: Renk.mavi,
                  bolme: durusAraligi,
                  yuk: 20,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            vakti
                ? context.m(
                    'Son testin üstünden $gecen gün geçti. Aynı duvar, aynı üç soru.',
                    'It has been {0} days. Same wall, same three questions.',
                    [gecen],
                  )
                : context.m(
                    '${haftaGunu(context, gun.weekday)} gününe kadar hareketleri yap, işe yaradığını orada görürsün.',
                    'Do the moves until {0}, then see what changed.',
                    [haftaGunu(context, gun.weekday)],
                  ),
            style: ince(),
          ),
          const SizedBox(height: 16),
          if (vakti)
            AnaDugme(context.m('Testi yenile', 'Check again'), dokun: test)
          else
            IkinciDugme(
              context.m('Şimdi yenile', 'Check again now'),
              yuk: 52,
              punto: 16,
              genis: true,
              kose: Olcu.dugmeKose,
              dokun: test,
            ),
        ],
      ),
    );
  }
}

/// Son sekiz test: puan çizgisi, altında o günün fotoğrafları. Seçilen test
/// yukarıda açılır.
class _Gecmis extends StatelessWidget {
  final List<Map<String, dynamic>> hepsi;
  final Map<String, dynamic> secili;
  final bool sonMu;
  final ValueChanged<String> sec;
  final VoidCallback bak, sil;
  const _Gecmis({
    required this.hepsi,
    required this.secili,
    required this.sonMu,
    required this.sec,
    required this.bak,
    required this.sil,
  });

  @override
  Widget build(BuildContext context) {
    final l = hepsi.length > 8 ? hepsi.sublist(hepsi.length - 8) : hepsi;
    final fark = durusToplam(l.last) - durusToplam(l.first);
    final t = kayitGun(secili);
    final i = l.indexWhere((k) => k['id'] == secili['id']);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        BolumBasi(
          context.m('Puanların', 'Your scores'),
          alt: l.length < 2
              ? context.m(
                  'Bu ilk testin. İkincisiyle çizgin burada başlar.',
                  'This is your first check. Your line starts here with the second one.',
                )
              : fark > 0
              ? context.m(
                  '${gunAy(context, kayitGun(l.first)!)} testinden beri $fark puan arttı',
                  'Up {0} points since {1}',
                  [fark, gunAy(context, kayitGun(l.first)!)],
                )
              : fark < 0
              ? context.m(
                  '${gunAy(context, kayitGun(l.first)!)} testinden beri ${-fark} puan düştü',
                  'Down {0} points since {1}',
                  [-fark, gunAy(context, kayitGun(l.first)!)],
                )
              : context.m('İlk testinle aynı', 'Same as your first check'),
        ),
        if (l.length > 1)
          Padding(
            padding: const EdgeInsets.fromLTRB(Olcu.kenar, 14, Olcu.kenar, 0),
            child: PuanCizgisi(
              puanlar: [for (final k in l) durusToplam(k)],
              gunler: [for (final k in l) kayitGun(k) ?? DateTime.now()],
              secili: i < 0 ? l.length - 1 : i,
              sec: (i) => sec(l[i]['id'] as String),
            ),
          ),
        const SizedBox(height: 16),
        SizedBox(
          height: 100 + 26 * MediaQuery.textScalerOf(context).scale(14) / 14,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            // Üstündeki çizgiyle aynı sırada, eskiden yeniye soldan sağa.
            reverse: context.sagdan,
            padding: const EdgeInsets.symmetric(horizontal: Olcu.kenar),
            itemCount: l.length,
            separatorBuilder: (_, _) => const SizedBox(width: 10),
            itemBuilder: (c, n) {
              final k = l[n];
              final g = kayitGun(k);
              final se = k['id'] == secili['id'];
              return Basilir(
                dokun: () => sec(k['id'] as String),
                secili: se,
                etiket: g == null ? '' : gunAy(c, g),
                child: SizedBox(
                  width: 72,
                  child: Column(
                    children: [
                      Container(
                        width: 72,
                        height: 94,
                        padding: EdgeInsets.all(se ? 4 : 0),
                        foregroundDecoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(
                            color: se ? Renk.mor2 : const Color(0x00000000),
                            width: 2.5,
                          ),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: FotoResim(kayitYol(k), en: 90),
                        ),
                      ),
                      const SizedBox(height: 7),
                      Text(
                        context.sayi(g == null ? '' : gunKisa(c, g)),
                        maxLines: 1,
                        style: yazi(
                          13.5,
                          k: 580,
                          renk: se ? Renk.kemik : Renk.ikinci,
                          sat: 1.1,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(Olcu.kenar, 6, Olcu.kenar, 0),
          child: Satir(
            ad: t == null
                ? ''
                : context.m(
                    '${gunAy(context, t)} testi, ${durusToplam(secili)} puan',
                    '{0} check, {1} points',
                    [gunAy(context, t), durusToplam(secili)],
                  ),
            alt: sonMu
                ? context.m('Yukarıda bu test açık', 'Shown at the top')
                : context.m(
                    'Yukarıda bu eski test açık',
                    'This older check is shown at the top',
                  ),
            dokun: bak,
            son: IkinciDugme(
              null,
              en: 44,
              simge: const Simge(Cizim.cop, boy: 20, renk: Renk.ikinci),
              etiket: context.m('Testi sil', 'Delete check'),
              dokun: sil,
            ),
          ),
        ),
      ],
    );
  }
}

class _BosAnlati extends StatelessWidget {
  const _BosAnlati();
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(Olcu.kenar, 4, Olcu.kenar, 0),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.m(
            'Kulağın, omuzun, kalçan aynı ipte mi?',
            'Do your ear, shoulder and hip share one line?',
          ),
          style: baslik(29),
        ),
        const SizedBox(height: 10),
        Text(
          context.m(
            'Yandan bir fotoğraf, duvarda üç soru, bir dakika. Sonunda puanını ve kayan her bölge için iki hareketi alırsın.',
            'One side photo, three questions at the wall, one minute. You get a score and two moves for every spot that is off.',
          ),
          style: ince(16.5),
        ),
      ],
    ),
  );
}

/// Testin dört adımı.
Future<void> nasilCalisir(BuildContext context) {
  final l = AppLocalizations.of(context)!;
  final adim = [
    l.pgPostureStep1,
    l.pgPostureStep2,
    l.pgPostureStep3,
    l.pgPostureStep4,
  ];
  return yaprakAc<void>(
    context,
    baslikYazi: context.m('Test nasıl çalışır', 'How the check works'),
    yap: (c) => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final (i, a) in adim.indexed)
          Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 32,
                  child: Text(context.sayi('${i + 1}'), style: dar(30)),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(
                      context.sayi(a),
                      style: yazi(16, k: 500, sat: 1.35),
                    ),
                  ),
                ),
              ],
            ),
          ),
        const SizedBox(height: 4),
        AnaDugme(c.m('Tamam', 'Got it'), dokun: () => Navigator.pop(c)),
      ],
    ),
  );
}
