import 'dart:async';
import 'dart:io' show Platform;

import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../l10n/app_localizations.dart';
import '../../models/reminder.dart';
import '../../providers/app_provider.dart';
import '../../services/notification_service.dart';
import '../../utils/saat.dart';
import '../eylem.dart';
import '../gun.dart';
import '../parcalar.dart';
import '../tema.dart';
import '../yollar.dart';
import 'bildirim_duzenle.dart';
import 'bildirim_gok.dart';

/// Hatırlatmalar: günün göğü üstünde kurulu saatler, altında hazır olanlar
/// ve kullanıcının kendi yazdıkları.
class BildirimEkrani extends StatefulWidget {
  const BildirimEkrani({super.key});
  @override
  State<BildirimEkrani> createState() => _BildirimEkraniState();
}

class _BildirimEkraniState extends State<BildirimEkrani>
    with WidgetsBindingObserver {
  final _k = ScrollController();

  /// Telefon izin vermiyor: ayarlardan açılması gerek.
  bool _izinYok = false;
  bool _bekle = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    unawaited(bildirimDurumuOku());
    unawaited(_izinOku());
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState s) {
    if (s == AppLifecycleState.resumed) unawaited(_donus());
  }

  /// Ayarlardan dönünce izin verildiyse bildirimler kendiliğinden açılır.
  Future<void> _donus() async {
    final vardi = _izinYok;
    await _izinOku();
    if (vardi && !_izinYok && mounted && !bildirimAcik.value) await _ac(true);
  }

  Future<void> _izinOku() async {
    final v = await bildirimIzniVarMi();
    // İlk kez sorulmadan önce de "yok" döner; o hâlde düğme zaten sorar.
    if (mounted && (v == true || bildirimAcik.value)) {
      setState(() => _izinYok = v == false);
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _k.dispose();
    super.dispose();
  }

  Future<void> _ac(bool ac) async {
    if (_bekle) return;
    setState(() => _bekle = true);
    final oldu = await bildirimleriAc(context, ac);
    if (!mounted) return;
    setState(() {
      _bekle = false;
      _izinYok = ac && !oldu;
    });
  }

  Future<void> _ayarlaraGit() async {
    if (Platform.isIOS) {
      try {
        if (await launchUrl(Uri.parse('app-settings:'))) return;
      } catch (_) {}
    }
    await _ac(true);
    if (mounted && _izinYok) {
      haberVer(
        context,
        context.m(
          'Hâlâ kapalı. Telefonun ayarlarından açman gerekiyor.',
          'Still off. Turn it on in your phone settings.',
        ),
        alt: 28,
      );
    }
  }

  Future<void> _ekle() async {
    final p = context.read<AppProvider>();
    if (!p.isPremium) {
      final aldi = await proAc(
        context,
        neden: context.m(
          'Kendi hatırlatmanı yazmak Pro\'da.',
          'Writing your own reminders is part of Pro.',
        ),
        kaynak: 'ozellik_hatirlatma',
      );
      if (!mounted || (aldi != true && !p.isPremium)) return;
    }
    await hatirlatmaEkle(context);
  }

  @override
  Widget build(BuildContext context) {
    final p = context.watch<AppProvider>();
    return ValueListenableBuilder<bool>(
      valueListenable: bildirimAcik,
      builder: (context, acik, _) {
        // Gök çizgisiyle aynı sıra: sabahtan geceye.
        final sirali = [...p.reminders]
          ..sort(
            (a, b) =>
                (a.hour * 60 + a.minute).compareTo(b.hour * 60 + b.minute),
          );
        final hazir = sirali.where((r) => !r.isCustom).toList();
        final kendi = sirali.where((r) => r.isCustom).toList();
        final giden = hazir.where((r) => gonderilir(p, r)).toList();
        final kilitli = hazir
            .where((r) => !gonderilir(p, r) && r.category != 'routine')
            .toList();
        return Scaffold(
          backgroundColor: Renk.zemin,
          body: Stack(
            children: [
              CustomScrollView(
                controller: _k,
                slivers: [
                  dilim(
                    GokCizgisi(
                      acik: acik && !_izinYok,
                      kaydir: _k,
                      hatirlatmalar: [
                        for (final r in p.reminders)
                          if (r.enabled && gonderilir(p, r)) r,
                      ],
                      dokun: (r) => hatirlatmaDuzenle(context, r),
                    ),
                  ),
                  dilim(
                    Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(
                          maxWidth: Olcu.enGenis,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            if (_izinYok)
                              _izinKarti(context)
                            else
                              _anahtar(acik),
                            const SizedBox(height: 4),
                            Kart(
                              ic: const EdgeInsetsDirectional.fromSTEB(
                                18,
                                6,
                                12,
                                6,
                              ),
                              child: Column(
                                children: [
                                  for (final (i, r) in giden.indexed)
                                    HatirlatmaSatiri(
                                      r,
                                      soluk: !acik,
                                      cizgi: i > 0,
                                    ),
                                  if (p.isPremium) _GunSonu(soluk: !acik),
                                ],
                              ),
                            ),
                            if (kilitli.isNotEmpty) _Kilitli(kilitli),
                            BolumBasi(
                              context.m('Senin yazdıkların', 'Your own'),
                              alt: kendi.isEmpty
                                  ? context.m(
                                      'Vitamin, maç, ders arası esneme. Adını yaz, saatini seç.',
                                      'Vitamins, a match, a stretch between classes. Name it and pick a time.',
                                    )
                                  : null,
                            ),
                            if (kendi.isNotEmpty)
                              Kart(
                                ic: const EdgeInsetsDirectional.fromSTEB(
                                  18,
                                  6,
                                  12,
                                  6,
                                ),
                                child: Column(
                                  children: [
                                    for (final (i, r) in kendi.indexed)
                                      HatirlatmaSatiri(
                                        r,
                                        soluk: !acik,
                                        cizgi: i > 0,
                                      ),
                                  ],
                                ),
                              ),
                            Padding(
                              padding: const EdgeInsets.fromLTRB(20, 14, 20, 0),
                              child: IkinciDugme(
                                context.m('Hatırlatma ekle', 'Add a reminder'),
                                simge: const Simge(
                                  Cizim.arti,
                                  boy: 19,
                                  kalin: 2.3,
                                ),
                                yuk: 52,
                                punto: 16,
                                kose: Olcu.dugmeKose,
                                genis: true,
                                dokun: _ekle,
                              ),
                            ),
                            SizedBox(
                              height:
                                  32 + MediaQuery.viewPaddingOf(context).bottom,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              UstPerde(kaydir: _k, ad: context.m('Hatırlatmalar', 'Reminders')),
              PositionedDirectional(
                start: 12,
                top: MediaQuery.viewPaddingOf(context).top + 4,
                child: YuvarlakDugme(
                  Cizim.geri,
                  etiket: context.m('Geri', 'Back'),
                  dokun: () => Navigator.maybePop(context),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _anahtar(bool acik) => acik
      ? Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(20, 14, 14, 0),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  context.m('Bildirimler açık', 'Notifications are on'),
                  style: yazi(17, k: 650, sat: 1.2),
                ),
              ),
              Anahtar(
                acik: true,
                degis: _ac,
                etiket: context.m('Bildirimler', 'Notifications'),
              ),
            ],
          ),
        )
      : Padding(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                context.m(
                  'Şu an hiçbir şey hatırlatmıyoruz.',
                  'We aren\'t reminding you of anything right now.',
                ),
                style: yazi(17, k: 600, sat: 1.3),
              ),
              const SizedBox(height: 14),
              AnaDugme(
                context.m('Bildirimleri aç', 'Turn on notifications'),
                bekle: _bekle,
                dokun: () => _ac(true),
              ),
            ],
          ),
        );

  Widget _izinKarti(BuildContext context) => Kart(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          context.m(
            'Telefon bildirimlere izin vermiyor',
            'Your phone is blocking notifications',
          ),
          style: baslik(21),
        ),
        const SizedBox(height: 12),
        for (final (i, s) in [
          context.m(
            'Telefonun Ayarlar uygulamasını aç',
            'Open your phone\'s Settings app',
          ),
          context.m(
            'Uygulamalar, BeTaller, Bildirimler',
            'Apps, BeTaller, Notifications',
          ),
          context.m(
            'İzin ver, sonra buraya dön',
            'Allow them, then come back here',
          ),
        ].indexed)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 5),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 24,
                  child: Text(context.sayi('${i + 1}'), style: dar(20)),
                ),
                Expanded(
                  child: Text(
                    context.sayi(s),
                    style: yazi(16, k: 540, sat: 1.3),
                  ),
                ),
              ],
            ),
          ),
        const SizedBox(height: 14),
        AnaDugme(
          Platform.isIOS
              ? context.m('Ayarları aç', 'Open Settings')
              : context.m('Verdim, tekrar dene', 'Done, try again'),
          yuk: 50,
          punto: 17,
          bekle: _bekle,
          dokun: _ayarlaraGit,
        ),
      ],
    ),
  );
}

/// Saat sütununun eni, yazı büyüyünce onunla büyür.
double saatEni(BuildContext c) => MediaQuery.textScalerOf(c).scale(28) * 2.8;

/// Telefonun bildirim izni; okunamıyorsa null.
Future<bool?> bildirimIzniVarMi() async {
  try {
    final n = FlutterLocalNotificationsPlugin();
    final a = n
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    if (a != null) return await a.areNotificationsEnabled();
    final i = n
        .resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin
        >();
    if (i != null) return (await i.checkPermissions())?.isEnabled;
  } catch (_) {}
  return null;
}

/// Bu hatırlatma bu kullanıcıya gerçekten gider mi (günlük altı tür Pro'da,
/// akşam rutini ise kimseye bu saatle gitmez).
bool gonderilir(AppProvider p, Reminder r) =>
    r.category != 'routine' &&
    (p.isPremium ||
        !NotificationService.kEverydayCategories.contains(r.category));

/// Sıradaki gerçek hatırlatma; bildirimler kapalıysa null.
({Reminder reminder, DateTime at})? siradakiHatirlatma(AppProvider p) =>
    bildirimAcik.value
    ? nextReminder([
        for (final r in p.reminders)
          if (gonderilir(p, r)) r,
      ])
    : null;

String hatirlatmaAdi(BuildContext context, Reminder r) {
  final l = AppLocalizations.of(context)!;
  return switch (r.category) {
    'exercise' => context.m('Antrenman', 'Workout'),
    'nutrition' => context.m('Öğün', 'Meal'),
    'water' => l.reminderWater,
    'posture' => l.reminderPosture,
    'routine' => l.reminderRoutine,
    'sleep' => l.reminderSleep,
    'measurement' => context.m('Boy ölçümü', 'Height check'),
    _ => r.label.isEmpty ? l.reminderCustom : r.label,
  };
}

Cizim hatirlatmaSimgesi(String kategori) => switch (kategori) {
  'exercise' => Cizim.plan,
  'nutrition' => Cizim.tabak,
  'water' => Cizim.su,
  'posture' => Cizim.durus,
  'routine' => Cizim.tik,
  'sleep' => Cizim.uyku,
  'measurement' => Cizim.boyum,
  _ => Cizim.zil,
};

/// "Her gün", "Hafta içi", "Her pazar", "Pt, Ça, Cu"
String hatirlatmaGunleri(BuildContext c, Reminder r) {
  if (r.isDaily) return c.m('Her gün', 'Every day');
  final g = [...r.weekdays]..sort();
  if (g.length == 5 && !g.contains(6) && !g.contains(7)) {
    return c.m('Hafta içi', 'Weekdays');
  }
  if (g.length == 2 && g.contains(6) && g.contains(7)) {
    return c.m('Hafta sonu', 'Weekends');
  }
  if (g.length == 1) {
    final ad = haftaGunu(c, g.first);
    return c.m('Her ${adKucuk(c, ad)}', 'Every {0}', [ad]);
  }
  return g.map((x) => gunKisa(c, x)).join(virgul(c));
}

/// Akşam rutini: saati ve anahtarı yok, seri tehlikedeyse kendiliğinden gider.
class _GunSonu extends StatelessWidget {
  final bool soluk;
  const _GunSonu({required this.soluk});
  @override
  Widget build(BuildContext context) => AnimatedOpacity(
    duration: Hareket.kisa,
    opacity: soluk ? .45 : 1,
    child: Container(
      constraints: const BoxConstraints(minHeight: 72),
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: Color(0x12FFECD6))),
      ),
      child: Row(
        children: [
          SizedBox(
            width: saatEni(context),
            child: Text(saatGoster(1260), style: dar(28)),
          ),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.sayi(AppLocalizations.of(context)!.reminderRoutine),
                  style: yazi(16, k: 600, sat: 1.2),
                ),
                const SizedBox(height: 2),
                Text(
                  context.m(
                    'Serin sürüyorsa ve günün yarım kaldıysa',
                    'Only if your streak is on and the day isn\'t done',
                  ),
                  style: ince(14),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
    ),
  );
}

/// Ücretsizde gitmeyen günlük hatırlatmalar: kendi saatleriyle, tek düğme.
class _Kilitli extends StatelessWidget {
  final List<Reminder> l;
  const _Kilitli(this.l);
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(20, 28, 20, 0),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          context.m(
            'Pro\'da gününe göre hatırlatırız',
            'Pro reminds you around your day',
          ),
          style: baslik(22),
        ),
        const SizedBox(height: 4),
        Text(
          context.m(
            'Saatler senin yatış, öğün ve antrenman saatinden çıktı.',
            'These times come from your own bedtime, meals and workouts.',
          ),
          style: ince(),
        ),
        const SizedBox(height: 10),
        for (final r in l)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 7),
            child: Row(
              children: [
                SizedBox(
                  width: saatEni(context),
                  child: Text(r.timeLabel, style: dar(26, renk: Renk.ikinci)),
                ),
                Expanded(
                  child: Text(
                    context.sayi(hatirlatmaAdi(context, r)),
                    style: yazi(16, k: 560, renk: Renk.ikinci),
                  ),
                ),
              ],
            ),
          ),
        const SizedBox(height: 12),
        IkinciDugme(
          context.m('Pro ile aç', 'Unlock with Pro'),
          yuk: 48,
          punto: 16,
          kose: Olcu.dugmeKose,
          genis: true,
          dokun: () => proAc(
            context,
            neden: context.m(
              'Antrenman, öğün, su ve uyku hatırlatmaları Pro\'da.',
              'Workout, meal, water and sleep reminders are part of Pro.',
            ),
            kaynak: 'ozellik_hatirlatma',
          ),
        ),
      ],
    ),
  );
}
