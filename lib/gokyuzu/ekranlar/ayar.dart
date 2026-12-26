import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../l10n/app_localizations.dart';
import '../../providers/app_provider.dart';
import '../../services/purchase_service.dart';
import '../../utils/num_format.dart';
import '../../utils/app_languages.dart';
import '../../utils/dev_tools.dart';
import '../../utils/units.dart';
import '../eylem.dart';
import '../parcalar.dart';
import '../puan.dart';
import '../tema.dart';
import '../yollar.dart';
import 'ayar_deneme.dart';
import 'ayar_dil.dart';
import 'ayar_sifirla.dart';
import 'ayar_tur.dart';

/// Ayarlar. Başta kişinin kendi üç sayısı durur; birim değişince onlar döner.
class AyarEkrani extends StatefulWidget {
  const AyarEkrani({super.key});
  @override
  State<AyarEkrani> createState() => _AyarEkraniState();
}

class _AyarEkraniState extends State<AyarEkrani> {
  String? _surum;
  bool _yukleniyor = false;

  @override
  void initState() {
    super.initState();
    PackageInfo.fromPlatform()
        .then((v) {
          if (!mounted) return;
          setState(() => _surum = '${v.version} (${v.buildNumber})');
        })
        .catchError((_) {});
  }

  Future<void> _ac(String adres) async {
    var oldu = false;
    try {
      oldu = await launchUrl(
        Uri.parse(adres),
        mode: LaunchMode.externalApplication,
      );
    } catch (_) {}
    if (!oldu && mounted) {
      haberVer(
        context,
        context.m('Sayfa açılamadı', 'Couldn\'t open the page'),
        alt: 28,
      );
    }
  }

  Future<void> _yaz() async {
    const adres = 'contact.betaller@gmail.com';
    final konu = AppLocalizations.of(context)!.emailSubject;
    var oldu = false;
    try {
      oldu = await launchUrl(
        Uri.parse('mailto:$adres?subject=${Uri.encodeComponent(konu)}'),
      );
    } catch (_) {}
    if (oldu || !mounted) return;
    // E-posta uygulaması yoksa adres elde kalsın.
    await Clipboard.setData(const ClipboardData(text: adres));
    if (mounted) {
      haberVer(
        context,
        context.m(
          'E-posta uygulaması yok. Adresi kopyaladık: $adres',
          'No mail app found. We copied the address: {0}',
          [adres],
        ),
        alt: 28,
      );
    }
  }

  Future<void> _paylas() async {
    final kutu = context.findRenderObject() as RenderBox?;
    try {
      await SharePlus.instance.share(
        ShareParams(
          text: AppLocalizations.of(context)!.shareText,
          sharePositionOrigin: kutu == null
              ? null
              : kutu.localToGlobal(Offset.zero) & const Size(200, 200),
        ),
      );
    } catch (_) {
      if (mounted) {
        haberVer(
          context,
          context.m('Paylaşma açılamadı', 'Couldn\'t open sharing'),
          alt: 28,
        );
      }
    }
  }

  Future<void> _geriYukle() async {
    if (_yukleniyor) return;
    final l = AppLocalizations.of(context)!;
    final p = context.read<AppProvider>();
    setState(() => _yukleniyor = true);
    final sonuc = await PurchaseService().restore();
    if (!mounted) return;
    setState(() => _yukleniyor = false);
    if (sonuc == RestoreOutcome.found) {
      p.setPremium(true);
      unawaited(hatirlaticilariKur(context));
    }
    final haber = switch (sonuc) {
      RestoreOutcome.found => l.restoreDone,
      RestoreOutcome.none => l.paywallRestore,
      RestoreOutcome.failed => context.m(
        'Mağazaya ulaşılamadı',
        'The store did not answer',
      ),
      RestoreOutcome.cancelled => null,
    };
    if (haber != null) haberVer(context, haber, alt: 28);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final p = context.watch<AppProvider>();
    final u = p.units;
    final dil = appLanguageFor(p.effectiveLocale);
    final kilo = u.formatWeight(p.profile?.weight ?? 60);
    return AltSayfa(
      ad: context.m('Ayarlar', 'Settings'),
      gorsel: 'assets/gokyuzu/levha-boyum.webp',
      dilimler: [
        dilim(
          Kart(
            dis: const EdgeInsets.fromLTRB(20, 6, 20, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _Birim(
                  ad: context.m('Boyun', 'Your height'),
                  deger: u.formatHeight(p.latestHeight),
                  secenekler: [birimL('cm'), 'ft, in'],
                  secili: u.height.index,
                  sec: (i) {
                    p.setHeightUnit(HeightUnit.values[i]);
                    unawaited(hatirlaticilariKur(context));
                  },
                ),
                const _Ara(),
                _Birim(
                  ad: context.m('Kilon', 'Your weight'),
                  deger: kilo,
                  secenekler: [birimL('kg'), 'lb', 'st'],
                  secili: u.weight.index,
                  sec: (i) => p.setWeightUnit(WeightUnit.values[i]),
                ),
                const _Ara(),
                _Birim(
                  ad: context.m('Günlük suyun', 'Your daily water'),
                  deger: u.formatWaterTarget(p.waterGoal),
                  secenekler: [birimL('ml'), 'fl oz'],
                  secili: u.volume.index,
                  sec: (i) {
                    p.setVolumeUnit(VolumeUnit.values[i]);
                    unawaited(hatirlaticilariKur(context));
                  },
                ),
              ],
            ),
          ),
        ),
        dilim(
          _Liste([
            Satir(
              ad: l.language,
              deger: dil?.nativeName ?? '',
              ok: true,
              dokun: () => dilYapragi(context),
            ),
            Satir(
              ad: context.m('Hatırlatmalar', 'Reminders'),
              ok: true,
              cizgi: true,
              dokun: () => bildirimAc(context),
            ),
            Satir(
              ad: context.m('Turu yeniden izle', 'Take the tour again'),
              ok: true,
              cizgi: true,
              dokun: () => turuAc(context),
            ),
          ]),
        ),
        dilim(
          _Liste([
            Satir(
              ad: 'BeTaller Pro',
              alt: p.isPremium
                  ? context.m('Açık, planını gör', 'On, view your plan')
                  : context.m(
                      'Şu an ücretsiz kullanıyorsun',
                      'You\'re on the free plan',
                    ),
              ok: true,
              dokun: () => proAc(context, kaynak: 'ayar'),
            ),
            if (!p.isPremium)
              Satir(
                ad: context.m('Satın alımı geri yükle', 'Restore purchase'),
                alt: context.m(
                  'Başka telefonda aldıysan',
                  'If you bought it on another phone',
                ),
                cizgi: true,
                son: _yukleniyor
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.2,
                          color: Renk.lila,
                        ),
                      )
                    : null,
                ok: !_yukleniyor,
                dokun: _geriYukle,
              ),
          ]),
        ),
        dilim(BolumBasi(context.m('Bize ulaş', 'Get in touch'))),
        dilim(
          _Liste([
            Satir(
              ad: context.m('Bize yaz', 'Write to us'),
              alt: 'contact.betaller@gmail.com',
              ok: true,
              dokun: _yaz,
            ),
            Satir(
              ad: context.m('Mağazada puan ver', 'Rate us in the store'),
              alt: context.m(
                'App Store\'da ${puanYaz()}',
                '{0} on the App Store',
                [puanYaz()],
              ),
              ok: true,
              cizgi: true,
              dokun: () => _ac(
                'https://apps.apple.com/app/id6761445065?action=write-review',
              ),
            ),
            Satir(
              ad: context.m('Arkadaşına gönder', 'Send to a friend'),
              ok: true,
              cizgi: true,
              dokun: _paylas,
            ),
          ]),
        ),
        dilim(
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 30, 20, 0),
            child: Basilir(
              etiket: context.m('Verilerimi sil', 'Delete my data'),
              dokun: () => veriSifirla(context),
              child: Container(
                height: 52,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(Olcu.dugmeKose),
                  border: Border.all(
                    color: Renk.kizil.withValues(alpha: .38),
                    width: 1.4,
                  ),
                ),
                child: Text(
                  context.m('Verilerimi sil', 'Delete my data'),
                  style: yazi(16, k: 650, renk: Renk.kizil),
                ),
              ),
            ),
          ),
        ),
        dilim(
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 0),
            child: Wrap(
              alignment: WrapAlignment.center,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 22,
              children: [
                _Yasal(
                  l.privacyPolicy,
                  () => _ac('https://samtehhh.github.io/betaller/privacy.html'),
                ),
                _Yasal(
                  l.termsOfService,
                  () => _ac('https://samtehhh.github.io/betaller/terms.html'),
                ),
              ],
            ),
          ),
        ),
        if (_surum != null)
          dilim(
            Center(
              child: Text(
                context.m('BeTaller sürüm $_surum', 'BeTaller version {0}', [
                  _surum,
                ]),
                style: yazi(13.5, renk: Renk.sonuk),
              ),
            ),
          ),
        if (kDevTools) dilim(const DenemeBolumu()),
      ],
    );
  }
}

class _Ara extends StatelessWidget {
  const _Ara();
  @override
  Widget build(BuildContext context) => const Padding(
    padding: EdgeInsets.symmetric(vertical: 14),
    child: SizedBox(height: 1, child: ColoredBox(color: Color(0x12FFECD6))),
  );
}

/// Kişinin kendi sayısı ve yanında birimi.
class _Birim extends StatelessWidget {
  final String ad, deger;
  final List<String> secenekler;
  final int secili;
  final ValueChanged<int> sec;
  const _Birim({
    required this.ad,
    required this.deger,
    required this.secenekler,
    required this.secili,
    required this.sec,
  });

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.sayi(ad),
              style: yazi(14, k: 560, renk: Renk.ikinci, sat: 1.2),
            ),
            const SizedBox(height: 5),
            AnimatedSwitcher(
              duration: Hareket.kisa,
              layoutBuilder: (c, eski) => Stack(
                alignment: AlignmentDirectional.centerStart,
                children: [...eski, ?c],
              ),
              child: FittedBox(
                key: ValueKey(deger),
                fit: BoxFit.scaleDown,
                alignment: AlignmentDirectional.centerStart,
                child: Text(context.sayi(deger), style: dar(31)),
              ),
            ),
          ],
        ),
      ),
      const SizedBox(width: 12),
      Parcali(secenekler: secenekler, secili: secili, sec: sec),
    ],
  );
}

class _Liste extends StatelessWidget {
  final List<Widget> l;
  const _Liste(this.l);
  @override
  Widget build(BuildContext context) => Kart(
    ic: const EdgeInsetsDirectional.fromSTEB(18, 4, 14, 4),
    child: Column(children: l),
  );
}

class _Yasal extends StatelessWidget {
  final String ad;
  final VoidCallback dokun;
  const _Yasal(this.ad, this.dokun);
  @override
  Widget build(BuildContext context) => Basilir(
    dokun: dokun,
    etiket: ad,
    child: SizedBox(
      height: 44,
      child: Center(
        widthFactor: 1,
        child: Text(
          context.sayi(ad),
          style: yazi(
            14,
            k: 560,
            renk: Renk.ikinci,
            cizgi: TextDecoration.underline,
          ),
        ),
      ),
    ),
  );
}
