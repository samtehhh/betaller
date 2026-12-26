import 'package:flutter/material.dart';

import '../parcalar.dart';
import '../tema.dart';
import 'durum.dart';
import 'ortak.dart';
import 'sayfa_neden.dart';
import 'sayfa_neden_simge.dart';
import 'sonuc_direk.dart';
import '../../utils/num_format.dart';

/// "Planın, tamamen sana göre": bugünkü boydan hayaldekine direk, kişinin
/// sebebi, engelleri ve her birinin karşılığı.
class PlanSayfasi extends StatelessWidget {
  final BaslangicDurum d;
  const PlanSayfasi(this.d, {super.key});

  @override
  Widget build(BuildContext context) {
    final l = d.l;
    final hayal = d.hayalBoy > d.boy;
    final neden = d.nedenler.firstOrNull;
    // En çok üç engel: ilk söylenen en üstte.
    final engeller = d.engeller.take(3).toList();
    final fark = d.hayalInc == d.inc
        ? d.hayalFarki
        : d.inc
        ? '${((d.hayalBoy - d.boy) / 2.54).round()}\u00A0in'
        : '${d.hayalBoy - d.boy}\u00A0${birimL('cm')}';
    return SoruSayfasi(
      baslik_: l.obBuiltTitle,
      ara: kisaEkran(context) ? 8 : 14,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (hayal)
            BoyDiregi(
              simdi: DirekIzi(
                cm: d.boy.toDouble(),
                ad: cumle(context, l.silNow),
                deger: d.boyYaz(d.boy),
              ),
              ust: DirekIzi(
                cm: d.hayalBoy.toDouble(),
                ad: l.obBuiltGoal,
                deger: d.boyYaz(d.hayalBoy),
              ),
              fark: '+$fark',
              inc: d.inc,
              yuk: kisaEkran(context) ? 256 : 292,
              punto: 72,
            ),
          SizedBox(height: hayal ? 14 : 18),
          Text(context.sayi(l.obBuiltChip), style: baslik(22)),
          const SizedBox(height: 6),
          if (neden != null)
            _Cevap(id: neden, ust: l.obBuiltReason, metin: nedenAdi(l, neden)),
          if (d.ilkIs.isNotEmpty) ...[
            if (neden != null) const _Cizgi(),
            _Cevap(
              id: d.ilkIs,
              ust: l.obBuiltWhen,
              metin: ilkIsAdi(l, d.ilkIs),
            ),
          ],
          if (engeller.isNotEmpty) ...[
            const SizedBox(height: 26),
            Text(context.sayi(l.obBuiltBlockers), style: baslik(22)),
            const SizedBox(height: 6),
            for (final (i, id) in engeller.indexed) ...[
              if (i > 0) const _Cizgi(),
              _Cevap(
                id: id,
                ust: engelAdi(l, id),
                metin: engelCozumu(l, id),
                tik: true,
              ),
            ],
          ],
          const SizedBox(height: 10),
        ],
      ),
    );
  }
}

class _Cizgi extends StatelessWidget {
  const _Cizgi();
  @override
  Widget build(BuildContext context) => const SizedBox(
    height: 1,
    width: double.infinity,
    child: ColoredBox(color: Color(0x1FF1EADD)),
  );
}

/// Kişinin cevabı ya da engeli; altında asıl söz.
class _Cevap extends StatelessWidget {
  final String id, ust, metin;
  final bool tik;
  const _Cevap({
    required this.id,
    required this.ust,
    required this.metin,
    this.tik = false,
  });

  @override
  Widget build(BuildContext context) => MergeSemantics(
    child: Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          nedenSimgesi(id, renk: const Color(0xFFC9C5BC), boy: 24),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(context.sayi(ust), style: ince(14.5)),
                const SizedBox(height: 1),
                Text(context.sayi(metin), style: yazi(16.5, k: 680, sat: 1.25)),
              ],
            ),
          ),
          if (tik) ...[
            const SizedBox(width: 12),
            const Simge(Cizim.tik, boy: 21, kalin: 2.6, renk: Renk.lila),
          ],
        ],
      ),
    ),
  );
}
