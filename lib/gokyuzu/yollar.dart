import 'package:flutter/cupertino.dart' show CupertinoPageRoute;
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';

import '../models/routine.dart';
import '../providers/app_provider.dart';
import '../services/analytics.dart';
import '../utils/daily_targets.dart';
import 'ekranlar/antrenman.dart';
import 'ekranlar/ayar.dart';
import 'ekranlar/basarim.dart';
import 'ekranlar/beslenme.dart';
import 'ekranlar/bildirim.dart';
import 'ekranlar/cevaplar.dart';
import 'ekranlar/durus.dart';
import 'ekranlar/fotograf.dart';
import 'ekranlar/hareket.dart';
import 'ekranlar/ilk_gun.dart' show ilkGunOlcumu;
import 'ekranlar/kitaplik.dart';
import 'ekranlar/okuma.dart';
import 'ekranlar/olc.dart';
import 'ekranlar/olcumler.dart';
import 'ekranlar/paywall.dart';
import 'ekranlar/profil_duzenle.dart';
import 'ekranlar/rapor.dart';
import 'ekranlar/rutin_kur.dart';
import 'ekranlar/saglik.dart';
import 'ekranlar/skor.dart';
import 'ekranlar/tarif.dart';
import 'ilk_gun_veri.dart' show DeneyAdimi;
import 'parcalar.dart';

// Bütün ekranların kapısı. Ekranlar birbirini doğrudan kurmaz, buradan açar.

/// Açık sekme: 0 Bugün, 1 Boyum, 2 Plan, 3 Ben.
final sekme = ValueNotifier<int>(0);

/// Plan'ın üst sekmesi: 0 Bugün, 1 Program, 2 Beslenme.
final planSekmesi = ValueNotifier<int>(0);

/// Üstte açık ne varsa kapatıp sekmeye gider.
void sekmeyeGit(BuildContext context, int i, {int? plan}) {
  Navigator.of(context).popUntil((r) => r.isFirst);
  if (plan != null) planSekmesi.value = plan;
  sekme.value = i;
}

/// Sıradan alt sayfa (geri kaydırması iOS'ta da çalışır).
Future<T?> sayfaAc<T>(BuildContext context, Widget w) =>
    Navigator.of(context).push<T>(CupertinoPageRoute(builder: (_) => w));

/// Tam ekran sahne.
Future<T?> sahneAc<T>(BuildContext context, Widget w) =>
    Navigator.of(context).push<T>(SahneYolu(yap: (_) => w));

// ── Sahneler ───────────────────────────────────────────────────────────

/// [deney] ilk günün ölçüm adımı. Verilmezse saate bakılır: deneyin ölçüm
/// saatinde hangi düğmeden açılırsa açılsın ölçüm deneye yazılır.
Future<void> olcAc(
  BuildContext context, {
  bool zorunlu = false,
  DeneyAdimi? deney,
}) => sahneAc(
  context,
  OlcEkrani(
    zorunlu: zorunlu,
    deney: zorunlu ? null : deney ?? ilkGunOlcumu(context.read<AppProvider>()),
  ),
);

/// [hakHarca] false ise oturum ücretsiz haftalık antrenmandan sayılmaz.
Future<void> antrenmanAc(
  BuildContext context, {
  required List<MoveDose> hareketler,
  required String baslik,
  Set<String> biten = const {},
  required ValueChanged<String> bitince,
  bool hakHarca = true,
}) {
  // ignore: invalid_use_of_visible_for_testing_member
  final ekran = GlobalKey<AntrenmanEkraniState>();
  return sahneAc(
    context,
    AntrenmanEkrani(
      key: ekran,
      hareketler: hareketler,
      baslik: baslik,
      biten: biten,
      bitince: (id) {
        bitince(id);
        // Hak, oturumda biten hareket varsa harcanır.
        // ignore: invalid_use_of_visible_for_testing_member
        if (!hakHarca) ekran.currentState?.motor.buOturum.clear();
      },
    ),
  );
}

Route<bool>? _pro;

/// Pro sayfası açık mı (aynı anda en çok bir tane).
bool get proAcik => _pro?.isActive ?? false;

/// Pro sayfası. [kapatGecikme] kendiliğinden açılan yerlerde kapatma
/// düğmesinin beklediği süre. Alındıysa true döner.
Future<bool?> proAc(
  BuildContext context, {
  String? neden,
  Duration kapatGecikme = Duration.zero,
  String kaynak = 'other',
}) async {
  if (!context.mounted || proAcik) return null;
  Analytics.track('paywall_view', {'source': kaynak});
  context.read<AppProvider>().notePaywallShown();
  final yol = SahneYolu<bool>(
    yap: (_) => ProEkrani(neden: neden, kapatGecikme: kapatGecikme),
  );
  _pro = yol;
  try {
    final aldi = await Navigator.of(context).push<bool>(yol);
    Analytics.track('paywall_close', {
      'source': kaynak,
      'bought': aldi == true,
    });
    return aldi;
  } finally {
    if (identical(_pro, yol)) _pro = null;
  }
}

// ── Boyum ──────────────────────────────────────────────────────────────

Future<void> olcumlerAc(BuildContext c) => sayfaAc(c, const OlcumlerEkrani());
Future<void> gecmisBoylarAc(BuildContext c) =>
    sayfaAc(c, const GecmisBoylarEkrani());
Future<void> skorAc(BuildContext c) => sayfaAc(c, const SkorEkrani());
Future<void> seriAc(BuildContext c) => sayfaAc(c, const SeriEkrani());
Future<void> fotografAc(BuildContext c) => sayfaAc(c, const FotografEkrani());
Future<void> durusAc(BuildContext c) => sayfaAc(c, const DurusEkrani());
Future<void> raporAc(BuildContext c) => sayfaAc(c, const RaporEkrani());

// ── Plan ───────────────────────────────────────────────────────────────

Future<void> hareketAc(BuildContext c, Routine r, {MoveDose? doz}) =>
    sayfaAc(c, HareketEkrani(hareket: r, doz: doz));
Future<void> kitaplikAc(BuildContext c) => sayfaAc(c, const KitaplikEkrani());
Future<void> rutinKurAc(BuildContext c) => sayfaAc(c, const RutinKurEkrani());

/// [bolum]: 0 öğünler, 1 besin ögeleri, 2 besinler, 3 takviyeler.
Future<void> beslenmeAc(BuildContext c, {int bolum = 0}) =>
    sayfaAc(c, BeslenmeEkrani(bolum: bolum));
Future<void> tarifAc(BuildContext c) => sayfaAc(c, const TarifEkrani());

// ── Ben ────────────────────────────────────────────────────────────────

Future<void> saglikAc(BuildContext c) => sayfaAc(c, const SaglikEkrani());
Future<void> okumaAc(BuildContext c) => sayfaAc(c, const OkumaEkrani());
Future<void> bildirimAc(BuildContext c) => sayfaAc(c, const BildirimEkrani());
Future<void> cevaplarAc(BuildContext c) => sayfaAc(c, const CevaplarEkrani());
Future<void> basarimAc(BuildContext c) => sayfaAc(c, const BasarimEkrani());
Future<void> ayarAc(BuildContext c) => sayfaAc(c, const AyarEkrani());
Future<void> profilDuzenleAc(BuildContext c) =>
    sayfaAc(c, const ProfilDuzenleEkrani());
