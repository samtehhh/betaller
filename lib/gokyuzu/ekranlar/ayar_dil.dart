import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../l10n/app_localizations.dart';
import '../../providers/app_provider.dart';
import '../../services/notification_service.dart';
import '../../utils/app_languages.dart';
import '../parcalar.dart';
import '../tema.dart';

/// Dilin Türkçe ve İngilizce adı: arama iki dilde de bulsun.
const _adlar = {
  'en': 'İngilizce English',
  'tr': 'Türkçe Turkish',
  'de': 'Almanca German',
  'fr': 'Fransızca French',
  'es': 'İspanyolca Spanish',
  'it': 'İtalyanca Italian',
  'pt': 'Portekizce Portuguese',
  'nl': 'Hollandaca Felemenkçe Dutch',
  'pl': 'Lehçe Polish',
  'sv': 'İsveççe Swedish',
  'ru': 'Rusça Russian',
  'ar': 'Arapça Arabic',
  'hi': 'Hintçe Hindi',
  'id': 'Endonezce Indonesian',
  'ms': 'Malayca Malay',
  'vi': 'Vietnamca Vietnamese',
  'th': 'Tayca Thai',
  'ja': 'Japonca Japanese',
  'ko': 'Korece Korean',
  'zh': 'Çince Chinese',
};

String _sade(String s) {
  const kimden = 'İIıçğöşüáàâãéèêíîñóôõúûł';
  const kime = 'iiicgosuaaaaeeeiinooouul';
  final b = StringBuffer();
  for (final c in s.characters) {
    final i = kimden.indexOf(c);
    b.write(i >= 0 ? kime[i] : c.toLowerCase());
  }
  final t = b.toString();
  final son = StringBuffer();
  for (final c in t.characters) {
    final i = kimden.indexOf(c);
    son.write(i >= 0 ? kime[i] : c);
  }
  return son.toString();
}

Future<void> dilYapragi(BuildContext context) => yaprakAc(
  context,
  baslikYazi: AppLocalizations.of(context)!.selectLanguage,
  yap: (_) => const _Diller(),
);

class _Diller extends StatefulWidget {
  const _Diller();
  @override
  State<_Diller> createState() => _DillerState();
}

class _DillerState extends State<_Diller> {
  final _ara = TextEditingController();

  @override
  void dispose() {
    _ara.dispose();
    super.dispose();
  }

  Future<void> _sec(Locale? yeni) async {
    final p = context.read<AppProvider>();
    FocusScope.of(context).unfocus();
    await WidgetsBinding.instance.endOfFrame;
    // "Telefonun dili" bugünkü dile sabitlenir; veri katmanı boş dil tutmuyor.
    final d =
        yeni ??
        matchAppLocale(WidgetsBinding.instance.platformDispatcher.locale) ??
        const Locale('en');
    if (mounted) Navigator.pop(context);
    p.setLocale(d);
    // Kurulu bildirimler eski dilde kalmasın.
    try {
      await NotificationService().scheduleReminders(
        p.reminders,
        lookupAppLocalizations(p.effectiveLocale),
        context: p.reminderContext,
      );
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    final p = context.watch<AppProvider>();
    final q = _sade(_ara.text.trim());
    final secili = appLanguageFor(p.effectiveLocale);
    final l = [
      for (final d in appLanguages)
        if (q.isEmpty ||
            _sade(
              '${d.nativeName} ${_adlar[d.locale.languageCode] ?? ''}',
            ).contains(q))
          d,
    ];
    final telefon = appLanguageFor(
      WidgetsBinding.instance.platformDispatcher.locale,
    );
    final yuk = MediaQuery.sizeOf(context).height * .5;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        YaziAlani(
          denetci: _ara,
          ipucu: context.m('Dil ara', 'Search languages'),
          degis: (_) => setState(() {}),
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: yuk,
          child: l.isEmpty
              ? Padding(
                  padding: const EdgeInsets.only(top: 22),
                  child: Text(
                    context.m(
                      'Bu dil henüz yok',
                      'We don\'t have that language yet',
                    ),
                    style: ince(16),
                  ),
                )
              : ListView(
                  padding: EdgeInsets.zero,
                  children: [
                    if (q.isEmpty)
                      Satir(
                        ad: context.m('Telefonun dili', 'Phone language'),
                        alt: telefon?.nativeName ?? 'English',
                        dokun: () => unawaited(_sec(null)),
                      ),
                    for (final d in l)
                      Satir(
                        ad: d.nativeName,
                        enAz: 54,
                        cizgi: true,
                        son: d == secili
                            ? const Simge(
                                Cizim.tik,
                                boy: 22,
                                kalin: 2.6,
                                renk: Renk.lila,
                              )
                            : null,
                        dokun: () => unawaited(_sec(d.locale)),
                      ),
                  ],
                ),
        ),
      ],
    );
  }
}
