import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../l10n/app_localizations.dart';
import '../tema.dart';
import 'fotolar.dart';

/// Testin aralığı.
const durusAraligi = 7;

int durusPuan(Map<String, dynamic> k, String alan) =>
    (k[alan] as num?)?.toInt() ?? 0;

int durusToplam(Map<String, dynamic> k) => durusPuan(k, 'totalScore');

/// Bakılan üç bölge. Alan adları eski kayıtlardan geliyor: kyphosis omuz
/// sorusu, lordosis bel sorusu.
enum Bolge {
  bas('headPosScore', [90, 65, 40]),
  omuz('kyphosisScore', [90, 65, 40]),
  bel('lordosisScore', [90, 70, 50]);

  final String alan;

  /// Cevapların puanı, seçeneklerin sırasıyla.
  final List<int> puanlar;
  const Bolge(this.alan, this.puanlar);

  int puan(Map<String, dynamic> k) => durusPuan(k, alan);

  /// Puanın geldiği cevap; sorular gelmeden önceki kayıtlarda null.
  int? cevap(Map<String, dynamic> k) {
    final i = puanlar.indexOf(puan(k));
    return i < 0 ? null : i;
  }

  /// Çekülden sapma: 0 ipin üstünde, 1 biraz, 2 belirgin. Belde boşluğun
  /// olmaması arkaya (-1), yumruk sığması öne (+1) düşer.
  double sapma(Map<String, dynamic> k) {
    final c = cevap(k);
    if (this == Bolge.bel) {
      if (c != null) return const [0.0, -1.0, 1.0][c];
      return puan(k) >= 80 ? 0 : 1;
    }
    if (c != null) return c.toDouble();
    return ((90 - puan(k)) / 25).clamp(0.0, 2.0);
  }

  String ad(AppLocalizations l) => switch (this) {
    Bolge.bas => l.pgAreaHead,
    Bolge.omuz => l.pgAreaShoulders,
    Bolge.bel => l.pgAreaLowerBack,
  };

  String soru(AppLocalizations l) => switch (this) {
    Bolge.bas => l.postureQHead,
    Bolge.omuz => l.postureQShoulders,
    Bolge.bel => l.postureQLowerBack,
  };

  List<String> secenekler(AppLocalizations l) => switch (this) {
    Bolge.bas => [l.postureQHeadA1, l.postureQHeadA2, l.postureQHeadA3],
    Bolge.omuz => [
      l.postureQShouldersA1,
      l.postureQShouldersA2,
      l.postureQShouldersA3,
    ],
    Bolge.bel => [
      l.postureQLowerBackA1,
      l.postureQLowerBackA2,
      l.postureQLowerBackA3,
    ],
  };

  /// Ne anlama geldiği, bir-iki cümle.
  String anlam(BuildContext x, Map<String, dynamic> k) {
    final l = AppLocalizations.of(x)!;
    final c =
        cevap(k) ??
        // Eski kayıt: aynı puan aralığının cümlesi.
        (puan(k) >= 80
            ? 0
            : puan(k) >= 60 || this == Bolge.bel
            ? 1
            : 2);
    return switch ((this, c)) {
      (Bolge.bas, 0) => l.pgHeadMeaning0,
      (Bolge.bas, 1) => l.pgHeadMeaning1,
      (Bolge.bas, _) => l.pgHeadMeaning2,
      (Bolge.omuz, 0) => l.pgShouldersMeaning0,
      (Bolge.omuz, 1) => l.pgShouldersMeaning1,
      (Bolge.omuz, _) => l.pgShouldersMeaning2,
      (Bolge.bel, 0) => l.pgLowerBackMeaning0,
      // Eski kayıtta belin hangi yöne kaydığı yazmaz.
      (Bolge.bel, 1) =>
        cevap(k) == null
            ? x.m(
                'Belinin eğrisi yerinden biraz kaymış. İki hareket de onu yerine getirir.',
                'The curve of your lower back is slightly off. Both moves bring it back.',
              )
            : l.pgLowerBackMeaning1,
      (Bolge.bel, _) => l.pgLowerBackMeaning2,
    };
  }

  /// İpe göre nerede durduğu, iki üç kelime.
  String durum(BuildContext c, Map<String, dynamic> k) {
    if (puan(k) >= 80) return c.m('İpin üstünde', 'On the line');
    if (this == Bolge.bel) {
      return switch (cevap(k)) {
        1 => c.m('Düz kalmış', 'Too flat'),
        2 => c.m('Çukuru derin', 'Too arched'),
        _ => c.m('Biraz kaymış', 'Slightly off'),
      };
    }
    return puan(k) >= 60
        ? c.m('Biraz önde', 'Slightly forward')
        : c.m('Belirgin önde', 'Clearly forward');
  }

  /// Bu bölgeyi çalıştıran iki hareket.
  List<String> hareketler(Map<String, dynamic> k) => switch ((this, cevap(k))) {
    (Bolge.bas, _) => const ['neck_stretches', 'wall_stand'],
    (Bolge.omuz, _) => const ['shoulder_rolls', 'cobra_stretch'],
    // Düz bel geriye esnemek, derin çukur kalça önünü açmak ister.
    (Bolge.bel, 1) => const ['cat_cow', 'cobra_stretch'],
    (Bolge.bel, 2) => const ['hip_flexor_stretch', 'plank'],
    (Bolge.bel, _) => const ['cat_cow', 'plank'],
  };
}

/// Bölgeler en zayıftan en iyiye.
List<Bolge> bolgeSirasi(Map<String, dynamic> k) =>
    [...Bolge.values]..sort((a, b) => a.puan(k).compareTo(b.puan(k)));

/// Toplam puanın bir cümlelik okunuşu.
String durusYorum(BuildContext c, int puan) => puan >= 80
    ? c.m('Dümdüz duruyorsun', 'You stand straight')
    : puan >= 60
    ? c.m('Az bir kayma var', 'Slightly off the line')
    : puan >= 40
    ? c.m('Öne kaymışsın', 'You lean forward')
    : c.m('Epey öne kaymışsın', 'You lean far forward');

/// Hareketin kapağı. Duvara yaslanmanın kendi fotoğrafı yoksa yandan ayakta
/// duruş gösterilir.
String hareketKapagi(String id) => kHareketFoto.containsKey(id)
    ? hareketFoto(id)
    : 'assets/exercises/${id == 'wall_stand' ? 'posture_check' : id}.jpg';

/// Çekül ipinin her fotoğraftaki yeri (0..1). Kişi ipi kulağına getirir,
/// bir daha ayarlamaz.
class IpYeri {
  IpYeri._();
  static String _a(String id) => 'gokyuzu_ip_$id';
  static Future<double?> oku(String id) async =>
      (await SharedPreferences.getInstance()).getDouble(_a(id));
  static Future<void> yaz(String id, double x) async =>
      (await SharedPreferences.getInstance()).setDouble(_a(id), x);
}
