import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/app_provider.dart';
import '../yollar.dart';
import 'tur.dart';

bool _acik = false;

/// Turu elle yeniden başlatır: Bugün'e döner, tur katmanı en üste çizilir.
/// Ayrı bir yol olarak açılır ki geri tuşu uygulamadan çıkmasın, turu bitirsin.
void turuAc(BuildContext context) {
  if (_acik) return;
  _acik = true;
  final n = Navigator.of(context);
  final p = context.read<AppProvider>();
  sekmeyeGit(context, 0);
  // Sayfa kapanma hareketi bitince başlasın ki işaret ettiği yerler otursun.
  Future<void>.delayed(const Duration(milliseconds: 520), () async {
    if (!n.mounted) {
      _acik = false;
      return;
    }
    await n.push<void>(
      PageRouteBuilder<void>(
        opaque: false,
        transitionDuration: Duration.zero,
        reverseTransitionDuration: Duration.zero,
        pageBuilder: (c, _, _) => Material(
          type: MaterialType.transparency,
          child: TurKatmani(
            bitti: () {
              final r = ModalRoute.of(c);
              if (r != null && r.isCurrent) n.pop();
            },
          ),
        ),
      ),
    );
    _acik = false;
    sekme.value = 0;
    p.markV3TourSeen();
    p.completeTour();
  });
}
