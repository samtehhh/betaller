import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../l10n/app_localizations.dart';
import '../../providers/app_provider.dart';
import '../../services/analytics.dart';
import '../../services/notification_service.dart';
import '../../utils/daily_targets.dart';
import '../../utils/localized_data.dart';
import '../../utils/saat.dart';
import '../../utils/units.dart';
import '../depo.dart';
import '../eylem.dart';
import '../gun.dart';
import '../ilk_gun_veri.dart';
import '../kabuk.dart';
import '../parcalar.dart';
import '../tema.dart';
import '../yollar.dart';
import 'bugun_alt_cizim.dart';

// İlk günün deneyi, ekranlara bakan yüzü: kart, başlatma ve haberler.

/// Kişinin yatış ve kalkış saatiyle deneyin şu anki hâli.
IlkGun? ilkGunOku(AppProvider p) {
  final k = Depo.i.ilkGun;
  if (p.profile == null || k.isEmpty) return null;
  final n = Kabuk.saat();
  final g = Gun.icin(p.profile, p.latestHeight, n);
  return IlkGun.oku(k, simdi: n, yatis: g.yatis, kalkis: g.kalkis);
}

/// Deney sürüyor ve sıradaki ölçümü bekliyor: haftalık ölçüm araya girmez.
bool ilkGunSuruyor(AppProvider p) => ilkGunOku(p)?.adim != null;

/// Ölç ekranı şimdi açılırsa hangi deney adımıdır.
DeneyAdimi? ilkGunAdimi(AppProvider p) {
  final d = ilkGunOku(p);
  return d != null && d.simdi ? d.adim : null;
}

/// Ölç'e yazılacak adım. Akşam ölçüldükten sonra sabaha kadar yapılan ölçüm
/// akşamınkini düzeltir: günün en kısa boyu büyüme çizgisine girmez.
DeneyAdimi? ilkGunOlcumu(AppProvider p) {
  final d = ilkGunOku(p);
  if (d == null || d.simdi) return d?.adim;
  return d.adim == DeneyAdimi.sabah ? DeneyAdimi.aksam : null;
}

/// Tur biter bitmez bir kez başlar.
void ilkGunBaslat(AppProvider p) {
  if (p.profile == null || p.journeyProgress != 2) return;
  if (Depo.i.ilkGun.isNotEmpty) return;
  Depo.i.ilkGunYaz(IlkGun.basla(Kabuk.saat()));
  Analytics.track('first_day', {'step': 'start'});
}

/// İlk hareket yapıldı mı. Yolculuğu su ya da öğün tiki de kapatır; bu durak
/// yalnız antrenman hareketiyle kapanır.
bool ilkHareketYapildi(AppProvider p) =>
    Depo.i.ilkGun['hareket'] == true || BugunAntrenman.oku(p).biten.isNotEmpty;

/// İlk hareket hediyesi bir kezdir: ücretsiz gün bittikten sonra başlayan
/// kartta (her şeyi silip yeniden başlayanda) yoktur.
bool ilkHareketHediye(AppProvider p) {
  if (!p.movesLocked || ilkHareketYapildi(p)) return true;
  final bas = DateTime.tryParse('${Depo.i.ilkGun['gun']}');
  final son = p.freeDayEnd;
  return bas == null || son == null || !bas.isAfter(son);
}

/// Yeni gelenin ilk işi birkaç dakikada biter: sıradaki ilk kısa hareket,
/// hepsi uzunsa en kısası.
MoveDose? ilkHareket(AppProvider p) {
  final l = BugunAntrenman.oku(p).hareketler;
  if (l.isEmpty) return null;
  return l.firstWhere(
    (m) => m.minutes <= 5,
    orElse: () => l.reduce((a, b) => b.minutes < a.minutes ? b : a),
  );
}

/// İlk hareket nereden tiklenirse tiklensin deneyde bir kez sayılır.
void ilkGunHareketIsle(AppProvider p) {
  if (Depo.i.ilkGun['hareket'] == true || !ilkHareketYapildi(p)) return;
  if (ilkGunOku(p) == null) return;
  Depo.i.ilkGunYaz({...Depo.i.ilkGun, 'hareket': true});
  Analytics.track('first_day', {'step': 'move'});
}

/// Bu gecenin ve sabahın bildirimlerini deneyin son hâline getirir.
Future<void> ilkGunHaberKur(BuildContext context, IlkGun? d) {
  final u = context.read<AppProvider>().units;
  final (a, s) = d?.bildirimler(Kabuk.saat()) ?? (null, null);
  return NotificationService().scheduleFirstDay(
    evening: a,
    morning: s,
    eveningText: (
      context.m('Yatmadan boyunu ölç', 'Measure yourself before bed'),
      context.m(
        'Sabah yeniden ölçünce uykunda ne kadar uzadığını göreceksin.',
        'Measure again in the morning and see how much you grew in your sleep.',
      ),
    ),
    morningText: (
      context.m('Kalkar kalkmaz ölç', 'Measure as soon as you get up'),
      d?.aksam == null
          ? ''
          : context.m(
              'Dün gece ${boyInceBirim(u, d!.aksam!)} ölçmüştün. Bakalım gece ne kadar geldi.',
              'You were {0} last night. Let\'s see how much came back.',
              [boyInceBirim(u, d.aksam!)],
            ),
    ),
  );
}

/// "Bana hatırlat". Saatleri kabuk kurar, burada izin istenir.
Future<void> ilkGunHatirlat(BuildContext context) async {
  final oldu = await bildirimleriAc(context, true);
  if (oldu) Analytics.track('first_day', {'step': 'remind'});
  if (!context.mounted) return;
  final d = ilkGunOku(context.read<AppProvider>());
  final saat = d == null
      ? null
      : d.adim == DeneyAdimi.aksam
      ? d.aksamAn
      : d.sabahAn;
  haberVer(
    context,
    !oldu
        ? context.m(
            'Telefon ayarlarından bildirim izni ver',
            'Allow notifications in your phone settings',
          )
        : saat == null
        ? context.m('Bildirimler açıldı', 'Notifications are on')
        : _haberSozu(context, saat),
  );
}

int _dk(DateTime t) => t.hour * 60 + t.minute;

String _haberSozu(BuildContext c, DateTime t) => c.m(
  '${saatteYaz(c, _dk(t))} haber veririz',
  'We\'ll let you know {0}',
  [saatteYaz(c, _dk(t))],
);

/// "Bu gece 22:00"
String _aksamYaz(BuildContext c, DateTime t) {
  final s = saatGoster(_dk(t));
  if (t.hour >= 21 || t.hour < 5) return c.m('Bu gece $s', 'Tonight {0}', [s]);
  if (t.hour >= 12) return c.m('Bu akşam $s', 'This evening {0}', [s]);
  return c.m('Yatmadan $s', 'Before bed {0}', [s]);
}

/// "Yarın sabah 07:00"
String _sabahYaz(BuildContext c, DateTime t) {
  final s = saatGoster(_dk(t));
  if (t.hour < 4 || t.hour >= 12) {
    return c.m('Kalkınca $s', 'On waking {0}', [s]);
  }
  return t.day == Kabuk.saat().day
      ? c.m('Bu sabah $s', 'This morning {0}', [s])
      : c.m('Yarın sabah $s', 'Tomorrow {0}', [s]);
}

// ── Kart ───────────────────────────────────────────────────────────────

/// Bugün'deki kart. Başlangıcın üçüncü adımı burada kapanır; deney bitince
/// yerini [bitince] alır.
class IlkGunKarti extends StatefulWidget {
  final Widget bitince;
  const IlkGunKarti({super.key, required this.bitince});
  @override
  State<IlkGunKarti> createState() => _IlkGunKartiState();
}

class _IlkGunKartiState extends State<IlkGunKarti> {
  late final Timer _dakika;
  late final AppLifecycleListener _donus;

  // Ekran açıkken ya da arkadayken saat ilerler; sıradaki durak değişir.
  void _yenile() {
    if (mounted) setState(() {});
  }

  @override
  void initState() {
    super.initState();
    _dakika = Timer.periodic(const Duration(minutes: 1), (_) => _yenile());
    _donus = AppLifecycleListener(onResume: _yenile);
  }

  @override
  void dispose() {
    _dakika.cancel();
    _donus.dispose();
    super.dispose();
  }

  void _hareketAc(BuildContext context) {
    final p = context.read<AppProvider>();
    final m = ilkHareket(p);
    if (m == null) return sekmeyeGit(context, 2, plan: 0);
    antrenmanAc(
      context,
      hareketler: [m],
      baslik: _hareketAdi(context, m.routineId),
      bitince: (id) => bagliTik(p, id),
    );
  }

  String _hareketAdi(BuildContext context, String id) =>
      localizedRoutine(AppLocalizations.of(context)!, id)['title'] ?? '';

  @override
  Widget build(BuildContext context) {
    final p = context.watch<AppProvider>();
    return ListenableBuilder(
      listenable: Listenable.merge([Depo.i, bildirimAcik]),
      builder: (context, _) {
        final d = ilkGunOku(p);
        if (d == null) return widget.bitince;
        return Kart(
          ic: EdgeInsets.zero,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _Serit(d, p),
              Padding(
                padding: const EdgeInsets.fromLTRB(18, 4, 18, 10),
                child: d.sonuc
                    ? _sonuc(context, p, d)
                    : _duraklar(context, p, d),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _hareketSatiri(BuildContext context, AppProvider p, bool one) {
    final bitti = ilkHareketYapildi(p);
    final m = ilkHareket(p);
    return _Durak(
      ad: context.m('İlk hareketini yap', 'Do your first move'),
      bitti: bitti,
      sirada: one,
      vakit: bitti || m == null
          ? null
          : context.m('${m.minutes} dk', '{0} min', [m.minutes]),
      soz: m == null
          ? null
          : context.m(
              '${_hareketAdi(context, m.routineId)}. Bugünün antrenmanından bir hareket.',
              '{0}. One move from today\'s workout.',
              [_hareketAdi(context, m.routineId)],
            ),
      dugme: AnaDugme(
        context.m('Şimdi yap', 'Do it now'),
        yuk: 48,
        punto: 17,
        dokun: () => _hareketAc(context),
      ),
      dokun: bitti || one ? null : () => _hareketAc(context),
    );
  }

  Widget _duraklar(BuildContext context, AppProvider p, IlkGun d) {
    final aksamda = d.adim == DeneyAdimi.aksam;
    final hediye = ilkHareketHediye(p);
    final hareket = hediye && !ilkHareketYapildi(p) && aksamda && !d.simdi;
    final u = p.units;

    Widget olc(DeneyAdimi a) => AnaDugme(
      context.m('Şimdi ölç', 'Measure now'),
      yuk: 48,
      punto: 17,
      dokun: () => olcAc(context, deney: a),
    );
    Widget? hatirlat() => bildirimAcik.value
        ? null
        : IkinciDugme(
            context.m('Bana hatırlat', 'Remind me'),
            simge: const Simge(Cizim.zil, boy: 18, kalin: 2.1),
            genis: true,
            yuk: 48,
            punto: 16,
            kose: Olcu.dugmeKose,
            dokun: () => ilkGunHatirlat(context),
          );
    String bekle(String s, DateTime t) =>
        bildirimAcik.value ? '$s ${_haberSozu(context, t)}.' : s;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (hediye) _hareketSatiri(context, p, hareket),
        _Durak(
          ad: context.m('Boyunu ölç', 'Measure yourself'),
          bitti: !aksamda,
          sirada: aksamda && !hareket,
          vakit: !aksamda
              ? bagla(boyInceBirim(u, d.aksam!))
              : d.simdi
              ? context.m('Şimdi', 'Now')
              : _aksamYaz(context, d.aksamAn),
          soz: d.simdi
              ? context.m(
                  'Omurgan gün boyu sıkıştı, şu an en kısa hâlindesin.',
                  'Your spine has been squeezed all day. You\'re at your shortest now.',
                )
              : bekle(
                  context.m(
                    'Omurgan gün boyu sıkışır, yatmadan önce en kısa hâlindesin.',
                    'Your spine gets squeezed all day. You\'re shortest at bedtime.',
                  ),
                  d.aksamAn,
                ),
          dugme: d.simdi ? olc(DeneyAdimi.aksam) : hatirlat(),
          // Yanlış yazılan akşam ölçümü yatana kadar düzeltilir.
          dokun: !aksamda && !d.simdi
              ? () => olcAc(context, deney: DeneyAdimi.aksam)
              : null,
        ),
        _Durak(
          ad: context.m('Yeniden ölç', 'Measure again'),
          bitti: false,
          sirada: !aksamda,
          vakit: !aksamda && d.simdi
              ? context.m('Şimdi', 'Now')
              : _sabahYaz(context, d.sabahAn),
          soz: d.simdi
              ? context.m(
                  'Omurgan uykunda açıldı. Ayağa kalkınca ilk 10 dakika içinde ölç.',
                  'Your spine opened up in your sleep. Measure within 10 minutes of getting up.',
                )
              : bekle(
                  context.m(
                    'Omurgan uykunda açılır. Kalkar kalkmaz ölç.',
                    'Your spine opens up in your sleep. Measure as soon as you get up.',
                  ),
                  d.sabahAn,
                ),
          dugme: d.simdi ? olc(DeneyAdimi.sabah) : hatirlat(),
        ),
      ],
    );
  }

  Widget _sonuc(BuildContext context, AppProvider p, IlkGun d) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Padding(
        padding: const EdgeInsets.only(top: 4, bottom: 8),
        child: Text(
          geceOnda(p.units, d.aksam!, d.sabah!) > 0
              ? context.m(
                  'Gün içinde yine sıkışacak, bu gece yine geri gelecek.',
                  'It will shrink again today and come back again tonight.',
                )
              : ilkDakikaSozu(context),
          style: ince(15.5),
        ),
      ),
      if (!ilkHareketYapildi(p) && ilkHareketHediye(p))
        _hareketSatiri(context, p, true),
    ],
  );
}

/// Fark çıkmayınca ne yapacağı.
String ilkDakikaSozu(BuildContext context) => context.m(
  'Boy kalkınca hızla iner. Ayağa kalkınca ilk 10 dakika içinde ölçersen gece gelen boyu yakalarsın.',
  'Height drops fast once you\'re up. Measure within 10 minutes of getting up to catch what the night gave you.',
);

/// Sabah boyu akşamınkinden uzun çıkmadıysa sonucun başlığı.
String farkYokSozu(BuildContext context, UnitPrefs u, int onda) {
  if (onda == 0) {
    return context.m(
      'Akşam ve sabah boyun aynı çıktı',
      'Both readings came out the same',
    );
  }
  final f = bagla(ondaYaz(u, -onda).substring(1));
  return context.m(
    'Bu sabah $f kısa çıktı',
    'You read {0} shorter this morning',
    [f],
  );
}

/// Kartın bir durağı. Yalnız sıradaki açılır: sözü ve düğmesi görünür.
class _Durak extends StatelessWidget {
  final String ad;
  final String? vakit;
  final String? soz;
  final bool bitti, sirada;
  final Widget? dugme;
  final VoidCallback? dokun;
  const _Durak({
    required this.ad,
    required this.bitti,
    required this.sirada,
    this.vakit,
    this.soz,
    this.dugme,
    this.dokun,
  });

  /// Saatin alabileceği en çok en: adın en uzun kelimesi bölünmesin.
  double _vakitEni(BuildContext context, double en, TextStyle st) {
    final tp = TextPainter(
      text: TextSpan(text: ad, style: st),
      textDirection: Directionality.of(context),
      textScaler: MediaQuery.textScalerOf(context),
    )..layout();
    final kelime = tp.minIntrinsicWidth;
    tp.dispose();
    return math.min(156, math.max(60, en - kelime - 1));
  }

  @override
  Widget build(BuildContext context) {
    final adYazi = yazi(
      16.5,
      k: sirada ? 720 : 560,
      sat: 1.22,
      renk: bitti && dokun == null ? Renk.sonuk : Renk.kemik,
    );
    final sagdan = Directionality.of(context) == TextDirection.rtl;
    final satir = Container(
      constraints: BoxConstraints(minHeight: dokun == null ? 42 : 46),
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Tik(acik: bitti, boy: 22),
          const SizedBox(width: 12),
          Expanded(
            child: LayoutBuilder(
              builder: (context, k) => Row(
                children: [
                  Expanded(child: Text(context.sayi(ad), style: adYazi)),
                  if (vakit != null) ...[
                    const SizedBox(width: 10),
                    ConstrainedBox(
                      constraints: BoxConstraints(
                        maxWidth: _vakitEni(context, k.maxWidth - 10, adYazi),
                      ),
                      child: Text(
                        vakit!,
                        // Sayı ve birimi her dilde soldan sağa okunur.
                        textDirection: TextDirection.ltr,
                        textAlign: sagdan ? TextAlign.start : TextAlign.end,
                        style: yazi(
                          15,
                          k: 620,
                          sat: 1.2,
                          renk: sirada || bitti ? Renk.kemik : Renk.ikinci,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
          if (bitti && dokun != null) ...[
            const SizedBox(width: 8),
            const Simge(Cizim.kalem, boy: 16, kalin: 2.1, renk: Renk.sonuk),
          ],
        ],
      ),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        dokun == null
            ? satir
            : Basilir(
                dokun: dokun,
                etiket: vakit == null ? ad : '$ad, $vakit',
                gomul: 1,
                child: satir,
              ),
        AnimatedSize(
          duration: Hareket.orta,
          curve: Hareket.agir,
          alignment: Alignment.topCenter,
          child: !sirada
              ? const SizedBox(width: double.infinity)
              : Padding(
                  padding: const EdgeInsetsDirectional.fromSTEB(34, 0, 0, 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (soz != null)
                        Text(context.sayi(soz!), style: ince(15)),
                      if (dugme != null) ...[
                        const SizedBox(height: 12),
                        dugme!,
                      ],
                    ],
                  ),
                ),
        ),
      ],
    );
  }
}

// ── Gök şeridi ─────────────────────────────────────────────────────────

/// Kartın başı: aynı göğün ikindisi, gecesi ve sabahı soldan sağa birbirine
/// akar; üstünde her çentiği bir saat olan yirmi dört saat durur.
class _Serit extends StatelessWidget {
  final IlkGun d;
  final AppProvider p;
  const _Serit(this.d, this.p);

  @override
  Widget build(BuildContext context) {
    final u = p.units;
    final olcek = MediaQuery.textScalerOf(context).scale(10) / 10;
    final onda = d.sonuc ? geceOnda(u, d.aksam!, d.sabah!) : 0;
    final bas = d.sabahAn.subtract(const Duration(hours: 24));
    double yer(DateTime t) =>
        (t.difference(bas).inMinutes / 1440).clamp(0.0, 1.0);

    // Göğün döndüğü yerler gerçek gün batımı ve doğumu; üç hâl de görünsün
    // diye uçlara yapışmaz.
    final (dogus, batis) = Gun.gunIsigi(d.sabahAn);
    double an(double dk) =>
        ((dk - _dk(d.sabahAn)) % 1440) / 1440; // şeritteki yeri
    final aksam = an(batis).clamp(.3, .5);
    final sabah = (an(dogus) < .5 ? 1.0 : an(dogus)).clamp(.8, .88);

    final String soz;
    if (d.sonuc) {
      soz = onda > 0
          ? context.m('dün gece uykunda geri geldi', 'came back in your sleep')
          : farkYokSozu(context, u, onda);
    } else {
      soz = switch (d.kacan) {
        DeneyKacan.aksam => context.m(
          'Dün gece ölçmedin, bu gece yine deneyebilirsin.',
          'You missed last night. Tonight works just as well.',
        ),
        DeneyKacan.sabah => context.m(
          'Bu sabahı kaçırdın. Bu gece yeniden ölç, yarın görürsün.',
          'You missed this morning. Measure again tonight and see it tomorrow.',
        ),
        null => context.m(
          'Yatmadan ve kalkınca ölç, uykunda ne kadar uzadığını gör.',
          'Measure at bedtime and when you wake up to see how much you grow overnight.',
        ),
      };
    }

    Widget gok(String ad) => Image.asset(
      'assets/gokyuzu/gok-$ad.webp',
      fit: BoxFit.cover,
      // Ufkun açık pembesi yazının altında, cetvelin dibinde kalır.
      alignment: const Alignment(0, -.26),
      cacheWidth: 900,
      gaplessPlayback: true,
      excludeFromSemantics: true,
    );
    // [a] ile [b] arasında belirir.
    Widget maske(double a, double b, Widget c) => ShaderMask(
      blendMode: BlendMode.dstIn,
      shaderCallback: (r) => LinearGradient(
        // Yumuşak giriş ve çıkış: iki gök arasında kenar izi kalmaz.
        colors: [
          for (var i = 0; i <= 8; i++)
            Color.fromRGBO(0, 0, 0, yumusak(i / 8, 0, 1)),
        ],
        stops: [for (var i = 0; i <= 8; i++) a + (b - a) * i / 8],
      ).createShader(r),
      child: c,
    );

    return ClipRRect(
      borderRadius: const BorderRadius.vertical(
        top: Radius.circular(Olcu.kartKose),
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: RepaintBoundary(
              child: ShaderMask(
                blendMode: BlendMode.dstIn,
                shaderCallback: (r) => const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0xFF000000),
                    Color(0xFF000000),
                    Color(0x00000000),
                  ],
                  stops: [0, .62, 1],
                ).createShader(r),
                // Kesirli yükseklikte katmanların alt kenarı ince bir çizgi
                // bırakıyordu; içerik solmanın bittiği yerden önce biter.
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 3),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      gok('ikindi'),
                      maske(aksam - .26, aksam + .2, gok('gece')),
                      maske(sabah - .16, 1, gok('sabah')),
                      // Göğün rengi kalır; yazının bindiği açık yerler koyulur.
                      const DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Color(0x0A0A1530),
                              Color(0x4C0A1530),
                              Color(0x600A1530),
                            ],
                            stops: [0, .35, .7],
                          ),
                        ),
                      ),
                      const DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Color(0x000A1530), Color(0x8C0A1530)],
                            stops: [.62, 1],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 17, 18, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (d.sonuc && onda > 0)
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: AlignmentDirectional.centerStart,
                    child: Text(
                      ondaYaz(u, onda),
                      textDirection: TextDirection.ltr,
                      style: dar(54, k: 850, g: 64),
                    ),
                  )
                else
                  Text(
                    d.sonuc
                        ? soz
                        : context.m('İlk 24 saatin', 'Your first 24 hours'),
                    style: baslik(22),
                  ),
                if (!d.sonuc || onda > 0)
                  Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(
                      context.sayi(soz),
                      style: d.sonuc
                          ? yazi(17, k: 640, sat: 1.25)
                          : ince(15, Renk.kemik),
                    ),
                  ),
                const SizedBox(height: 14),
                Semantics(
                  label: d.sonuc
                      ? context.m(
                          'Akşam ${boyInceBirim(u, d.aksam!)}, sabah ${boyInceBirim(u, d.sabah!)}',
                          'Evening {0}, morning {1}',
                          [
                            boyInceBirim(u, d.aksam!),
                            boyInceBirim(u, d.sabah!),
                          ],
                        )
                      : '${_aksamYaz(context, d.aksamAn)}, ${_sabahYaz(context, d.sabahAn)}',
                  child: CustomPaint(
                    size: Size(double.infinity, 54 + 14 * olcek),
                    painter: _GunCetveli(
                      simdi: d.sonuc ? null : yer(Kabuk.saat()),
                      aksam: yer(d.aksamAn),
                      aksamBoy: d.aksam == null ? null : boyInce(u, d.aksam!),
                      sabahBoy: d.sabah == null ? null : boyInce(u, d.sabah!),
                      aksamSaat: saatGoster(_dk(d.aksamAn)),
                      sabahSaat: saatGoster(_dk(d.sabahAn)),
                      simdiYazi: context.m('Şimdi', 'Now'),
                      punto: (13 * olcek).clamp(13, 16),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Yirmi dört saatlik cetvel: her çentik bir saat, iki uzun çentik ölçüm
/// durakları, mor işaret şimdi. Ölçülen boy durağının üstünde yazar.
class _GunCetveli extends CustomPainter {
  final double? simdi;
  final double aksam;
  final String? aksamBoy, sabahBoy;
  final String aksamSaat, sabahSaat, simdiYazi;
  final double punto;
  const _GunCetveli({
    required this.simdi,
    required this.aksam,
    required this.aksamBoy,
    required this.sabahBoy,
    required this.aksamSaat,
    required this.sabahSaat,
    required this.simdiYazi,
    required this.punto,
  });

  @override
  void paint(Canvas c, Size s) {
    const y = 34.0;
    final son = s.width - 2;
    double x(double f) => 2 + (son - 2) * f;
    final gecen = simdi ?? 1;
    void centik(double f, double boy, double en, Color r) => c.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(x(f) - en / 2, y - boy, en, boy),
        const Radius.circular(1),
      ),
      Paint()..color = r,
    );
    c.drawRect(
      Rect.fromLTRB(x(0), y - .8, x(1), y + .8),
      Paint()..color = Renk.kemik.withValues(alpha: .34),
    );
    c.drawRect(
      Rect.fromLTRB(x(0), y - .8, x(gecen), y + .8),
      Paint()..color = Renk.kemik,
    );
    for (var i = 0; i <= 24; i++) {
      final f = i / 24;
      centik(
        f,
        i % 6 == 0 ? 11 : 7,
        1.6,
        Renk.kemik.withValues(alpha: f <= gecen ? 1 : .46),
      );
    }
    centik(aksam, 20, 3, Renk.kemik);
    centik(1, 20, 3, Renk.kemik);

    final saat = yazi(punto, k: 680);
    final alt = y + 6 + punto;
    final a = tuvalYaz(c, aksamSaat, x(aksam), alt, saat, hiza: 1);
    final b = tuvalYaz(c, sabahSaat, s.width, alt, saat, hiza: 2);
    final boy = dar(19);
    if (aksamBoy != null) {
      tuvalYaz(c, aksamBoy!, x(aksam), y - 25, boy, hiza: 1);
    }
    if (sabahBoy != null) tuvalYaz(c, sabahBoy!, s.width, y - 25, boy, hiza: 2);

    if (simdi == null) return;
    c.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTRB(x(gecen) - 2, y - 17, x(gecen) + 2, y + 4),
        const Radius.circular(1.5),
      ),
      Paint()..color = Renk.mor2,
    );
    // Durakların saatine değmiyorsa adı da yazılır.
    final tp = TextPainter(
      text: TextSpan(text: simdiYazi, style: saat),
      textDirection: TextDirection.ltr,
    )..layout();
    final sx = (x(gecen) - tp.width / 2).clamp(0.0, s.width - tp.width);
    if (sx + tp.width + 8 < a.left ||
        (sx > a.right + 8 && sx + tp.width + 8 < b.left)) {
      tuvalYaz(c, simdiYazi, sx, alt, saat);
    }
    tp.dispose();
  }

  @override
  bool shouldRepaint(_GunCetveli e) =>
      e.simdi != simdi ||
      e.aksam != aksam ||
      e.aksamBoy != aksamBoy ||
      e.sabahBoy != sabahBoy ||
      e.aksamSaat != aksamSaat ||
      e.sabahSaat != sabahSaat ||
      e.simdiYazi != simdiYazi ||
      e.punto != punto;
}
