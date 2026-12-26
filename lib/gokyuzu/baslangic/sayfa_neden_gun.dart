import 'package:flutter/material.dart';

import '../../models/reminder.dart';
import '../../models/user_profile.dart';
import '../../utils/exercise_guides.dart';
import '../../utils/localized_data.dart';
import '../../utils/saat.dart';
import '../ekranlar/bildirim_saat.dart' show GunGogu;
import '../ekranlar/hareket_ortak.dart' show HareketKapagi;
import '../parcalar.dart';
import '../tema.dart';
import 'durum.dart';
import 'ortak.dart';
import 'sayfa_neden_simge.dart';

/// "İşte BeTaller'la bir günün": günün üç hareketi, ilk öğünü ve gecesi,
/// gerçek görüntüleriyle. Sayfa açılınca sırayla işaretlenir.
class GunSayfasi extends StatefulWidget {
  final BaslangicDurum d;
  const GunSayfasi(this.d, {super.key});
  @override
  State<GunSayfasi> createState() => _GunSayfasiState();
}

class _GunSayfasiState extends State<GunSayfasi>
    with SingleTickerProviderStateMixin {
  static const _hareketler = [
    'dead_hang_active',
    'downward_dog',
    'upward_salute',
  ];
  static const _is = 5;

  late final _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2600),
  )..addListener(_say);
  final _biten = ValueNotifier<int>(0);
  bool _basladi = false;

  /// Her işin tiki sürenin bu payında oturur.
  void _say() {
    var n = 0;
    while (n < _is && _c.value >= .24 + n * .16 - 1e-6) {
      n++;
    }
    _biten.value = n;
  }

  @override
  void initState() {
    super.initState();
    GunGogu.yukle();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_basladi) return;
    _basladi = true;
    MediaQuery.disableAnimationsOf(context) ? _c.value = 1 : _c.forward();
  }

  @override
  void dispose() {
    _c.dispose();
    _biten.dispose();
    super.dispose();
  }

  String _doz(String id) {
    final r = newMoveRow(id, moveTextKeyForName(widget.d.l.localeName));
    return r != null && r.length > 2 ? r[2] : kNewMoveText[id]!['en']![2];
  }

  Widget _tik(int i) => ValueListenableBuilder<int>(
    valueListenable: _biten,
    builder: (_, n, _) => Tik(acik: n > i),
  );

  @override
  Widget build(BuildContext context) {
    final d = widget.d, l = d.l;
    final uyku = remindersForProfile(
      bedtime: d.yatis,
      workoutTime: d.antrenmanSaati,
      mealTimes: d.ogunler,
    ).firstWhere((r) => r.category == 'sleep');
    return SoruSayfasi(
      baslik_: l.obDayTitle,
      alt: l.obDayBody,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  context.sayi(l.obTriedCardTitle),
                  style: yazi(16.5, k: 680, sat: 1.25),
                ),
              ),
              const SizedBox(width: 12),
              ValueListenableBuilder<int>(
                valueListenable: _biten,
                builder: (_, n, _) => Text(
                  context.sayi('$n/$_is'),
                  textDirection: TextDirection.ltr,
                  style: dar(24, g: 74),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final (i, id) in _hareketler.indexed) ...[
                if (i > 0) const SizedBox(width: 10),
                Expanded(
                  child: _Kapak(
                    id: id,
                    ad: localizedRoutine(l, id)['title']!,
                    doz: _doz(id),
                    tik: _tik(i),
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 18),
          // Protein sayısı sonucun parçası; burada yalnız hedefin adı yazar.
          _Serit(
            ad: l.obTriedItem2,
            alt: l.obDayProteinSub,
            tik: _tik(3),
            zemin: Image.asset(
              'assets/gokyuzu/ufuk-sahan.webp',
              fit: BoxFit.cover,
              alignment: const Alignment(0, .1),
              cacheWidth: 1000,
              excludeFromSemantics: true,
            ),
          ),
          const SizedBox(height: 10),
          // Kişinin verdiği yatış yazılır; önerilen saat sonuçtan önce
          // gösterilmez.
          _Serit(
            ad: d.yatisBilinmiyor
                ? l.obTriedItem3
                : l.obDaySleep(uyku.timeLabel),
            alt: l.obDaySleepSub,
            tik: _tik(4),
            cetvel: true,
            zemin: CustomPaint(
              painter: _GeceBoya(
                bildirim: d.yatisBilinmiyor
                    ? null
                    : uyku.hour * 60 + uyku.minute,
                yatis: d.yatisBilinmiyor ? null : _dk(d.yatis),
              ),
            ),
          ),
          const SizedBox(height: 20),
          _Ozellikler([
            ('exercises', l.obTriedFeatVideo),
            ('forget', l.obTriedFeatReminders),
            ('motivation', l.obTriedFeatStreaks),
          ]),
          const SizedBox(height: 10),
        ],
      ),
    );
  }

  static int _dk(String s) {
    final (a, b) = UserProfile.parseTime(s) ?? (23, 0);
    return a * 60 + b;
  }
}

/// Hareketin kapağı, üstünde tiki, altında adı ve ne kadar yapılacağı.
class _Kapak extends StatelessWidget {
  final String id, ad, doz;
  final Widget tik;
  const _Kapak({
    required this.id,
    required this.ad,
    required this.doz,
    required this.tik,
  });

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: AspectRatio(
          aspectRatio: kisaEkran(context) ? .84 : .74,
          child: Stack(
            fit: StackFit.expand,
            children: [
              HareketKapagi(id),
              const DecoratedBox(
                decoration: BoxDecoration(color: Color(0x240F131A)),
              ),
              PositionedDirectional(top: 8, end: 8, child: tik),
            ],
          ),
        ),
      ),
      const SizedBox(height: 8),
      // Üç dar sütun: büyük yazıda uzun hareket adı bölünmesin.
      MediaQuery.withClampedTextScaling(
        maxScaleFactor: 1.08,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            LayoutBuilder(
              builder: (context, k) {
                TextStyle stil(double p) => yazi(p, k: 640, sat: 1.2);
                return Text(
                  context.sayi(ad),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: stil(
                    siganPunto(
                      context,
                      [ad],
                      en: k.maxWidth,
                      buyuk: 14.5,
                      stil: stil,
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 1),
            Text(context.sayi(doz), style: ince(13.5)),
          ],
        ),
      ),
    ],
  );
}

/// Boydan boya görüntülü iş: solunda adı, sağında tiki.
class _Serit extends StatelessWidget {
  final String ad, alt;
  final Widget tik, zemin;

  /// Altında saat cetveli var; yazı ona yer bırakır.
  final bool cetvel;
  const _Serit({
    required this.ad,
    required this.alt,
    required this.tik,
    required this.zemin,
    this.cetvel = false,
  });

  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: BorderRadius.circular(18),
    child: Stack(
      children: [
        Positioned.fill(child: zemin),
        if (!cetvel)
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: AlignmentDirectional.centerStart.resolve(
                    Directionality.of(context),
                  ),
                  end: AlignmentDirectional.centerEnd.resolve(
                    Directionality.of(context),
                  ),
                  colors: const [
                    Color(0xF20F131A),
                    Color(0xB80F131A),
                    Color(0x1F0F131A),
                  ],
                  stops: const [0, .46, 1],
                ),
              ),
            ),
          ),
        Container(
          constraints: const BoxConstraints(minHeight: 88),
          padding: EdgeInsetsDirectional.fromSTEB(16, 14, 14, cetvel ? 46 : 14),
          child: Row(
            crossAxisAlignment: cetvel
                ? CrossAxisAlignment.start
                : CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(context.sayi(ad), style: baslik(20)),
                    const SizedBox(height: 3),
                    Text(
                      context.sayi(alt),
                      style: yazi(
                        14.5,
                        k: 500,
                        renk: const Color(0xFFE3DCCF),
                        sat: 1.28,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              tik,
            ],
          ),
        ),
      ],
    ),
  );
}

/// Akşam altıdan sabah dokuza gök; altında saatler. Mor çizgi uyku
/// bildiriminin, kemik çizgi yatışın saati.
class _GeceBoya extends CustomPainter {
  final int? bildirim, yatis;
  _GeceBoya({this.bildirim, this.yatis}) : super(repaint: GunGogu.degisti);
  static const _bas = 18 * 60, _son = 33 * 60;
  final _g = GunGogu.gun();

  @override
  void paint(Canvas c, Size z) {
    double x(num dk) => (dk - _bas) / (_son - _bas) * z.width;
    final im = GunGogu.resim;
    if (im == null) {
      for (var d = _bas; d < _son; d += 30) {
        c.drawRect(
          Rect.fromLTRB(x(d), 0, x(d + 30) + .6, z.height),
          Paint()..color = GunGogu.renk(d + 15, _g),
        );
      }
    } else {
      final w = im.width.toDouble(), h = im.height.toDouble();
      final p = Paint()..filterQuality = FilterQuality.medium;
      final orta = x(1440);
      c
        ..drawImageRect(
          im,
          Rect.fromLTRB(_bas / 1440 * w, 0, w, h),
          Rect.fromLTRB(0, 0, orta + .5, z.height),
          p,
        )
        ..drawImageRect(
          im,
          Rect.fromLTRB(0, 0, (_son - 1440) / 1440 * w, h),
          Rect.fromLTRB(orta, 0, z.width, z.height),
          p,
        );
    }
    c.drawRect(
      Offset.zero & z,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0x590F131A), Color(0x260F131A), Color(0xB80F131A)],
          stops: [0, .5, 1],
        ).createShader(Offset.zero & z),
    );
    final p = Paint();
    final alt = z.height - 20;
    double px(int dk) => x(dk < _bas ? dk + 1440 : dk);
    final isaret = [
      if (yatis case final y?) (px(y), saatGoster(y), Renk.kemik),
      if (bildirim case final b?) (px(b), saatGoster(b), Renk.mor2),
    ];
    for (var d = _bas; d <= _son; d += 60) {
      final uzun = d % 180 == 0;
      p.color = Renk.kemik.withValues(alpha: uzun ? .8 : .4);
      final h = uzun ? 11.0 : 6.0;
      c.drawRect(Rect.fromLTWH(x(d) - .75, alt - h, 1.5, h), p);
      if (!uzun || d == _bas || d == _son) continue;
      if (isaret.any((m) => (m.$1 - x(d)).abs() < 34)) continue;
      _yaz(c, saatBasi(d % 1440 ~/ 60), x(d), alt + 4, .75, 560);
    }
    for (final (mx, _, renk) in isaret) {
      if (mx < 0 || mx > z.width) continue;
      c.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTRB(mx - 2, alt - 19, mx + 2, alt),
          const Radius.circular(2),
        ),
        p..color = renk,
      );
    }
    // Yatışla bildirim bir saat ara; ikisi yan yana sığmazsa yatış yazılır.
    if (isaret.isNotEmpty) {
      final (mx, s, _) = isaret.first;
      if (mx >= 0 && mx <= z.width) {
        _yaz(c, s, mx.clamp(26.0, z.width - 26), alt + 4, 1, 700);
      }
    }
  }

  static void _yaz(Canvas c, String s, double x, double y, double g, double k) {
    final t = TextPainter(
      text: TextSpan(
        text: s,
        style: yazi(
          12.5,
          k: k,
          renk: Renk.kemik.withValues(alpha: g),
          sat: 1,
        ),
      ),
      textDirection: yaziYonu(s),
    )..layout();
    t.paint(c, Offset(x - t.width / 2, y));
    t.dispose();
  }

  @override
  bool shouldRepaint(_GeceBoya e) => e.bildirim != bildirim || e.yatis != yatis;
}

/// Uygulamada hep bulunan üç şey, tek sırada.
class _Ozellikler extends StatelessWidget {
  final List<(String, String)> l;
  const _Ozellikler(this.l);
  @override
  Widget build(BuildContext context) => Column(
    children: [
      for (final (i, (id, ad)) in l.indexed) ...[
        if (i > 0)
          const SizedBox(
            height: 1,
            width: double.infinity,
            child: ColoredBox(color: Color(0x1FF1EADD)),
          ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 11),
          child: Row(
            children: [
              nedenSimgesi(id, renk: Renk.ikinci, boy: 21),
              const SizedBox(width: 14),
              Expanded(
                child: Text(
                  context.sayi(ad),
                  style: yazi(15.5, k: 580, sat: 1.25),
                ),
              ),
            ],
          ),
        ),
      ],
    ],
  );
}
