import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:intl/intl.dart' show DateFormat;

import '../../utils/haptics.dart';
import '../../utils/height_reference.dart';
import '../../utils/saat.dart';
import '../ekranlar/olc_direk.dart';
import '../logo.dart';
import '../parcalar.dart';
import '../tema.dart';
import 'durum.dart';
import 'gok.dart';
import 'ortak.dart';
import 'sayfa_giris_gercekler.dart';

/// Açılış, gerçekler, cinsiyet, ad, doğum tarihi (ve gizli bütçe sayfası).
Widget girisSayfasi(Soru s, BaslangicDurum d) => switch (s) {
  Soru.painHook => GerceklerSayfasi(d),
  Soru.budget => ButceSayfasi(d),
  Soru.gender => _Cinsiyet(d),
  Soru.name => _Ad(d),
  Soru.birthDate => _Dogum(d),
  _ => _Acilis(d),
};

// ─────────────────────────────────────────────────────────────────────────
// Açılış
// ─────────────────────────────────────────────────────────────────────────

/// Bugün ekranının baş sahnesi, rakamın yerinde uygulamanın adı. Altında
/// yapılacak üç adım.
class _Acilis extends StatelessWidget {
  final BaslangicDurum d;
  const _Acilis(this.d);

  @override
  Widget build(BuildContext context) {
    final l = d.l;
    final y = GokYeri.icin(context);
    final s = y.s;
    final kisa = kisaEkran(context);
    // Kısa ekranda sahne biraz yukarı alınır, üç adım ekrana sığar.
    final ust = y.ust - (kisa ? 26 * s : 0);
    final adimlar = [
      (l.journeyStep1Title, l.journeyStep1Desc),
      (l.journeyStep2Title, l.journeyStep2Desc),
      (l.journeyStep3Title, l.journeyStep3Desc),
    ];
    final biten = d.p.journeyProgress;
    return SingleChildScrollView(
      child: Stack(
        children: [
          Positioned(
            left: 0,
            right: 0,
            top: 0,
            child: _Sahne(y: y, ust: ust),
          ),
          // Sahnenin altı düz zemin: arkadaki gök burada görünmesin.
          Positioned(
            left: 0,
            right: 0,
            top: ust + 419 * s,
            bottom: 0,
            child: const ColoredBox(color: Renk.zemin),
          ),
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: Olcu.enGenis),
              child: Padding(
                padding: EdgeInsets.fromLTRB(
                  Olcu.kenar,
                  ust + (kisa ? 318 : 336) * s,
                  Olcu.kenar,
                  56 +
                      math.max(16, MediaQuery.paddingOf(context).bottom + 8) +
                      10,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Semantics(
                      header: true,
                      child: Text(
                        context.sayi(l.journeyIntroTitle),
                        style: baslik(kisa ? 29 : 34),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      context.sayi(l.journeyIntroSubtitle),
                      style: yazi(
                        kisa ? 15 : 16,
                        k: 500,
                        renk: const Color(0xFFE3DCCF),
                        sat: 1.35,
                      ),
                    ),
                    SizedBox(height: kisa ? 8 : 16),
                    for (final (i, a) in adimlar.indexed) ...[
                      if (i > 0)
                        const SizedBox(
                          height: 1,
                          width: double.infinity,
                          child: ColoredBox(color: Color(0x1FF1EADD)),
                        ),
                      _Adim(
                        no: i + 1,
                        ad: a.$1,
                        metin: a.$2,
                        bitti: i < biten,
                        simdi: i == biten,
                        etiket: i < biten
                            ? cumle(context, l.journeyDone)
                            : i == biten
                            ? cumle(context, l.journeyNow)
                            : null,
                        sik: kisa,
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Göğün önünde ad, onun önünde bara asılan kişi. Gök ekranın arkasında
/// durur; sayfa kayınca kişi ve ad onun üstünden geçer.
class _Sahne extends StatefulWidget {
  final GokYeri y;
  final double ust;
  const _Sahne({required this.y, required this.ust});
  @override
  State<_Sahne> createState() => _SahneState();
}

class _SahneState extends State<_Sahne> with SingleTickerProviderStateMixin {
  late final _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1300),
  );
  late final _ad = CurvedAnimation(
    parent: _c,
    curve: const Interval(.12, 1, curve: Hareket.agir),
  );
  // Ad yerine otururken B'nin oku boyunu aşar.
  late final _ok = CurvedAnimation(
    parent: _c,
    curve: const Interval(.42, 1, curve: Curves.easeInOutCubic),
  );
  late final _kisi = CurvedAnimation(
    parent: _c,
    curve: const Interval(0, .8, curve: Hareket.agir),
  );
  bool _basladi = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_basladi) return;
    _basladi = true;
    if (MediaQuery.disableAnimationsOf(context)) {
      _c.value = 1;
      return;
    }
    // Gök ile kişi açılmadan sahne kalkmaz; bir aksilikte ad yine gelir.
    _bekle = Timer(const Duration(milliseconds: 1500), _kalk);
    unawaited(
      Future.wait([
        precacheImage(gokResmi(context, 0), context),
        precacheImage(_kisiResmi(context), context),
      ]).then((_) => _kalk()),
    );
  }

  Timer? _bekle;

  void _kalk() {
    _bekle?.cancel();
    if (!mounted || _c.isAnimating || _c.isCompleted) return;
    _c.forward();
  }

  ImageProvider _kisiResmi(BuildContext c) => ResizeImage(
    const AssetImage('assets/gokyuzu/kisi-sabah.webp'),
    width: math.min(
      (widget.y.en * MediaQuery.devicePixelRatioOf(c)).round(),
      1300,
    ),
  );

  @override
  void dispose() {
    _bekle?.cancel();
    _ad.dispose();
    _ok.dispose();
    _kisi.dispose();
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final y = widget.y, s = y.s, ust = widget.ust;
    return SizedBox(
      height: ust + 420 * s,
      child: ClipRect(
        child: AnimatedBuilder(
          animation: _c,
          builder: (context, _) => Stack(
            children: [
              Positioned(
                left: y.sol + 43 * s,
                width: 349 * s,
                top: ust + 133 * s + 70 * s * (1 - _ad.value),
                child: Opacity(
                  opacity: _ad.value,
                  child: YaziliLogo(ok: _ok.value),
                ),
              ),
              Positioned(
                left: y.sol,
                top: ust + 22 * s * (1 - _kisi.value),
                width: y.en,
                child: Image(
                  image: _kisiResmi(context),
                  frameBuilder: belir,
                  fit: BoxFit.fitWidth,
                  gaplessPlayback: true,
                  excludeFromSemantics: true,
                ),
              ),
              Positioned(
                left: 0,
                right: 0,
                top: ust + 236 * s,
                bottom: 0,
                child: const DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Color(0x000F131A),
                        Color(0xB80F131A),
                        Color(0xF20F131A),
                        Renk.zemin,
                      ],
                      stops: [0, .46, .7, .9],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Adim extends StatelessWidget {
  final int no;
  final String ad, metin;
  final bool bitti, simdi, sik;
  final String? etiket;
  const _Adim({
    required this.no,
    required this.ad,
    required this.metin,
    required this.bitti,
    required this.simdi,
    required this.sik,
    this.etiket,
  });

  @override
  Widget build(BuildContext context) {
    final parlak = simdi || bitti;
    return MergeSemantics(
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: sik ? 6 : 12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 42,
              child: Text(
                '$no',
                textScaler: TextScaler.noScaling,
                style: dar(
                  sik ? 38 : 44,
                  renk: parlak ? Renk.kemik : const Color(0xFF6A7280),
                  sat: .95,
                ),
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          context.sayi(ad),
                          style: yazi(17, k: 700, sat: 1.25),
                        ),
                      ),
                      if (etiket != null)
                        Text(
                          context.sayi(etiket!),
                          style: yazi(15, k: 650, renk: Renk.lila, sat: 1.25),
                        ),
                    ],
                  ),
                  const SizedBox(height: 1),
                  Text(context.sayi(metin), style: ince(sik ? 14 : 14.5)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────
// Cinsiyet
// ─────────────────────────────────────────────────────────────────────────

/// İki yüzey, ikisinde de aynı ölçekte direk: 10 yaşından 20 yaşına ortanca
/// boylar (CDC). Kızlarda çentikler erken, erkeklerde geç sıklaşır.
class _Cinsiyet extends StatelessWidget {
  final BaslangicDurum d;
  const _Cinsiyet(this.d);

  @override
  Widget build(BuildContext context) {
    final l = d.l;
    final kisa = kisaEkran(context);
    final yuk = (MediaQuery.sizeOf(context).height * .44).clamp(236.0, 400.0);
    Widget yuzey(String id, String ad) => Expanded(
      child: _CinsYuzu(
        ad: ad,
        erkek: id == 'male',
        eksen: l.ageLabel,
        secili: d.cins == id,
        yuk: yuk,
        dokun: () => d.cinsSec(id),
      ),
    );
    return SoruSayfasi(
      baslik_: l.selectYourGender,
      alt: l.obGenderSub,
      child: Column(
        children: [
          Row(
            children: [
              yuzey('male', l.male),
              const SizedBox(width: 12),
              yuzey('female', l.female),
            ],
          ),
          SizedBox(height: kisa ? 9 : 12),
          SecenekSatiri(
            ad: l.other,
            secili: d.cins == 'other',
            dokun: () => d.cinsSec('other'),
          ),
        ],
      ),
    );
  }
}

class _CinsYuzu extends StatelessWidget {
  final String ad;

  /// Sayıların ne olduğu: "yaş".
  final String eksen;
  final bool erkek, secili;
  final double yuk;
  final VoidCallback dokun;
  const _CinsYuzu({
    required this.ad,
    required this.eksen,
    required this.erkek,
    required this.secili,
    required this.yuk,
    required this.dokun,
  });

  @override
  Widget build(BuildContext context) => Basilir(
    etiket: ad,
    secili: secili,
    titre: false,
    dokun: () {
      Haptics.select();
      dokun();
    },
    child: TweenAnimationBuilder<double>(
      tween: Tween(end: secili ? 1 : 0),
      duration: MediaQuery.disableAnimationsOf(context)
          ? Duration.zero
          : const Duration(milliseconds: 300),
      curve: Hareket.agir,
      builder: (_, v, _) => CustomPaint(
        painter: YuzeyBoya(
          renkler: [
            Color.lerp(const Color(0xFF2A3240), const Color(0xFFFBF6EC), v)!,
            Color.lerp(const Color(0xFF1E252F), const Color(0xFFE4DAC7), v)!,
          ],
          duraklar: null,
          kose: Olcu.kartKose,
          isik: .16 + .74 * v,
          golge: .34,
          altKoyu: .2,
        ),
        child: SizedBox(
          height: yuk,
          child: ExcludeSemantics(
            child: Stack(
              children: [
                Positioned.fill(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(Olcu.kartKose),
                    child: CustomPaint(
                      painter: _BuyumeBoya(
                        erkek: erkek,
                        eksen: eksen,
                        yazi_: Color.lerp(Renk.kemik, Renk.murekkep, v)!,
                        rtl: Directionality.of(context) == TextDirection.rtl,
                      ),
                    ),
                  ),
                ),
                PositionedDirectional(
                  start: 16,
                  top: 15,
                  end: 50,
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: AlignmentDirectional.topStart,
                    child: Text(
                      context.sayi(ad),
                      textScaler: TextScaler.noScaling,
                      style: dar(
                        32,
                        g: 72,
                        renk: Color.lerp(Renk.kemik, Renk.murekkep, v)!,
                        sat: 1.05,
                      ),
                    ),
                  ),
                ),
                PositionedDirectional(
                  end: 14,
                  top: 17,
                  child: Tik(acik: secili),
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}

class _BuyumeBoya extends CustomPainter {
  final bool erkek, rtl;
  final String eksen;
  final Color yazi_;
  _BuyumeBoya({
    required this.erkek,
    required this.eksen,
    required this.yazi_,
    required this.rtl,
  }) : super(repaint: DirekResim.degisti);

  /// Yüzeyin dibi ve iki yüzeyde ortak tepe, cm.
  static const _dip = 128.0, _tepe = 180.0;

  @override
  void paint(Canvas c, Size z) {
    const ustPay = 72.0;
    final cm = (z.height - ustPay) / (_tepe - _dip);
    double y(double v) => z.height - (v - _dip) * cm;
    double boy(int yas) => HeightReference.lms(yas * 12.0, erkek).m;

    final yetiskin = boy(20);
    const en = 40.0;
    final sag = rtl ? 24 + en : z.width - 24;
    final r = Rect.fromLTRB(sag - en, y(yetiskin), sag, z.height + 4);
    direkGolgesi(c, r, g: .4);
    direkCiz(c, r, ustDeger: yetiskin, cm: cm, bant: 5);

    // Her yaşın çentiği; sığan yaşların sayısı yazılır.
    final yon = rtl ? 1.0 : -1.0;
    final kok = rtl ? r.right + 7 : r.left - 7;
    final p = Paint();
    metinCiz(
      c,
      eksen,
      kok + yon * 27,
      r.top - 15,
      yazi(14.5, k: 560, renk: yazi_.withValues(alpha: .72), sat: 1),
      yan: rtl ? 0 : 1,
    );
    var son = double.infinity;
    for (var a = 10; a <= 20; a++) {
      final cy = y(boy(a));
      final yazili = son - cy >= 21;
      final h = yazili ? 20.0 : 11.0;
      p.color = yazi_.withValues(alpha: yazili ? .95 : .5);
      c.drawRect(
        Rect.fromLTRB(
          math.min(kok, kok + yon * h),
          cy - .9,
          math.max(kok, kok + yon * h),
          cy + .9,
        ),
        p,
      );
      if (yazili) {
        metinCiz(
          c,
          '$a',
          kok + yon * 27,
          cy + 5.5,
          yazi(16, k: 650, renk: yazi_, sat: 1),
          yan: rtl ? 0 : 1,
        );
        son = cy;
      }
    }
  }

  @override
  bool shouldRepaint(_BuyumeBoya e) =>
      e.erkek != erkek || e.eksen != eksen || e.yazi_ != yazi_ || e.rtl != rtl;
}

// ─────────────────────────────────────────────────────────────────────────
// Ad
// ─────────────────────────────────────────────────────────────────────────

class _Ad extends StatefulWidget {
  final BaslangicDurum d;
  const _Ad(this.d);
  @override
  State<_Ad> createState() => _AdState();
}

class _AdState extends State<_Ad> with WidgetsBindingObserver {
  /// Yazarken kilit ekranı bildirime iner: ad klavyenin üstünde canlı görünür.
  bool _klavye = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeMetrics() {
    final v = View.of(context);
    final acik = v.viewInsets.bottom / v.devicePixelRatio > 120;
    if (acik != _klavye) setState(() => _klavye = acik);
  }

  @override
  Widget build(BuildContext context) {
    final d = widget.d;
    final l = d.l;
    final kisa = kisaEkran(context);
    return SoruSayfasi(
      baslik_: l.obNameTitle,
      alt: l.obNameSubtitle,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            controller: d.adDenetci,
            onChanged: (_) => d.adDegisti(),
            onSubmitted: (_) => d.ileri(),
            maxLength: 24,
            textCapitalization: TextCapitalization.words,
            textInputAction: TextInputAction.next,
            autocorrect: false,
            enableSuggestions: false,
            autofillHints: const [AutofillHints.givenName],
            keyboardAppearance: Brightness.dark,
            cursorWidth: 3,
            style: dar(kisa ? 42 : 50, g: 72, sat: 1.15),
            decoration: InputDecoration(
              hintText: l.obNameHint,
              hintStyle: dar(
                kisa ? 42 : 50,
                g: 72,
                renk: const Color(0x73F1EADD),
                sat: 1.15,
              ),
              counterText: '',
              isDense: true,
              contentPadding: const EdgeInsets.symmetric(vertical: 8),
              enabledBorder: const UnderlineInputBorder(
                borderSide: BorderSide(color: Color(0x80F1EADD), width: 2),
              ),
              focusedBorder: const UnderlineInputBorder(
                borderSide: BorderSide(color: Renk.mor2, width: 3),
              ),
            ),
          ),
          SizedBox(
            height: _klavye
                ? 14
                : kisa
                ? 24
                : 34,
          ),
          if (!_klavye) ...[
            Text(
              context.sayi(l.obNamePreviewLabel),
              style: yazi(16, k: 600, sat: 1.3),
            ),
            const SizedBox(height: 12),
          ],
          _Kilit(
            dar_: _klavye,
            saat: saatteSaat(context, (d.antrenmanDk + 1410) % 1440),
            child: BildirimKagidi(
              baslik_: d.ad.isEmpty ? l.obNameNotifAnon : l.obNameNotif(d.ad),
              metin: l.obNameNotifBody,
              zaman: l.obNotifNow,
            ),
          ),
        ],
      ),
    );
  }
}

/// Saatin telefondaki yazılışı.
String saatteSaat(BuildContext c, int dk) => saatGoster(dk);

/// Telefonun kilit ekranı: gök, antrenman hatırlatmasının geleceği saat ve
/// altına düşen bildirim.
class _Kilit extends StatelessWidget {
  final String saat;
  final Widget child;

  /// true: saat kalkar, yalnız bildirim kalır.
  final bool dar_;
  const _Kilit({required this.saat, required this.child, this.dar_ = false});

  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: BorderRadius.circular(Olcu.kartKose),
    child: Stack(
      children: [
        Positioned.fill(
          child: Image.asset(
            'assets/gokyuzu/levha-ikindi.webp',
            fit: BoxFit.cover,
            alignment: const Alignment(0, .1),
            cacheWidth: 1000,
            excludeFromSemantics: true,
          ),
        ),
        AnimatedSize(
          duration: MediaQuery.disableAnimationsOf(context)
              ? Duration.zero
              : const Duration(milliseconds: 260),
          curve: Curves.easeOutCubic,
          alignment: Alignment.bottomCenter,
          child: Padding(
            padding: dar_
                ? EdgeInsets.zero
                : EdgeInsets.fromLTRB(12, kisaEkran(context) ? 18 : 34, 12, 14),
            child: Column(
              children: [
                if (!dar_) ...[
                  ExcludeSemantics(
                    child: Text(
                      context.sayi(saat),
                      textScaler: TextScaler.noScaling,
                      style: dar(64, k: 700, g: 78, sat: 1),
                    ),
                  ),
                  SizedBox(height: kisaEkran(context) ? 16 : 52),
                ],
                child,
              ],
            ),
          ),
        ),
      ],
    ),
  );
}

// ─────────────────────────────────────────────────────────────────────────
// Doğum tarihi
// ─────────────────────────────────────────────────────────────────────────

class _Dogum extends StatefulWidget {
  final BaslangicDurum d;
  const _Dogum(this.d);
  @override
  State<_Dogum> createState() => _DogumState();
}

class _DogumState extends State<_Dogum> {
  final _enEski = DateTime.now().year - kEnBuyukYas;
  late final _ay = FixedExtentScrollController(
    initialItem: widget.d.dogum.month - 1,
  );
  late final _yil = FixedExtentScrollController(
    initialItem: widget.d.dogum.year - _enEski,
  );
  bool _dokundu = false;

  @override
  void dispose() {
    _ay.dispose();
    _yil.dispose();
    super.dispose();
  }

  void _sec({int? yil, int? ay}) {
    _dokundu = true;
    final d = widget.d;
    d.dogumSec(yil ?? d.dogum.year, ay ?? d.dogum.month);
  }

  @override
  Widget build(BuildContext context) {
    final d = widget.d, l = d.l, yas = d.yas;
    final kisa = kisaEkran(context);
    final dil = Localizations.localeOf(context).toString();
    final aylar = DateFormat('LLLL', dil);
    final cumlesi = l.obAgeLine(yas);
    final i = cumlesi.indexOf('$yas');
    final kucuk = yazi(kisa ? 20 : 22, k: 650, sat: 1.2);
    return SoruSayfasi(
      baslik_: l.whenWereYouBorn,
      alt: l.obBirthSub,
      ara: kisa ? 8 : 14,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Semantics(
            liveRegion: _dokundu,
            label: cumlesi,
            child: ExcludeSemantics(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: AlignmentDirectional.centerStart,
                child: Text.rich(
                  TextSpan(
                    children: [
                      if (i > 0)
                        TextSpan(text: cumlesi.substring(0, i), style: kucuk),
                      TextSpan(
                        text: '$yas',
                        style: dar(kisa ? 92 : 124, k: 850, g: 64, sat: .95),
                      ),
                      TextSpan(
                        text: cumlesi.substring(i < 0 ? 0 : i + '$yas'.length),
                        style: kucuk,
                      ),
                    ],
                  ),
                  textScaler: TextScaler.noScaling,
                  maxLines: 1,
                ),
              ),
            ),
          ),
          SizedBox(height: kisa ? 4 : 10),
          CarkYuvasi(
            yuk: Cark.satir * (kisa ? 4.2 : 4.4),
            carklar: [
              Expanded(
                flex: 3,
                child: Cark(
                  key: const ValueKey('dogum-ay'),
                  denetci: _ay,
                  adet: 12,
                  secili: d.dogum.month - 1,
                  yaz: (a) => aylar.format(DateTime(2024, a + 1)),
                  sec: (a) => _sec(ay: a + 1),
                ),
              ),
              Expanded(
                flex: 2,
                child: Cark(
                  key: const ValueKey('dogum-yil'),
                  denetci: _yil,
                  adet: kEnBuyukYas - kEnKucukYas + 1,
                  secili: d.dogum.year - _enEski,
                  yaz: (y) => '${_enEski + y}',
                  sec: (y) => _sec(yil: _enEski + y),
                ),
              ),
            ],
          ),
          Karsilik(
            yas <= 17
                ? l.obAgeReplyGrowing
                : yas <= 21
                ? l.obAgeReplyLate
                : l.obAgeReplyAdult,
          ),
        ],
      ),
    );
  }
}
