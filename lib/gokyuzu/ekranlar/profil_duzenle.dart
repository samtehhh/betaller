import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/user_profile.dart';
import '../../providers/app_provider.dart';
import '../../utils/calculations.dart';
import '../../utils/units.dart';
import '../../widgets/measure_fields.dart';
import '../eylem.dart';
import '../parcalar.dart';
import '../tema.dart';
import 'ben.dart';
import 'ben_aile_yaprak.dart';
import 'ben_yazi.dart';
import 'profil_duzenle_tarih.dart';
import '../../utils/num_format.dart';

/// Bilgilerin: hesapların dayandığı kişi bilgileri. Boy ve kilo başrolde.
class ProfilDuzenleEkrani extends StatefulWidget {
  const ProfilDuzenleEkrani({super.key});
  @override
  State<ProfilDuzenleEkrani> createState() => _ProfilDuzenleEkraniState();
}

class _ProfilDuzenleEkraniState extends State<ProfilDuzenleEkrani> {
  late final AppProvider _p = context.read<AppProvider>();
  late final UserProfile _ilk = _p.profile ?? profilOku(_p);
  late final double _ilkBoy = _p.latestHeight;
  late final _ad = TextEditingController(text: adOku(_ilk) ?? '');

  late UserProfile _y = _ilk;
  late double _boy = _ilkBoy;
  bool _kaydedildi = false;

  static const _enAzYas = 9, _enCokYas = 45;

  @override
  void dispose() {
    _ad.dispose();
    super.dispose();
  }

  bool get _degisti =>
      _ad.text.trim() != (adOku(_ilk) ?? '') ||
      _boy != _ilkBoy ||
      _y.gender != _ilk.gender ||
      _y.birthDate != _ilk.birthDate ||
      _y.weight != _ilk.weight ||
      _y.fatherHeight != _ilk.fatherHeight ||
      _y.motherHeight != _ilk.motherHeight ||
      _y.fatherHeightUnknown != _ilk.fatherHeightUnknown ||
      _y.motherHeightUnknown != _ilk.motherHeightUnknown;

  String? _yasHatasi(BuildContext c) {
    if (_y.birthDate == _ilk.birthDate) return null;
    final y = _y.age;
    if (y < _enAzYas || y > _enCokYas) {
      return c.m(
        'Yaşın $_enAzYas ile $_enCokYas arasında olmalı',
        'Your age has to be between {0} and {1}',
        [_enAzYas, _enCokYas],
      );
    }
    return null;
  }

  Future<void> _kaydet() async {
    if (_yasHatasi(context) case final h?) {
      haberVer(context, h, alt: 110);
      return;
    }
    final u = _p.units;
    if ((_boy - _ilkBoy).abs() > 3) {
      final evet = await onayAl(
        context,
        soru: context.m(
          'Boyun ${u.formatHeight(_boy)}, doğru mu?',
          'Is {0} right?',
          [u.formatHeight(_boy)],
        ),
        aciklama: context.m(
          'Son ölçümün ${u.formatHeight(_ilkBoy)}. Arada ${u.formatHeightAmount((_boy - _ilkBoy).abs())} var.',
          'Your last reading was {0}, {1} apart.',
          [
            u.formatHeight(_ilkBoy),
            u.formatHeightAmount((_boy - _ilkBoy).abs()),
          ],
        ),
        evet: context.m('Doğru, kaydet', 'Yes, save'),
        hayir: context.m('Düzelteyim', 'Let me fix it'),
      );
      if (!evet || !mounted) return;
    }
    FocusScope.of(context).unfocus();
    final ad = _ad.text.trim();
    _p.updateProfile(
      _y.copyWith(name: ad.isEmpty ? 'User' : ad, currentHeight: _ilkBoy),
    );
    // Yeni boy bugünün ölçümüdür: grafik, tahmin ve profil aynı sayıyı görür.
    if (_boy != _ilkBoy) {
      final n = DateTime.now();
      olcumKaydet(context, _boy, dakika: n.hour * 60 + n.minute);
    }
    unawaited(hatirlaticilariKur(context));
    haberVer(
      context,
      _boy != _ilkBoy
          ? context.m(
              'Kaydedildi, bugünün ölçümü ${u.formatHeight(_boy)}',
              'Saved, today\'s reading is {0}',
              [u.formatHeight(_boy)],
            )
          : context.m('Kaydedildi', 'Saved'),
    );
    setState(() => _kaydedildi = true);
    await WidgetsBinding.instance.endOfFrame;
    if (mounted) Navigator.pop(context);
  }

  Future<void> _cikis() async {
    // Yaprak boşluğa dokunup kapatılırsa burada kalır, hiçbir şey kaybolmaz.
    final kaydet = await yaprakAc<bool>(
      context,
      baslikYazi: context.m(
        'Değişiklikler kaydedilmedi',
        'You have unsaved changes',
      ),
      yap: (c) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AnaDugme(c.m('Kaydet', 'Save'), dokun: () => Navigator.pop(c, true)),
          const SizedBox(height: 6),
          VazgecDugmesi(
            yazi_: c.m('Kaydetmeden çık', 'Leave without saving'),
            dokun: () => Navigator.pop(c, false),
          ),
        ],
      ),
    );
    if (kaydet == null || !mounted) return;
    if (kaydet) return _kaydet();
    setState(() => _kaydedildi = true);
    await WidgetsBinding.instance.endOfFrame;
    if (mounted) Navigator.pop(context);
  }

  Future<void> _olcu({required bool boy}) async {
    final u = _p.units;
    final v = await olcuYapragi(
      context,
      baslik: boy
          ? context.m('Boyun', 'Your height')
          : context.m('Kilon', 'Your weight'),
      alt: boy
          ? context.m(
              'Kaydedince bugünün ölçümü olur.',
              'It becomes today\'s reading.',
            )
          : null,
      alan: boy
          ? MeasureFields.height(u, _boy)
          : MeasureFields.weight(u, _y.weight),
      enAz: boy ? 80 : 15,
      enCok: boy ? 230 : 250,
      hata: boy
          ? boyHatasi(context, u, 80, 230)
          : context.m(
              '${u.formatWeight(15)} ile ${u.formatWeight(250)} arası yaz',
              'Enter {0} to {1}',
              [u.formatWeight(15), u.formatWeight(250)],
            ),
    );
    if (v == null || !mounted) return;
    setState(() => boy ? _boy = v : _y = _y.copyWith(weight: v));
  }

  Future<void> _ebeveyn({required bool baba}) async {
    final u = _p.units;
    final belirsiz = baba ? _y.fatherHeightUnknown : _y.motherHeightUnknown;
    final alan = MeasureFields.height(
      u,
      baba ? _y.fatherHeight : _y.motherHeight,
    );
    if (belirsiz) {
      for (final c in alan.controllers) {
        c.clear();
      }
    }
    final v = await olcuYapragi(
      context,
      baslik: baba
          ? context.m('Babanın boyu', 'Your dad\'s height')
          : context.m('Annenin boyu', 'Your mom\'s height'),
      alan: alan,
      enAz: 120,
      enCok: 230,
      hata: boyHatasi(context, u, 120, 230),
      bilinmiyor: true,
    );
    if (v == null || !mounted) return;
    final yok = v < 0;
    final cm = yok
        ? Calculations.averageParentHeight(
            father: baba,
            ethnicity: _y.ethnicity,
          )
        : v;
    setState(
      () => _y = baba
          ? _y.copyWith(fatherHeight: cm, fatherHeightUnknown: yok)
          : _y.copyWith(motherHeight: cm, motherHeightUnknown: yok),
    );
  }

  Future<void> _tarih() async {
    final d = DateTime.tryParse(_y.birthDate) ?? DateTime(2010);
    final v = await tarihSor(
      context,
      baslik: context.m('Ne zaman doğdun?', 'When were you born?'),
      tarih: d,
      ilkYil: DateTime.now().year - _enCokYas - 1,
      sonYil: DateTime.now().year - _enAzYas,
    );
    if (v == null || !mounted) return;
    setState(() => _y = _y.copyWith(birthDate: gunAnahtari(v)));
  }

  @override
  Widget build(BuildContext context) {
    final u = _p.units;
    final d = DateTime.tryParse(_y.birthDate);
    final yasHata = _yasHatasi(context);
    String ebeveyn(double cm, bool yok) =>
        yok ? context.m('Bilmiyorum', 'I don\'t know') : u.formatHeight(cm);
    return PopScope(
      canPop: _kaydedildi || !_degisti,
      onPopInvokedWithResult: (cikti, _) {
        if (!cikti) _cikis();
      },
      child: AltSayfa(
        ad: context.m('Bilgilerin', 'Your details'),
        alt: context.m(
          'Tahminin ve günlük hedeflerin bu sayılardan çıkar.',
          'Your estimate and daily goals come from these.',
        ),
        gorsel: 'assets/gokyuzu/levha-sabah.webp',
        ufukAlti: Padding(
          padding: const EdgeInsets.only(top: 20),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                flex: 6,
                child: _Buyuk(
                  ad: context.m('Boyun', 'Height'),
                  deger: u.imperialHeight
                      ? u.formatHeight(_boy)
                      : u.formatHeight(_boy).replaceAll(' ${birimL('cm')}', ''),
                  birim: u.imperialHeight ? '' : birimL('cm'),
                  dokun: () => _olcu(boy: true),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                flex: 5,
                child: _Buyuk(
                  ad: context.m('Kilon', 'Weight'),
                  deger: u.weight == WeightUnit.stLb
                      ? u.formatWeight(_y.weight)
                      : u.formatWeight(_y.weight).split(' ').first,
                  birim: u.weight == WeightUnit.stLb
                      ? ''
                      : u.formatWeight(_y.weight).split(' ').last,
                  dokun: () => _olcu(boy: false),
                ),
              ),
            ],
          ),
        ),
        dilimler: [
          dilim(
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    context.m('Adın', 'Your name'),
                    style: yazi(15, k: 600, renk: Renk.ikinci),
                  ),
                  const SizedBox(height: 8),
                  YaziAlani(
                    denetci: _ad,
                    enCok: 24,
                    ipucu: context.m(
                      'Sana ne diyelim?',
                      'What should we call you?',
                    ),
                    degis: (_) => setState(() {}),
                  ),
                  const SizedBox(height: 22),
                  Text(
                    context.m('Cinsiyetin', 'Sex'),
                    style: yazi(15, k: 600, renk: Renk.ikinci),
                  ),
                  const SizedBox(height: 8),
                  Parcali(
                    genis: true,
                    yuk: 48,
                    secenekler: [
                      context.m('Erkek', 'Male'),
                      context.m('Kız', 'Female'),
                    ],
                    secili: _y.gender == 'female' ? 1 : 0,
                    sec: (i) => setState(
                      () =>
                          _y = _y.copyWith(gender: i == 1 ? 'female' : 'male'),
                    ),
                  ),
                ],
              ),
            ),
          ),
          dilim(
            Kart(
              dis: const EdgeInsets.fromLTRB(20, 26, 20, 0),
              ic: const EdgeInsetsDirectional.fromSTEB(18, 6, 14, 6),
              child: Column(
                children: [
                  Satir(
                    ad: context.m('Doğum günün', 'Birthday'),
                    alt: yasHata ?? yasYaz(context, _y),
                    adRenk: yasHata == null ? Renk.kemik : Renk.kizil,
                    deger: d == null ? '' : tamTarih(context, d),
                    ok: true,
                    dokun: _tarih,
                  ),
                  Satir(
                    ad: context.m('Annenin boyu', 'Mom\'s height'),
                    deger: ebeveyn(_y.motherHeight, _y.motherHeightUnknown),
                    ok: true,
                    cizgi: true,
                    dokun: () => _ebeveyn(baba: false),
                  ),
                  Satir(
                    ad: context.m('Babanın boyu', 'Dad\'s height'),
                    deger: ebeveyn(_y.fatherHeight, _y.fatherHeightUnknown),
                    ok: true,
                    cizgi: true,
                    dokun: () => _ebeveyn(baba: true),
                  ),
                ],
              ),
            ),
          ),
        ],
        dip: AnaDugme(
          context.m('Kaydet', 'Save'),
          dokun: _degisti && !_kaydedildi ? _kaydet : null,
        ),
      ),
    );
  }
}

/// Gök üstünde büyük ölçü; altındaki kalem dokununca değiştiğini söyler.
class _Buyuk extends StatelessWidget {
  final String ad, deger, birim;
  final VoidCallback dokun;
  const _Buyuk({
    required this.ad,
    required this.deger,
    required this.birim,
    required this.dokun,
  });

  @override
  Widget build(BuildContext context) => Basilir(
    dokun: dokun,
    etiket: '$ad $deger $birim',
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(context.sayi(ad), style: yazi(16, k: 620)),
            const SizedBox(width: 7),
            const Simge(Cizim.kalem, boy: 15, kalin: 2.2),
          ],
        ),
        const SizedBox(height: 6),
        SizedBox(
          height: 66,
          child: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: AlignmentDirectional.bottomStart,
            child: Row(
              textDirection: TextDirection.ltr,
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Text(
                  context.sayi(deger),
                  style: dar(76, k: 850, g: 64, sat: .86),
                ),
                if (birim.isNotEmpty) ...[
                  const SizedBox(width: 6),
                  Text(context.sayi(birim), style: yazi(18, k: 650)),
                ],
              ],
            ),
          ),
        ),
      ],
    ),
  );
}
