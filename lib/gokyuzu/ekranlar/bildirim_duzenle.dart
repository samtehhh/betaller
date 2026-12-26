import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/reminder.dart';
import '../../providers/app_provider.dart';
import '../../utils/haptics.dart';
import '../eylem.dart';
import '../gun.dart';
import '../parcalar.dart';
import '../tema.dart';
import 'bildirim.dart';
import 'bildirim_saat.dart';

String gunKisa(BuildContext c, int g) => GunSecici.kisa(c, g);

/// Değişikliği yazar ve bildirimleri yeniden kurar.
Future<void> hatirlatmaYaz(BuildContext context, Reminder r) async {
  context.read<AppProvider>().updateReminder(r);
  await hatirlaticilariKur(context);
}

/// Bildirimler kapalıyken bir hatırlatma açılırsa önce izin istenir.
Future<void> _izinleKur(BuildContext context) async {
  if (bildirimAcik.value) return hatirlaticilariKur(context);
  final oldu = await bildirimleriAc(context, true);
  if (!oldu && context.mounted) {
    haberVer(
      context,
      context.m(
        'Kaydedildi. Çalması için telefon ayarlarından izin ver.',
        'Saved. Allow notifications in your phone settings to hear it.',
      ),
      alt: 28,
    );
  }
}

Future<void> hatirlatmaEkle(BuildContext context) async {
  final p = context.read<AppProvider>();
  final n = TimeOfDay.now();
  final y = await _duzenleyici(
    context,
    Reminder(
      id: 'custom_${DateTime.now().millisecondsSinceEpoch}',
      category: 'custom',
      hour: (n.hour + 1) % 24,
      minute: 0,
    ),
    yeni: true,
  );
  if (y == null || !context.mounted) return;
  p.addReminder(y);
  haberVer(
    context,
    context.m(
      '${hatirlatmaAdi(context, y)}, ${y.timeLabel}\'${_ek(y)} hatırlatacağız',
      'We\'ll remind you at {0}',
      [y.timeLabel],
    ),
    alt: 28,
  );
  await _izinleKur(context);
}

String _ek(Reminder r) => sayiEki(r.minute == 0 ? r.hour : r.minute);

Future<void> hatirlatmaDuzenle(BuildContext context, Reminder r) async {
  final p = context.read<AppProvider>();
  final y = await _duzenleyici(context, r);
  if (y == null || !context.mounted) return;
  p.updateReminder(y);
  haberVer(
    context,
    '${hatirlatmaAdi(context, y)}: ${y.timeLabel}, '
    '${kucukBas(hatirlatmaGunleri(context, y), context)}',
    alt: 28,
  );
  await _izinleKur(context);
}

Future<bool> hatirlatmaSil(BuildContext context, Reminder r) async {
  final p = context.read<AppProvider>();
  final evet = await onayAl(
    context,
    soru: context.m(
      '"${hatirlatmaAdi(context, r)}" silinsin mi?',
      'Delete "{0}"?',
      [hatirlatmaAdi(context, r)],
    ),
    evet: context.m('Sil', 'Delete'),
    sil: true,
  );
  if (!evet || !context.mounted) return false;
  p.deleteReminder(r.id);
  await hatirlaticilariKur(context);
  return true;
}

Future<Reminder?> _duzenleyici(
  BuildContext context,
  Reminder r, {
  bool yeni = false,
}) => yaprakAc<Reminder>(
  context,
  baslikYazi: yeni
      ? context.m('Ne hatırlatalım?', 'What should we remind you of?')
      : r.isCustom
      ? null
      : hatirlatmaAdi(context, r),
  yap: (_) => _Duzenleyici(r, yeni: yeni),
);

class _Duzenleyici extends StatefulWidget {
  final Reminder r;
  final bool yeni;
  const _Duzenleyici(this.r, {required this.yeni});
  @override
  State<_Duzenleyici> createState() => _DuzenleyiciState();
}

class _DuzenleyiciState extends State<_Duzenleyici> {
  late final _dk = ValueNotifier(widget.r.hour * 60 + widget.r.minute);
  late final _ad = TextEditingController(text: widget.r.label);
  late Set<int> _gun = widget.r.isDaily
      ? {1, 2, 3, 4, 5, 6, 7}
      : widget.r.weekdays.toSet();

  @override
  void dispose() {
    _dk.dispose();
    _ad.dispose();
    super.dispose();
  }

  Future<void> _kapat(Reminder? r) async {
    FocusScope.of(context).unfocus();
    await WidgetsBinding.instance.endOfFrame;
    if (mounted) Navigator.pop(context, r);
  }

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      if (widget.r.isCustom) ...[
        YaziAlani(
          denetci: _ad,
          ipucu: context.m('Vitamin, maç, esneme', 'Vitamins, match, stretch'),
          enCok: 40,
        ),
        const SizedBox(height: 20),
      ],
      SaatSecici(_dk),
      const SizedBox(height: 20),
      GunSecici(secili: _gun, degis: (g) => setState(() => _gun = g)),
      const SizedBox(height: 20),
      AnaDugme(
        context.m('Kaydet', 'Save'),
        dokun: () => _kapat(
          widget.r.copyWith(
            hour: _dk.value ~/ 60,
            minute: _dk.value % 60,
            weekdays: _gun.length == 7 ? const [] : (_gun.toList()..sort()),
            label: _ad.text.trim(),
            enabled: true,
          ),
        ),
      ),
      if (widget.r.isCustom && !widget.yeni) ...[
        const SizedBox(height: 6),
        Basilir(
          etiket: context.m('Sil', 'Delete'),
          dokun: () async {
            if (await hatirlatmaSil(context, widget.r)) await _kapat(null);
          },
          child: SizedBox(
            height: 48,
            child: Center(
              child: Text(
                context.m('Hatırlatmayı sil', 'Delete reminder'),
                style: yazi(16, k: 600, renk: Renk.kizil),
              ),
            ),
          ),
        ),
      ],
    ],
  );
}

/// Saat başta, ad ve günler ortada, anahtar sonda. Kendi yazdıkları sola
/// kaydırılınca silinir.
class HatirlatmaSatiri extends StatelessWidget {
  final Reminder r;
  final bool soluk;
  final bool cizgi;
  const HatirlatmaSatiri(
    this.r, {
    super.key,
    this.soluk = false,
    this.cizgi = false,
  });

  @override
  Widget build(BuildContext context) {
    final satir = Container(
      constraints: const BoxConstraints(minHeight: 72),
      decoration: cizgi
          ? const BoxDecoration(
              border: Border(top: BorderSide(color: Color(0x12FFECD6))),
            )
          : null,
      child: Row(
        children: [
          Expanded(
            child: Basilir(
              dokun: () => hatirlatmaDuzenle(context, r),
              etiket: '${hatirlatmaAdi(context, r)} ${r.timeLabel}',
              gomul: 1,
              child: AnimatedOpacity(
                duration: Hareket.kisa,
                opacity: soluk || !r.enabled ? .45 : 1,
                child: Row(
                  children: [
                    SizedBox(
                      width: saatEni(context),
                      child: Text(r.timeLabel, style: dar(28)),
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              context.sayi(hatirlatmaAdi(context, r)),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: yazi(16, k: 600, sat: 1.2),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              context.sayi(hatirlatmaGunleri(context, r)),
                              style: ince(14),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(width: 6),
          Anahtar(
            acik: r.enabled && !soluk,
            etiket: hatirlatmaAdi(context, r),
            degis: (v) async {
              final p = context.read<AppProvider>();
              // Ana anahtar kapalıyken dokunan, bu hatırlatmayı istiyordur.
              p.updateReminder(r.copyWith(enabled: soluk || v));
              await _izinleKur(context);
            },
          ),
        ],
      ),
    );
    if (!r.isCustom) return satir;
    return Dismissible(
      key: ValueKey(r.id),
      direction: DismissDirection.endToStart,
      confirmDismiss: (_) => hatirlatmaSil(context, r),
      onUpdate: (d) {
        if (d.reached && !d.previousReached) Haptics.warning();
      },
      background: Align(
        alignment: AlignmentDirectional.centerEnd,
        child: Padding(
          padding: const EdgeInsetsDirectional.only(end: 14),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Simge(Cizim.cop, boy: 22, renk: Renk.kizil),
              const SizedBox(width: 8),
              Text(
                context.m('Sil', 'Delete'),
                style: yazi(15, k: 650, renk: Renk.kizil),
              ),
            ],
          ),
        ),
      ),
      child: satir,
    );
  }
}
