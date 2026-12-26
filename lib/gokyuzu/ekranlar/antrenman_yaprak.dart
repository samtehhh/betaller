import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../utils/daily_targets.dart';
import '../../utils/exercise_guides.dart';
import '../parcalar.dart';
import '../tema.dart';
import 'antrenman_motor.dart';
import 'plan_parca.dart';

/// Son üç saniyenin sesi; seçim telefonda kalır.
class AntrenmanSesi {
  AntrenmanSesi._();
  static const _anahtar = 'gokyuzu_antrenman_ses';
  static final acik = ValueNotifier<bool>(true);

  static Future<void> oku() async {
    try {
      final p = await SharedPreferences.getInstance();
      acik.value = p.getBool(_anahtar) ?? true;
    } catch (_) {}
  }

  static Future<void> yaz(bool v) async {
    acik.value = v;
    try {
      final p = await SharedPreferences.getInstance();
      await p.setBool(_anahtar, v);
    } catch (_) {}
  }
}

enum Cikis { cik, bitir }

/// Çıkarken sorulan yaprak. Kapanırsa (null) antrenman sürer.
Future<Cikis?> cikisYapragi(
  BuildContext context, {
  required int biten,
}) => yaprakAc<Cikis>(
  context,
  baslikYazi: context.m('Antrenmanı bırakıyor musun?', 'Leave the workout?'),
  altYazi: biten == 0
      ? context.m(
          'Bu hareketi bitirmedin, işaretlenmeyecek.',
          'You have not finished this move, so it will not be ticked.',
        )
      : context.m(
          'Bitirdiğin $biten hareket işaretli kalır. Döndüğünde sıradakinden başlarsın.',
          biten == 1
              ? 'The move you finished stays ticked. You will pick up at the next one.'
              : 'The {0} moves you finished stay ticked. You will pick up at the next one.',
          [biten],
        ),
  yap: (c) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      AnaDugme(c.m('Devam et', 'Keep going'), dokun: () => Navigator.pop(c)),
      const SizedBox(height: 10),
      IkinciDugme(
        biten > 0 ? c.m('Burada bitir', 'Finish here') : c.m('Çık', 'Leave'),
        yuk: 56,
        punto: 17,
        kose: Olcu.dugmeKose,
        genis: true,
        yuz: const Color(0xFF343D4C),
        dokun: () => Navigator.pop(c, biten > 0 ? Cikis.bitir : Cikis.cik),
      ),
      if (biten > 0) ...[
        const SizedBox(height: 6),
        VazgecDugmesi(
          yazi_: c.m('Çık', 'Leave'),
          dokun: () => Navigator.pop(c, Cikis.cik),
        ),
      ],
    ],
  ),
);

/// Antrenmanın hareketleri. Dokunulan hareketin sırası döner.
Future<int?> hareketListesi(BuildContext context, AntrenmanMotoru m) =>
    yaprakAc<int>(
      context,
      baslikYazi: context.m('Bu antrenman', 'This workout'),
      altYazi: hareketDakika(context, m.hareketler),
      yap: (c) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (var i = 0; i < m.hareketler.length; i++)
            Satir(
              cizgi: i > 0,
              enAz: 74,
              bas: HareketKare(m.hareketler[i].routineId),
              ad: hareketAdi(c, m.hareketler[i].routineId),
              alt: dozYaz(c, m.hareketler[i]),
              son: i == m.sira
                  ? Text(
                      c.m('Şimdi', 'Now'),
                      style: yazi(15, k: 700, renk: Renk.lila),
                    )
                  : m.biten.contains(m.hareketler[i].routineId)
                  ? const Tik(acik: true, boy: 24)
                  : null,
              dokun: () => Navigator.pop(c, i),
            ),
          const SizedBox(height: 6),
          ValueListenableBuilder<bool>(
            valueListenable: AntrenmanSesi.acik,
            builder: (c, v, _) => Satir(
              cizgi: true,
              bas: SizedBox(
                width: 48,
                child: Center(
                  child: Simge(
                    v ? Cizim.ses : Cizim.sesKapali,
                    renk: Renk.ikinci,
                  ),
                ),
              ),
              ad: c.m('Son 3 saniyede ses', 'Sound in the last 3 seconds'),
              son: Anahtar(
                acik: v,
                degis: AntrenmanSesi.yaz,
                etiket: c.m('Ses', 'Sound'),
              ),
            ),
          ),
        ],
      ),
    );

/// Hareketin adımları, sık hataları ve ipucu.
Future<void> nasilYapragi(BuildContext context, MoveDose m) {
  final g = exerciseGuide(
    m.routineId,
    moveTextKey(Localizations.localeOf(context)),
  );
  return yaprakAc(
    context,
    baslikYazi: hareketAdi(context, m.routineId),
    altYazi: dozYaz(context, m),
    yap: (c) => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (g != null) ...[
          for (var i = 0; i < g.steps.length; i++)
            Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 34,
                    child: Text(
                      context.sayi('${i + 1}'),
                      style: dar(27, g: 70),
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 2),
                      child: Text(
                        context.sayi(g.steps[i]),
                        style: yazi(16.5, k: 500, sat: 1.35),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          if (g.mistakes.isNotEmpty) ...[
            const SizedBox(height: 10),
            Text(c.m('Böyle yapma', 'Avoid this'), style: baslik(20)),
            const SizedBox(height: 8),
            for (final h in g.mistakes)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(
                      width: 34,
                      child: Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: Padding(
                          padding: EdgeInsets.only(top: 2),
                          child: Simge(
                            Cizim.kapat,
                            boy: 18,
                            kalin: 2.4,
                            renk: Renk.toprak,
                          ),
                        ),
                      ),
                    ),
                    Expanded(child: Text(context.sayi(h), style: ince(16))),
                  ],
                ),
              ),
          ],
          if (g.tip.isNotEmpty) ...[
            const SizedBox(height: 10),
            Text(context.sayi(g.tip), style: yazi(16, k: 560, sat: 1.38)),
          ],
        ],
        const SizedBox(height: 18),
        IkinciDugme(
          c.m('Tamam', 'Got it'),
          yuk: 52,
          punto: 16,
          kose: Olcu.dugmeKose,
          genis: true,
          yuz: const Color(0xFF343D4C),
          dokun: () => Navigator.pop(c),
        ),
      ],
    ),
  );
}
