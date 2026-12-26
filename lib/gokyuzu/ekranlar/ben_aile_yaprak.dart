import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../providers/app_provider.dart';
import '../../utils/calculations.dart';
import '../../utils/units.dart';
import '../../widgets/measure_fields.dart';
import '../depo.dart';
import '../eylem.dart';
import '../parcalar.dart';
import '../tema.dart';
import 'ben_yazi.dart';

/// Birimi yanında yazan boy ya da kilo alanı (ft + in gibi iki kutulu olabilir).
class OlcuGirdisi extends StatelessWidget {
  final MeasureFields alan;
  final bool odak;
  final String? hata;
  final VoidCallback? degis;
  final VoidCallback? bitti;
  const OlcuGirdisi(
    this.alan, {
    super.key,
    this.odak = false,
    this.hata,
    this.degis,
    this.bitti,
  });

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      alan.build(
        (c, birim, i) => Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: YaziAlani(
                denetci: c,
                odak: odak && i == 0,
                tur: const TextInputType.numberWithOptions(decimal: true),
                bicim: [
                  FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
                  LengthLimitingTextInputFormatter(5),
                ],
                hata: hata == null ? null : '',
                degis: (_) => degis?.call(),
                bitti: bitti,
              ),
            ),
            const SizedBox(width: 9),
            Container(
              constraints: const BoxConstraints(minHeight: 54),
              alignment: Alignment.center,
              child: Text(
                context.sayi(birim),
                style: yazi(16, k: 600, renk: Renk.ikinci),
              ),
            ),
          ],
        ),
      ),
      if (hata != null)
        Text(hata!, style: yazi(14, k: 560, renk: Renk.kizil, sat: 1.3)),
    ],
  );
}

String boyHatasi(BuildContext c, UnitPrefs u, double en, double son) => c.m(
  '${u.formatHeightCompact(en)} ile ${u.formatHeightCompact(son)} arası yaz',
  'Enter {0} to {1}',
  [u.formatHeightCompact(en), u.formatHeightCompact(son)],
);

/// Annenin ya da babanın boyu; "Bilmiyorum" seçilirse yetişkin ortalaması.
Future<void> ebeveynYapragi(BuildContext context, {required bool baba}) =>
    yaprakAc(
      context,
      baslikYazi: baba
          ? context.m('Babanın boyu', 'Your dad\'s height')
          : context.m('Annenin boyu', 'Your mom\'s height'),
      yap: (_) => _Ebeveyn(baba: baba),
    );

class _Ebeveyn extends StatefulWidget {
  final bool baba;
  const _Ebeveyn({required this.baba});
  @override
  State<_Ebeveyn> createState() => _EbeveynState();
}

class _EbeveynState extends State<_Ebeveyn> {
  late final MeasureFields _boy;
  String? _hata;

  @override
  void initState() {
    super.initState();
    final p = context.read<AppProvider>();
    final pr = p.profile!;
    _boy = MeasureFields.height(
      p.units,
      widget.baba ? pr.fatherHeight : pr.motherHeight,
    );
    yerelOndalik(_boy);
    if (widget.baba ? pr.fatherHeightUnknown : pr.motherHeightUnknown) {
      for (final c in _boy.controllers) {
        c.clear();
      }
    }
  }

  @override
  void dispose() {
    _boy.dispose();
    super.dispose();
  }

  Future<void> _yaz({required bool bilinmiyor}) async {
    final p = context.read<AppProvider>();
    final pr = p.profile!;
    final v = bilinmiyor
        ? Calculations.averageParentHeight(
            father: widget.baba,
            ethnicity: pr.ethnicity,
          )
        : _boy.value;
    if (v == null || v < 120 || v > 230) {
      setState(() => _hata = boyHatasi(context, p.units, 120, 230));
      return;
    }
    p.updateProfile(
      widget.baba
          ? pr.copyWith(fatherHeight: v, fatherHeightUnknown: bilinmiyor)
          : pr.copyWith(motherHeight: v, motherHeightUnknown: bilinmiyor),
    );
    unawaited(hatirlaticilariKur(context));
    FocusScope.of(context).unfocus();
    await WidgetsBinding.instance.endOfFrame;
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      OlcuGirdisi(
        _boy,
        odak: true,
        hata: _hata,
        degis: () => _hata == null ? null : setState(() => _hata = null),
        bitti: () => _yaz(bilinmiyor: false),
      ),
      const SizedBox(height: 18),
      AnaDugme(
        context.m('Kaydet', 'Save'),
        dokun: () => _yaz(bilinmiyor: false),
      ),
      const SizedBox(height: 6),
      VazgecDugmesi(
        yazi_: context.m('Bilmiyorum', 'I don\'t know'),
        dokun: () => _yaz(bilinmiyor: true),
      ),
    ],
  );
}

/// Kardeş ekle ([sira] null) ya da düzenle.
Future<void> kardesYapragi(BuildContext context, {int? sira}) => yaprakAc(
  context,
  baslikYazi: sira == null
      ? context.m('Kardeşin kim?', 'Who\'s your sibling?')
      : '${Depo.i.kardesler[sira]['ad'] ?? ''}'.trim().isEmpty
      ? context.m('Kardeşin', 'Sibling')
      : '${Depo.i.kardesler[sira]['ad']}',
  yap: (_) => _Kardes(sira),
);

class _Kardes extends StatefulWidget {
  final int? sira;
  const _Kardes(this.sira);
  @override
  State<_Kardes> createState() => _KardesState();
}

class _KardesState extends State<_Kardes> {
  late final Map<String, dynamic>? _eski = widget.sira == null
      ? null
      : Depo.i.kardesler[widget.sira!];
  late final _ad = TextEditingController(text: '${_eski?['ad'] ?? ''}');
  late final MeasureFields _boy;
  late int _yas = (_eski?['yas'] as num?)?.toInt() ?? 12;
  String? _hata;

  @override
  void initState() {
    super.initState();
    final p = context.read<AppProvider>();
    _boy = MeasureFields.height(
      p.units,
      (_eski?['boy'] as num?)?.toDouble() ?? 150,
    );
    yerelOndalik(_boy);
    if (_eski == null) {
      for (final c in _boy.controllers) {
        c.clear();
      }
    }
  }

  @override
  void dispose() {
    _ad.dispose();
    _boy.dispose();
    super.dispose();
  }

  Future<void> _kapat() async {
    FocusScope.of(context).unfocus();
    await WidgetsBinding.instance.endOfFrame;
    if (mounted) Navigator.pop(context);
  }

  void _kaydet() {
    final v = _boy.value;
    if (v == null || v < 45 || v > 230) {
      setState(
        () => _hata = boyHatasi(
          context,
          context.read<AppProvider>().units,
          45,
          230,
        ),
      );
      return;
    }
    final k = {'ad': _ad.text.trim(), 'boy': v, 'yas': _yas};
    final l = [...Depo.i.kardesler];
    widget.sira == null ? l.add(k) : l[widget.sira!] = k;
    Depo.i.kardeslerYaz(l);
    _kapat();
  }

  Future<void> _sil() async {
    final ad = _ad.text.trim();
    final evet = await onayAl(
      context,
      soru: ad.isEmpty
          ? context.m('Kardeşin çizimden çıksın mı?', 'Remove this sibling?')
          : context.m('$ad çizimden çıksın mı?', 'Remove {0}?', [ad]),
      evet: context.m('Çıkar', 'Remove'),
      sil: true,
    );
    if (!evet || !mounted) return;
    Depo.i.kardeslerYaz([...Depo.i.kardesler]..removeAt(widget.sira!));
    await _kapat();
  }

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      YaziAlani(
        denetci: _ad,
        ipucu: context.m('Adı', 'Name'),
        odak: _eski == null,
        enCok: 14,
      ),
      const SizedBox(height: 14),
      Text(
        context.m('Boyu', 'Height'),
        style: yazi(15, k: 600, renk: Renk.ikinci),
      ),
      const SizedBox(height: 7),
      OlcuGirdisi(
        _boy,
        hata: _hata,
        degis: () => _hata == null ? null : setState(() => _hata = null),
      ),
      const SizedBox(height: 10),
      Row(
        children: [
          Expanded(
            child: Text(context.m('Yaşı', 'Age'), style: yazi(16, k: 560)),
          ),
          ArtiEksi(
            deger: '$_yas',
            azalt: _yas > 1 ? () => setState(() => _yas--) : null,
            artir: _yas < 60 ? () => setState(() => _yas++) : null,
          ),
        ],
      ),
      const SizedBox(height: 18),
      AnaDugme(context.m('Kaydet', 'Save'), dokun: _kaydet),
      if (_eski != null) ...[
        const SizedBox(height: 6),
        Basilir(
          dokun: _sil,
          etiket: context.m('Çıkar', 'Remove'),
          child: SizedBox(
            height: 48,
            child: Center(
              child: Text(
                context.m('Kardeşi çıkar', 'Remove sibling'),
                style: yazi(16, k: 600, renk: Renk.kizil),
              ),
            ),
          ),
        ),
      ],
    ],
  );
}
