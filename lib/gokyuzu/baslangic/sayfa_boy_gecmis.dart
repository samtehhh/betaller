import 'package:flutter/material.dart';

import '../parcalar.dart';
import '../tema.dart';
import 'durum.dart';
import 'ortak.dart';
import 'sayfa_boy_direk.dart';

/// Geçmiş boylar: yaş yaş geriye gidilir, girilen her boy direkte çizgi
/// olarak kalır ve yaşının yanında yazar.
Widget gecmisSayfasi(BaslangicDurum d) =>
    Builder(builder: (context) => _sayfa(context, d));

Widget _sayfa(BuildContext context, BaslangicDurum d) {
  final l = d.l;
  if (d.yaslar.isEmpty) {
    return SoruSayfasi(baslik_: l.obPastHeightsTitle, child: const SizedBox());
  }
  final yas = d.gecmisYas;
  int birime(double cm) => d.inc ? BaslangicDurum.cmdenInc(cm) : cm.round();
  double izYeri(double cm) => d.inc ? cm / 2.54 : cm;
  return SoruSayfasi(
    baslik_: l.obPastHeightsTitle,
    altParca: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Text(
            context.sayi(l.obPastHeightsSubPart1),
            style: yazi(16, k: 500, renk: const Color(0xFFE3DCCF), sat: 1.35),
          ),
        ),
        const SizedBox(width: 12),
        IkinciDugme(l.obSkipAll, dokun: d.yaslariAtla),
      ],
    ),
    kayar: false,
    dip: _Dugmeler(d),
    child: Sigar(
      enAz: 330,
      child: BoyAleti(
        deger: birime(d.gecmisBoy),
        enAz: d.inc ? BaslangicDurum.cmdenInc(kGecmisCm.$1) : kGecmisCm.$1,
        enCok: d.inc ? BaslangicDurum.cmdenInc(kGecmisCm.$2) : kGecmisCm.$2,
        inc: d.inc,
        sec: (v) =>
            d.gecmisSec((d.inc ? BaslangicDurum.incdenCm(v) : v).toDouble()),
        etiket: l.obHowTallAtAge('$yas'),
        uzunKol: true,
        sayiUst: 48,
        izler: [
          (deger: izYeri(d.boy.toDouble()), ad: l.disciplineToday),
          for (final a in d.yaslar)
            if (a != yas && d.gecmis[a] != null)
              (deger: izYeri(d.gecmis[a]!), ad: l.ageYear(a)),
        ],
        ustu: (y) => [
          PositionedDirectional(
            start: y.yan,
            end: 0,
            top: 0,
            height: 46,
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              child: Text(
                // İki satır sayının üstüne sığsın.
                textScaler: MediaQuery.textScalerOf(
                  context,
                ).clamp(maxScaleFactor: 1.12),
                l.obHowTallAtAge('$yas'),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: yazi(16.5, k: 650, sat: 1.2),
              ),
            ),
          ),
          PositionedDirectional(
            start: y.yan,
            end: 0,
            top: y.kol + 10,
            bottom: -SoruDibi.pay,
            child: _Yaslar(d),
          ),
        ],
      ),
    ),
  );
}

/// Yaşlar yakından uzağa; dokunulan yaşa gidilir.
class _Yaslar extends StatefulWidget {
  final BaslangicDurum d;
  const _Yaslar(this.d);
  @override
  State<_Yaslar> createState() => _YaslarState();
}

class _YaslarState extends State<_Yaslar> {
  static const _satir = 46.0;
  final _k = ScrollController();
  late int _i = widget.d.yasSirasi;

  @override
  void didUpdateWidget(_Yaslar e) {
    super.didUpdateWidget(e);
    if (widget.d.yasSirasi == _i) return;
    _i = widget.d.yasSirasi;
    // Seçili yaş üstten ikinci satırda durur: girilen de sıradaki de görünür.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_k.hasClients) return;
      final y = ((_i - 1) * _satir).clamp(0.0, _k.position.maxScrollExtent);
      widget.d.hareketAz
          ? _k.jumpTo(y)
          : _k.animateTo(y, duration: Hareket.orta, curve: Hareket.agir);
    });
  }

  @override
  void dispose() {
    _k.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final d = widget.d;
    return ListView.builder(
      controller: _k,
      padding: const EdgeInsets.only(bottom: 18),
      itemExtent: _satir,
      itemCount: d.yaslar.length,
      itemBuilder: (_, i) {
        final a = d.yaslar[i], v = d.gecmis[a];
        final secili = i == d.yasSirasi;
        final renk = secili ? Renk.murekkep : Renk.kemik;
        final boy = v == null ? null : d.boyYaz(v);
        return Basilir(
          key: ValueKey('gecmis-yas-$a'),
          etiket: boy == null ? d.l.ageYear(a) : '${d.l.ageYear(a)}, $boy',
          secili: secili,
          dokun: () => d.yasaGit(i),
          child: Container(
            margin: const EdgeInsets.only(top: 2, bottom: 2),
            padding: const EdgeInsets.symmetric(horizontal: 14),
            decoration: secili
                ? BoxDecoration(
                    borderRadius: BorderRadius.circular(Olcu.kucukKose),
                    gradient: const LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Color(0xFFFBF6EC), Color(0xFFE9E0CF)],
                    ),
                  )
                : null,
            child: ExcludeSemantics(
              child: Row(
                children: [
                  Text(
                    d.l.ageYear(a),
                    style: yazi(
                      16,
                      k: secili ? 700 : 560,
                      renk: secili || v != null ? renk : Renk.ikinci,
                      sat: 1.1,
                    ),
                  ),
                  const Spacer(),
                  if (boy != null)
                    Text(boy, style: dar(20, g: 75, renk: renk))
                  else if (d.gecmis.containsKey(a))
                    // Atlanan yaş.
                    Container(
                      width: 14,
                      height: 2,
                      color: secili ? Renk.murekkep : Renk.sonuk,
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _Dugmeler extends StatelessWidget {
  final BaslangicDurum d;
  const _Dugmeler(this.d);
  @override
  Widget build(BuildContext context) {
    final l = d.l;
    return Row(
      children: [
        if (d.yasSirasi > 0) ...[
          IkinciDugme(
            null,
            key: const ValueKey('gecmis-onceki'),
            simge: const Simge(Cizim.geri, boy: 20, kalin: 2.3),
            etiket: MaterialLocalizations.of(context).previousPageTooltip,
            en: 52,
            yuk: 56,
            kose: Olcu.dugmeKose,
            dokun: d.oncekiYas,
          ),
          const SizedBox(width: 8),
        ],
        ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: MediaQuery.sizeOf(context).width * .38,
          ),
          child: IkinciDugme(
            l.obSkip,
            key: const ValueKey('gecmis-atla'),
            yuk: 56,
            punto: 15.5,
            kose: Olcu.dugmeKose,
            dokun: d.yasiAtla,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: AnaDugme(
            d.sonYas ? l.continueBtn : l.obNext,
            key: const ValueKey('gecmis-ileri'),
            dokun: d.yasiOnayla,
          ),
        ),
      ],
    );
  }
}
