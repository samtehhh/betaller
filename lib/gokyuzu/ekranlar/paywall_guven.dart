import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../l10n/app_localizations.dart';
import '../../providers/app_provider.dart';
import '../depo.dart';
import '../eylem.dart';
import '../gun.dart';
import '../parcalar.dart';
import '../puan.dart';
import '../tema.dart';
import 'paywall_sahne.dart';

// Pro sayfasının güven parçaları: deneme bitmeden haber, mağazadaki gerçek
// yorumlar, anne babaya söz.

// ─────────────────────────────────────────────────────────────────────────
// Deneme bitmeden haber
// ─────────────────────────────────────────────────────────────────────────

/// Cetveldeki haber gününü gösteren aşağı bakan uç; [uc] ucun değdiği nokta.
void haberUcu(Canvas c, Offset uc, double v) => c.drawPath(
  Path()
    ..moveTo(uc.dx, uc.dy)
    ..lineTo(uc.dx - 5.5, uc.dy - 8)
    ..lineTo(uc.dx + 5.5, uc.dy - 8)
    ..close(),
  Paint()..color = Renk.lila.withValues(alpha: v.clamp(0.0, 1.0)),
);

class _UcBoya extends CustomPainter {
  const _UcBoya();
  @override
  void paint(Canvas c, Size s) => haberUcu(c, Offset(s.width / 2, s.height), 1);
  @override
  bool shouldRepaint(_UcBoya e) => false;
}

/// Cetvelin altındaki anahtar. [v] haberin ne kadar açık durduğu (0..1);
/// cetveldeki işaretle birlikte yürür.
class HaberSatiri extends StatefulWidget {
  final DateTime gun;
  final double v;
  const HaberSatiri(this.gun, {super.key, required this.v});
  @override
  State<HaberSatiri> createState() => _HaberSatiriState();
}

class _HaberSatiriState extends State<HaberSatiri> {
  bool _soruluyor = false;

  Future<void> _degis(bool ac) async {
    if (_soruluyor) return;
    final once = Depo.i.denemeHaberi;
    Depo.i.denemeHaberiYaz(ac);
    if (!ac) return;
    _soruluyor = true;
    final izin = await denemeHaberiIzni(
      context.read<AppProvider>(),
      AppLocalizations.of(context)!,
    );
    _soruluyor = false;
    if (izin) return;
    Depo.i.denemeHaberiYaz(once);
    if (!mounted) return;
    haberVer(
      context,
      context.m(
        'Bildirim izni kapalı, haber gönderemeyiz. Telefon ayarlarından açabilirsin.',
        'Notifications are off, so we can\'t remind you. You can allow them in your phone settings.',
      ),
      alt: 116,
    );
  }

  @override
  Widget build(BuildContext context) {
    final ad = context.m(
      'Deneme bitmeden bana haber ver',
      'Remind me before the trial ends',
    );
    final acik = denemeHaberiAcik;
    final g = gunAy(context, widget.gun);
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      excludeFromSemantics: true,
      onTap: () => _degis(!acik),
      child: Container(
        constraints: const BoxConstraints(minHeight: 58),
        padding: const EdgeInsets.only(top: 12),
        child: Row(
          children: [
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ExcludeSemantics(
                    child: Text(
                      context.sayi(ad),
                      style: yazi(16, k: 620, sat: 1.25),
                    ),
                  ),
                  ClipRect(
                    child: Align(
                      alignment: AlignmentDirectional.topStart,
                      heightFactor: widget.v,
                      child: Opacity(
                        opacity: widget.v,
                        child: Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // İlk satırın ortasında.
                              Padding(
                                padding: EdgeInsets.only(
                                  top:
                                      MediaQuery.textScalerOf(
                                            context,
                                          ).scale(14.5) *
                                          .675 -
                                      4,
                                ),
                                child: const CustomPaint(
                                  size: Size(11, 8),
                                  painter: _UcBoya(),
                                ),
                              ),
                              const SizedBox(width: 7),
                              Expanded(
                                child: Text(
                                  context.m(
                                    '$g, haber veririz',
                                    '{0}, we\'ll let you know',
                                    [g],
                                  ),
                                  style: ince(14.5),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            Anahtar(acik: acik, etiket: ad, degis: _degis),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────
// Mağazadaki yorumlar
// ─────────────────────────────────────────────────────────────────────────

/// App Store'daki yorumlar yazıldığı gibi durur: yazım hatası düzeltilmez,
/// kısaltılmaz. (yorum, çevirisi, ay, ayın çevirisi)
const kYorumlar = [
  (
    'boy konusunda cok özgüvensizdim bu uygulama sayesinde bambaska biri oldum tesekkür ederim',
    'i had no confidence about my height, thanks to this app i became a completely different person, thank you',
    'Eylül 2026',
    'September 2026',
  ),
  (
    'Verilen plana harfiyen uyduğunuzda değişimi kesinlikle göreceksiniz',
    'When you follow the plan to the letter you will definitely see the change',
    'Mayıs 2026',
    'May 2026',
  ),
  (
    'Boyuma etki etti diyebilirim geççekten',
    'I can say it really had an effect on my height',
    'Eylül 2026',
    'September 2026',
  ),
  (
    'Uygulama gerçekten çok hoşuma gitti teşekkürşer',
    'I really liked the app, thanks',
    'Mayıs 2026',
    'May 2026',
  ),
  (
    'Boyunuz konusunda sorun yaşıyorsanız eğer indirin',
    'If you are having trouble with your height, download it',
    'Mayıs 2026',
    'May 2026',
  ),
];

/// Mağaza puanı ve altında yana kayan tek bir kemik levha; yorumlar üstüne
/// yan yana yazılıdır.
class MagazaYorumlari extends StatelessWidget {
  const MagazaYorumlari({super.key});

  static TextStyle get _metin =>
      yazi(17, k: 580, renk: Renk.murekkep, sat: 1.32);

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const Padding(
        padding: EdgeInsets.fromLTRB(Olcu.kenar, 36, Olcu.kenar, 0),
        child: PuanLevhasi(yildiz: 38),
      ),
      LayoutBuilder(
        builder: (context, k) {
          // Bir sonraki yorum hep kenardan görünsün.
          final enCok = math.min(290.0, k.maxWidth - 110);
          return SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            clipBehavior: Clip.none,
            padding: const EdgeInsets.fromLTRB(Olcu.kenar, 18, Olcu.kenar, 0),
            child: CustomPaint(
              painter: const YuzeyBoya(
                renkler: [
                  Color(0xFFFBF6EC),
                  Color(0xFFEAE1D0),
                  Color(0xFFDDD2BD),
                ],
                duraklar: [0, .55, 1],
                kose: 18,
                isik: .84,
                golge: .5,
                altKoyu: .2,
              ),
              child: IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (final (i, y) in kYorumlar.indexed)
                      _yorum(context, y, enCok, ilk: i == 0),
                  ],
                ),
              ),
            ),
          );
        },
      ),
      if (!context.turkce)
        Padding(
          padding: const EdgeInsets.fromLTRB(Olcu.kenar, 12, Olcu.kenar, 0),
          child: Text(
            context.m('Türkçeden çevrildi', 'Translated from Turkish'),
            style: ince(14),
          ),
        ),
    ],
  );

  Widget _yorum(
    BuildContext context,
    (String, String, String, String) y,
    double enCok, {
    required bool ilk,
  }) {
    final m = context.m(y.$1, y.$2);
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 16),
      padding: const EdgeInsets.symmetric(horizontal: 18),
      decoration: ilk
          ? null
          : const BoxDecoration(
              border: BorderDirectional(
                start: BorderSide(color: Color(0x381A212C), width: 1.5),
              ),
            ),
      child: SizedBox(
        width: _en(context, m, enCok),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(context.sayi(m), style: _metin),
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: Text(
                context.m(y.$3, y.$4),
                style: yazi(13.5, k: 580, renk: const Color(0xFF5A4A38)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Yorumun dört satıra sığdığı en dar en: uzun yorum geniş, kısa yorum dar
  /// durur, levhanın boyu ikisinde de aynı kalır.
  static double _en(BuildContext context, String s, double enCok) {
    final t = TextPainter(
      text: TextSpan(text: s, style: _metin),
      textDirection: Directionality.of(context),
      textScaler: MediaQuery.textScalerOf(context),
    );
    var en = 136.0;
    while (en < enCok) {
      t.layout(maxWidth: en);
      if (t.computeLineMetrics().length <= 4) break;
      en += 6;
    }
    t.dispose();
    return math.min(en, enCok);
  }
}

// ─────────────────────────────────────────────────────────────────────────
// Anne baba
// ─────────────────────────────────────────────────────────────────────────

/// 18 yaşından küçüğün yanındaki büyüğe iki cümle.
class AnneBaba extends StatelessWidget {
  final Sonuc sonuc;
  const AnneBaba(this.sonuc, {super.key});

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      BolumBasi(context.m('Annen ve baban için', 'For your parents')),
      Padding(
        padding: const EdgeInsets.fromLTRB(Olcu.kenar, 8, Olcu.kenar, 0),
        child: Text(
          context.m(
            'Çocuğunuz burada hesap açmadan, reklam görmeden ve kimseyle yazışmadan ilerler, boyu ve doğum tarihi bu telefondan çıkmaz. Ödeme $magazaAdi hesabınızdan yapılır, aboneliği istediğiniz gün iptal edersiniz.',
            'There are no ads, no chat and no account to sign up for, and your child\'s height and birth date never leave this phone. You pay through your {0} account and can cancel the subscription any day.',
            [magazaAdi],
          ),
          style: yazi(16, renk: const Color(0xFFD2CDC4), sat: 1.42),
        ),
      ),
      if (sonuc.sayi.isNotEmpty)
        AltiCizili(
          context.m('Sonucumu onlara göster', 'Show them my result'),
          dokun: () => sonucuGoster(context, sonuc),
        ),
    ],
  );
}

/// Yüzeysiz, altı çizgili eylem.
class AltiCizili extends StatelessWidget {
  final String yazi_;
  final VoidCallback dokun;
  const AltiCizili(this.yazi_, {super.key, required this.dokun});
  @override
  Widget build(BuildContext context) => Basilir(
    dokun: dokun,
    etiket: yazi_,
    child: Container(
      constraints: const BoxConstraints(minHeight: 44),
      margin: const EdgeInsets.symmetric(horizontal: Olcu.kenar),
      alignment: AlignmentDirectional.centerStart,
      child: DecoratedBox(
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: Renk.kemik.withValues(alpha: .4),
              width: 1.5,
            ),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.only(bottom: 4),
          child: Text(yazi_, style: yazi(15.5, k: 650, sat: 1.2)),
        ),
      ),
    ),
  );
}
