import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../l10n/app_localizations.dart';
import '../../providers/app_provider.dart';
import '../../screens/onboarding_screen.dart';
import '../../services/notification_service.dart';
import '../../utils/haptics.dart';
import '../baglanti.dart';
import '../depo.dart';
import '../eylem.dart';
import '../parcalar.dart';
import '../tema.dart';
import 'okuma_depo.dart';
import '../gun.dart';

/// Önce ne silineceğini kendi sayılarıyla söyler, sonra basılı tutturur.
Future<void> veriSifirla(BuildContext context) async {
  final p = context.read<AppProvider>();
  final ne = <String>[
    if (p.heightRecords.isNotEmpty)
      context.m('${p.heightRecords.length} ölçümün', '{0} height readings', [
        p.heightRecords.length,
      ]),
    if (p.progressPhotos.isNotEmpty)
      context.m('${p.progressPhotos.length} fotoğrafın', '{0} photos', [
        p.progressPhotos.length,
      ]),
    if (p.completedProgramDays.isNotEmpty)
      context.m(
        'programda bitirdiğin ${p.completedProgramDays.length} gün',
        '{0} finished program days',
        [p.completedProgramDays.length],
      ),
    if (p.bestStreak > 0)
      context.m(
        '${p.bestStreak} günlük en uzun serin',
        'your {0} day best streak',
        [p.bestStreak],
      ),
  ];
  final devam = await onayAl(
    context,
    soru: context.m('Her şeyi silmek istiyor musun?', 'Delete everything?'),
    aciklama: [
      if (ne.isNotEmpty) '${_say(context, ne)}.',
      context.m(
        'Silinince geri gelmez. Pro\'n, dilin ve birimlerin kalır.',
        'This can\'t be undone. Your Pro, language and units stay.',
      ),
    ].join('\n\n'),
    evet: context.m('Devam et', 'Continue'),
    hayir: context.m('Vazgeç', 'Cancel'),
    sil: true,
  );
  if (!devam || !context.mounted) return;
  final sil = await yaprakAc<bool>(
    context,
    baslikYazi: context.m('Son adım', 'Last step'),
    altYazi: context.m(
      'Silmek için düğmeyi dolana kadar basılı tut.',
      'Hold the button until it fills up.',
    ),
    yap: (c) => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        BasiliTut(
          yazi_: c.m('Basılı tut ve sil', 'Hold to delete'),
          bitti: () => Navigator.pop(c, true),
        ),
        const SizedBox(height: 6),
        VazgecDugmesi(
          yazi_: c.m('Vazgeç', 'Cancel'),
          dokun: () => Navigator.pop(c, false),
        ),
      ],
    ),
  );
  if (sil != true || !context.mounted) return;
  await hesabiSil(context);
}

String _say(BuildContext c, List<String> l) {
  final s = l.length == 1
      ? l.first
      : '${l.sublist(0, l.length - 1).join(virgul(c))}${c.m(' ve ', ' and ')}${l.last}';
  return c.m('$s silinecek', 'This removes {0}', [s]);
}

/// Hesabı, dosyaları ve kurulu bildirimleri siler; başlangıç sorularını açar.
Future<void> hesabiSil(BuildContext context, {bool sorular = true}) async {
  final p = context.read<AppProvider>();
  final l = AppLocalizations.of(context)!;
  final n = Navigator.of(context);
  final foto = [
    for (final f in [...p.progressPhotos, ...p.postureAnalyses])
      '${f['path'] ?? ''}',
  ];
  if (sorular) {
    unawaited(
      n.pushAndRemoveUntil(
        MaterialPageRoute<void>(
          builder: (_) =>
              YeniArayuz.baslangic?.call() ?? const OnboardingScreen(),
        ),
        (_) => false,
      ),
    );
  }
  await p.resetAllData();
  await Depo.i.sifirla(denemeKalsin: p.isPremium);
  await Okunan.i.sil();
  for (final y in foto) {
    try {
      if (y.isNotEmpty) await File(y).delete();
    } catch (_) {}
  }
  try {
    await NotificationService().setEnabled(false, l);
    // Hepsi silindi; abonelik sürüyorsa ilk ödemeden önceki haber geri kurulur.
    await denemeHaberiKur(l, izinli: true);
  } catch (_) {}
  bildirimAcik.value = false;
}

/// 1,6 saniye basılı tutunca çalışan kızıl düğme; bırakınca geri boşalır.
class BasiliTut extends StatefulWidget {
  final String yazi_;
  final VoidCallback bitti;
  const BasiliTut({super.key, required this.yazi_, required this.bitti});
  @override
  State<BasiliTut> createState() => _BasiliTutState();
}

class _BasiliTutState extends State<BasiliTut>
    with SingleTickerProviderStateMixin {
  int _dilim = 0;
  late final AnimationController _c =
      AnimationController(
          vsync: this,
          duration: const Duration(milliseconds: 1600),
          reverseDuration: const Duration(milliseconds: 260),
        )
        ..addListener(() {
          final d = (_c.value * 8).floor();
          if (d > _dilim) Haptics.select();
          _dilim = d;
        })
        ..addStatusListener((s) {
          if (s == AnimationStatus.completed) {
            Haptics.warning();
            widget.bitti();
          }
        });

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    label: widget.yazi_,
    onLongPress: widget.bitti,
    child: Listener(
      onPointerDown: (_) => _c.forward(),
      onPointerUp: (_) => _c.isCompleted ? null : _c.reverse(),
      onPointerCancel: (_) => _c.isCompleted ? null : _c.reverse(),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(Olcu.dugmeKose),
        child: SizedBox(
          height: 60,
          child: Stack(
            fit: StackFit.expand,
            children: [
              const ColoredBox(color: Color(0xFF33262A)),
              AnimatedBuilder(
                animation: _c,
                builder: (_, _) => FractionallySizedBox(
                  alignment: AlignmentDirectional.centerStart,
                  widthFactor: _c.value,
                  child: const ColoredBox(color: Color(0xFFA8483B)),
                ),
              ),
              Center(
                child: ExcludeSemantics(
                  child: Text(
                    context.sayi(widget.yazi_),
                    style: yazi(17, k: 700),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
