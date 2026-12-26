import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../utils/date_locale.dart';
import '../../utils/haptics.dart';
import '../../widgets/measure_fields.dart';
import '../gun.dart';
import '../parcalar.dart';
import '../tema.dart';
import 'ben_aile_yaprak.dart';
import 'ben_yazi.dart';

/// Tek ölçü soran yaprak. Kaydedilirse cm/kg, "Bilmiyorum" denirse -1 döner.
Future<double?> olcuYapragi(
  BuildContext context, {
  required String baslik,
  String? alt,
  required MeasureFields alan,
  required double enAz,
  required double enCok,
  required String hata,
  bool bilinmiyor = false,
}) => yaprakAc<double>(
  context,
  baslikYazi: baslik,
  altYazi: alt,
  yap: (_) => _Olcu(alan, enAz, enCok, hata, bilinmiyor),
);

class _Olcu extends StatefulWidget {
  final MeasureFields alan;
  final double enAz, enCok;
  final String hata;
  final bool bilinmiyor;
  const _Olcu(this.alan, this.enAz, this.enCok, this.hata, this.bilinmiyor);
  @override
  State<_Olcu> createState() => _OlcuState();
}

class _OlcuState extends State<_Olcu> {
  bool _hata = false;

  @override
  void initState() {
    super.initState();
    yerelOndalik(widget.alan);
  }

  @override
  void dispose() {
    widget.alan.dispose();
    super.dispose();
  }

  Future<void> _kapat(double v) async {
    FocusScope.of(context).unfocus();
    await WidgetsBinding.instance.endOfFrame;
    if (mounted) Navigator.pop(context, v);
  }

  void _kaydet() {
    final v = widget.alan.value;
    if (v == null || v < widget.enAz || v > widget.enCok) {
      Haptics.warning();
      setState(() => _hata = true);
      return;
    }
    _kapat(v);
  }

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      OlcuGirdisi(
        widget.alan,
        odak: true,
        hata: _hata ? widget.hata : null,
        degis: () => _hata ? setState(() => _hata = false) : null,
        bitti: _kaydet,
      ),
      const SizedBox(height: 18),
      AnaDugme(context.m('Tamam', 'Done'), dokun: _kaydet),
      if (widget.bilinmiyor) ...[
        const SizedBox(height: 6),
        VazgecDugmesi(
          yazi_: context.m('Bilmiyorum', 'I don\'t know'),
          dokun: () => _kapat(-1),
        ),
      ],
    ],
  );
}

/// Gün, ay, yıl çarkları.
Future<DateTime?> tarihSor(
  BuildContext context, {
  required String baslik,
  required DateTime tarih,
  required int ilkYil,
  required int sonYil,
}) => yaprakAc<DateTime>(
  context,
  baslikYazi: baslik,
  yap: (_) => _Tarih(
    tarih,
    tarih.year < ilkYil ? tarih.year : ilkYil,
    tarih.year > sonYil ? tarih.year : sonYil,
  ),
);

class _Tarih extends StatefulWidget {
  final DateTime t;
  final int ilk, son;
  const _Tarih(this.t, this.ilk, this.son);
  @override
  State<_Tarih> createState() => _TarihState();
}

class _TarihState extends State<_Tarih> {
  late int _g = widget.t.day, _a = widget.t.month, _y = widget.t.year;
  late final _kg = FixedExtentScrollController(initialItem: _g - 1);
  late final _ka = FixedExtentScrollController(initialItem: _a - 1);
  late final _ky = FixedExtentScrollController(initialItem: _y - widget.ilk);

  int get _gunSayisi => DateTime(_y, _a + 1, 0).day;

  @override
  void dispose() {
    _kg.dispose();
    _ka.dispose();
    _ky.dispose();
    super.dispose();
  }

  void _degis(VoidCallback f) {
    Haptics.select();
    setState(f);
    if (_g > _gunSayisi) {
      _g = _gunSayisi;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _kg.jumpToItem(_g - 1);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final ay = DateFormat.MMMM(dateLocaleOf(context));
    final gun = _Cark(
      k: _kg,
      n: _gunSayisi,
      secili: _g - 1,
      yaz: (i) => '${i + 1}',
      sec: (i) => _degis(() => _g = i + 1),
    );
    final aylar = _Cark(
      k: _ka,
      n: 12,
      secili: _a - 1,
      yaz: (i) => ay.format(DateTime(2024, i + 1)),
      sec: (i) => _degis(() => _a = i + 1),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SizedBox(
          height: 210,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Container(
                height: 46,
                decoration: BoxDecoration(
                  color: const Color(0xFF12161D),
                  borderRadius: BorderRadius.circular(Olcu.kucukKose),
                ),
              ),
              Row(
                children: [
                  if (gunOnce(context)) ...[
                    Expanded(flex: 2, child: gun),
                    Expanded(flex: 4, child: aylar),
                  ] else ...[
                    Expanded(flex: 4, child: aylar),
                    Expanded(flex: 2, child: gun),
                  ],
                  Expanded(
                    flex: 3,
                    child: _Cark(
                      k: _ky,
                      n: widget.son - widget.ilk + 1,
                      secili: _y - widget.ilk,
                      yaz: (i) => '${widget.ilk + i}',
                      sec: (i) => _degis(() => _y = widget.ilk + i),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        AnaDugme(
          context.m('Tamam', 'Done'),
          dokun: () => Navigator.pop(
            context,
            DateTime(_y, _a, _g > _gunSayisi ? _gunSayisi : _g),
          ),
        ),
      ],
    );
  }
}

class _Cark extends StatelessWidget {
  final FixedExtentScrollController k;
  final int n, secili;
  final String Function(int) yaz;
  final ValueChanged<int> sec;
  const _Cark({
    required this.k,
    required this.n,
    required this.secili,
    required this.yaz,
    required this.sec,
  });

  @override
  Widget build(BuildContext context) => ListWheelScrollView.useDelegate(
    controller: k,
    itemExtent: 44,
    diameterRatio: 2.2,
    physics: const FixedExtentScrollPhysics(),
    onSelectedItemChanged: sec,
    childDelegate: ListWheelChildBuilderDelegate(
      childCount: n,
      builder: (_, i) => Center(
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            yaz(i),
            style: i == secili
                ? dar(27, g: 75)
                : dar(23, k: 600, g: 75, renk: Renk.sonuk),
          ),
        ),
      ),
    ),
  );
}
