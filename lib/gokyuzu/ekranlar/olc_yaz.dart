import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../providers/app_provider.dart';
import '../../utils/haptics.dart';
import '../../utils/num_format.dart';
import '../../widgets/measure_fields.dart';
import '../eylem.dart';
import '../gun.dart';
import '../parcalar.dart';
import '../tema.dart';

// Ölç, Ölçümler ve Geçmiş boylar'ın ortak yaprakları: boyu elle yazma ve
// gün seçme.

/// Boyu kullanıcının biriminde yazdırır. Dokunulmayan değer [cm] olarak
/// aynen döner; vazgeçilirse null.
Future<double?> boyYaz(
  BuildContext context, {
  required double cm,
  required String ad,
  String? alt,
}) => yaprakAc<double>(
  context,
  baslikYazi: ad,
  altYazi: alt,
  yap: (_) => _BoyYaz(cm),
);

class _BoyYaz extends StatefulWidget {
  final double cm;
  const _BoyYaz(this.cm);
  @override
  State<_BoyYaz> createState() => _BoyYazState();
}

class _BoyYazState extends State<_BoyYaz> {
  late final MeasureFields _a;
  final _odak2 = FocusNode();
  bool _hata = false;

  @override
  void initState() {
    super.initState();
    _a = MeasureFields.height(context.read<AppProvider>().units, widget.cm);
    final virgul = 1.5.fixedL(1).contains(',');
    if (virgul && !_a.split) {
      // Ekrandaki öteki sayılar gibi virgülle açılır; ikisi de okunur.
      _a.controllers.first.text = _a.controllers.first.text.replaceAll(
        '.',
        ',',
      );
    }
    final c = _a.controllers.first;
    c.selection = TextSelection(baseOffset: 0, extentOffset: c.text.length);
  }

  @override
  void dispose() {
    _a.dispose();
    _odak2.dispose();
    super.dispose();
  }

  Future<void> _tamam() async {
    final v = _a.value;
    if (v == null || v <= 50 || v >= 250) {
      Haptics.warning();
      setState(() => _hata = true);
      return;
    }
    // Klavye kapanmadan yaprak kapanırsa alttaki sahne sıçrıyor.
    FocusManager.instance.primaryFocus?.unfocus();
    await WidgetsBinding.instance.endOfFrame;
    if (!mounted) return;
    Navigator.pop(context, v);
  }

  @override
  Widget build(BuildContext context) {
    final u = context.read<AppProvider>().units;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (var i = 0; i < _a.controllers.length; i++) ...[
              if (i > 0) const SizedBox(width: 18),
              Expanded(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _a.controllers[i],
                        focusNode: i == 1 ? _odak2 : null,
                        autofocus: i == 0,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        textInputAction: i + 1 < _a.controllers.length
                            ? TextInputAction.next
                            : TextInputAction.done,
                        inputFormatters: [
                          FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
                          LengthLimitingTextInputFormatter(5),
                        ],
                        onChanged: (_) {
                          if (_hata) setState(() => _hata = false);
                        },
                        onSubmitted: (_) => i + 1 < _a.controllers.length
                            ? _odak2.requestFocus()
                            : _tamam(),
                        cursorColor: Renk.lila,
                        style: dar(64, k: 850, g: 64),
                        decoration: InputDecoration(
                          isDense: true,
                          contentPadding: const EdgeInsets.only(bottom: 6),
                          enabledBorder: UnderlineInputBorder(
                            borderSide: BorderSide(
                              color: _hata ? Renk.kizil : Renk.sonuk,
                              width: 1.5,
                            ),
                          ),
                          focusedBorder: UnderlineInputBorder(
                            borderSide: BorderSide(
                              color: _hata
                                  ? Renk.kizil
                                  : const Color(0xFFA98BF2),
                              width: 2,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      _a.suffixes[i],
                      style: yazi(20, k: 650, renk: Renk.ikinci),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
        SizedBox(
          height: 38,
          child: Align(
            alignment: AlignmentDirectional.centerStart,
            child: _hata
                ? Text(
                    context.m(
                      '${u.formatHeight(50)} ile ${u.formatHeight(250)} arasında bir boy yaz',
                      'Enter a height between {0} and {1}',
                      [u.formatHeight(50), u.formatHeight(250)],
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: yazi(14, k: 600, renk: Renk.kizil),
                  )
                : null,
          ),
        ),
        AnaDugme(context.m('Tamam', 'OK'), dokun: _tamam),
      ],
    );
  }
}

/// Gün seçtirir: 2020'den bugüne. Ölçüm olan günlerin altında çizgi durur.
Future<DateTime?> gunSec(BuildContext context, DateTime secili) =>
    yaprakAc<DateTime>(context, yap: (_) => _Takvim(secili));

class _Takvim extends StatefulWidget {
  final DateTime secili;
  const _Takvim(this.secili);
  @override
  State<_Takvim> createState() => _TakvimState();
}

class _TakvimState extends State<_Takvim> {
  static const _ilkYil = 2020;
  late DateTime _ay = DateTime(widget.secili.year, widget.secili.month);
  bool _yilSec = false;

  @override
  Widget build(BuildContext context) {
    final p = context.read<AppProvider>();
    final olcum = {for (final r in p.heightRecords) r.date: r.height};
    final n = DateTime.now();
    final buAy = DateTime(n.year, n.month);
    final ilk = DateTime(_ilkYil);
    // Pazartesi başlar.
    final bos = _ay.weekday - 1;
    final gunler = DateTime(_ay.year, _ay.month + 1, 0).day;
    final ayAdi = gunAy(context, _ay).replaceAll(RegExp(r'[\d ]'), '');

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Basilir(
                dokun: () => setState(() => _yilSec = !_yilSec),
                etiket: '$ayAdi ${_ay.year}',
                child: SizedBox(
                  height: 44,
                  child: Row(
                    children: [
                      Text('$ayAdi ${_ay.year}', style: baslik(25)),
                      const SizedBox(width: 6),
                      AnimatedRotation(
                        turns: _yilSec ? .5 : 0,
                        duration: Hareket.kisa,
                        child: const Simge(
                          Cizim.asagi,
                          boy: 20,
                          renk: Renk.ikinci,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            IkinciDugme(
              null,
              simge: Simge(
                Cizim.geri,
                boy: 20,
                kalin: 2.2,
                renk: _ay.isAfter(ilk) ? Renk.kemik : Renk.sonuk,
              ),
              en: 44,
              etiket: context.m('Önceki ay', 'Previous month'),
              dokun: _ay.isAfter(ilk) ? () => _ayGit(-1) : null,
            ),
            const SizedBox(width: 8),
            IkinciDugme(
              null,
              simge: Simge(
                Cizim.ileri,
                boy: 20,
                kalin: 2.2,
                renk: _ay.isBefore(buAy) ? Renk.kemik : Renk.sonuk,
              ),
              en: 44,
              etiket: context.m('Sonraki ay', 'Next month'),
              dokun: _ay.isBefore(buAy) ? () => _ayGit(1) : null,
            ),
          ],
        ),
        const SizedBox(height: 14),
        if (_yilSec)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (var y = n.year; y >= _ilkYil; y--)
                  Secenek(
                    '$y',
                    secili: y == _ay.year,
                    dokun: () => setState(() {
                      final a = DateTime(y, _ay.month);
                      _ay = a.isAfter(buAy) ? buAy : a;
                      _yilSec = false;
                    }),
                  ),
              ],
            ),
          )
        else ...[
          Row(
            children: [
              for (var i = 1; i <= 7; i++)
                Expanded(
                  child: Text(
                    context
                        .m('Pt Sa Ça Pe Cu Ct Pz', 'Mo Tu We Th Fr Sa Su')
                        .split(' ')[i - 1],
                    textAlign: TextAlign.center,
                    style: yazi(13, k: 600, renk: Renk.sonuk),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 4),
          for (var h = 0; h * 7 < bos + gunler; h++)
            Row(
              children: [
                for (var i = 0; i < 7; i++)
                  Expanded(
                    child: _gun(context, h * 7 + i - bos + 1, gunler, n, olcum),
                  ),
              ],
            ),
        ],
        const SizedBox(height: 12),
        IkinciDugme(
          context.m('Bugün', 'Today'),
          genis: true,
          yuk: 50,
          punto: 16,
          dokun: () => Navigator.pop(context, DateTime(n.year, n.month, n.day)),
        ),
      ],
    );
  }

  void _ayGit(int k) => setState(() => _ay = DateTime(_ay.year, _ay.month + k));

  Widget _gun(
    BuildContext context,
    int g,
    int gunler,
    DateTime n,
    Map<String, double> olcum,
  ) {
    if (g < 1 || g > gunler) return const SizedBox(height: 46);
    final t = DateTime(_ay.year, _ay.month, g);
    final ileri = t.isAfter(n);
    final k = gunAnahtari(t);
    final se = k == gunAnahtari(widget.secili);
    final var_ = olcum.containsKey(k);
    return Basilir(
      dokun: ileri ? null : () => Navigator.pop(context, t),
      etiket: gunAy(context, t),
      secili: se,
      child: SizedBox(
        height: 46,
        child: Center(
          child: Container(
            width: 40,
            height: 40,
            alignment: Alignment.center,
            decoration: se
                ? BoxDecoration(
                    color: Renk.mor,
                    borderRadius: BorderRadius.circular(12),
                  )
                : null,
            child: Stack(
              fit: StackFit.expand,
              alignment: Alignment.center,
              children: [
                Center(
                  child: Text(
                    '$g',
                    style: yazi(
                      16,
                      k: se || var_ ? 750 : 520,
                      renk: ileri
                          ? Renk.sonuk.withValues(alpha: .4)
                          : se
                          ? Colors.white
                          : Renk.kemik,
                      sat: 1,
                    ),
                  ),
                ),
                if (var_)
                  Positioned(
                    bottom: 5,
                    left: 12,
                    right: 12,
                    child: Container(
                      height: 2.4,
                      color: se ? Colors.white : Renk.lila,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
