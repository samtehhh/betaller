import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/app_provider.dart';
import '../../utils/haptics.dart';
import '../gun.dart';
import '../kilit.dart';
import '../parcalar.dart';
import '../tema.dart';
import '../yollar.dart';
import 'fotograf_cek.dart';
import 'fotograf_liste.dart';
import 'fotograf_parca.dart';
import 'fotograf_ustuste.dart';

/// Yeni fotoğraf iki haftada bir.
const fotografAraligi = 14;

/// Fotoğraflar: iki fotoğrafın üst üste karşılaştırması, hangi ikisi
/// olduğunun şeridi ve bütün fotoğraflar.
class FotografEkrani extends StatefulWidget {
  const FotografEkrani({super.key});
  @override
  State<FotografEkrani> createState() => _FotografEkraniState();
}

class _FotografEkraniState extends State<FotografEkrani> {
  /// Seçili çift, fotoğraf kimliğiyle. Boşsa ilk ve son.
  String? _sol, _sag;
  int _etkin = 1;
  bool _yanYana = false;

  Future<void> _ekle() async {
    if (!kapidanGec(context, Ozellik.fotografKarsilastir)) return;
    final oldu = await sahneAc<bool>(context, const FotografCek());
    if (oldu != true || !mounted) return;
    setState(() {
      _sol = _sag = null;
      _etkin = 1;
    });
    final n = context.read<AppProvider>().progressPhotos.length;
    haberVer(
      context,
      n == 1
          ? context.m('İlk fotoğrafın kaydedildi', 'First photo saved')
          : context.m('Fotoğraf kaydedildi', 'Photo saved'),
    );
  }

  Future<bool> _sil(BuildContext c, Map<String, dynamic> f) async {
    Haptics.warning();
    final t = kayitGun(f);
    final p = c.read<AppProvider>();
    final evet = await onayAl(
      c,
      soru: c.m('Bu fotoğraf silinsin mi?', 'Delete this photo?'),
      aciklama: t == null
          ? null
          : c.m(
              '${gunAy(c, t)} fotoğrafın listeden çıkar.',
              'Your {0} photo leaves the list.',
              [gunAy(c, t)],
            ),
      evet: c.m('Fotoğrafı sil', 'Delete photo'),
      sil: true,
    );
    if (!evet || !mounted) return false;
    p.deleteProgressPhoto(f['id'] as String);
    fotografAt(kayitYol(f));
    setState(() => _sol = _sag = null);
    if (c.mounted) haberVer(c, c.m('Fotoğraf silindi', 'Photo deleted'));
    return true;
  }

  void _bak(List<Map<String, dynamic>> hepsi, Map<String, dynamic> f) {
    final u = context.read<AppProvider>().units;
    final ilk = kayitGun(hepsi.first);
    sahneAc<void>(
      context,
      BuyukBak(
        bas: hepsi.indexOf(f).clamp(0, hepsi.length - 1),
        kareler: [
          for (final k in hepsi)
            BuyukKare(
              yol: kayitYol(k),
              ust: BoyYazi(u, kayitBoy(k), boy: 48),
              alt: kareAlti(context, k, ilk),
              sil: (c) => _sil(c, k),
            ),
        ],
      ),
    );
  }

  /// Şeritten seçim: etkin yana konur; eski olan hep solda durur.
  void _sec(List<Map<String, dynamic>> hepsi, int i) {
    var a = _yer(hepsi, _sol, 0), b = _yer(hepsi, _sag, hepsi.length - 1);
    if (_etkin == 0) {
      if (i == b) b = a;
      a = i;
    } else {
      if (i == a) a = b;
      b = i;
    }
    if (a > b) (a, b) = (b, a);
    Haptics.select();
    setState(() {
      _sol = hepsi[a]['id'] as String?;
      _sag = hepsi[b]['id'] as String?;
      _etkin = i == a ? 1 : 0;
    });
  }

  static int _yer(List<Map<String, dynamic>> l, String? id, int yoksa) {
    final i = id == null ? -1 : l.indexWhere((f) => f['id'] == id);
    return i < 0 ? yoksa : i;
  }

  @override
  Widget build(BuildContext context) {
    final p = context.watch<AppProvider>();
    final hepsi = p.progressPhotos;
    final acik = acikMi(context, Ozellik.fotografKarsilastir);
    final h = FotoSayfa.yukseklik(context);
    final ad = context.m('Fotoğraflar', 'Photos');

    if (hepsi.isEmpty) {
      return FotoSayfa(
        ad: ad,
        kahramanYuk: h,
        kahraman: const _BosKahraman(),
        dilimler: [dilim(const _BosAnlati())],
        dip: AnaDugme(
          context.m('İlk fotoğrafını çek', 'Take your first photo'),
          simge: const Simge(Cizim.kamera, boy: 22, renk: Colors.white),
          dokun: _ekle,
        ),
      );
    }

    final son = kayitGun(hepsi.last) ?? DateTime.now();
    final sonraki = son.add(const Duration(days: fotografAraligi));
    final a = _yer(hepsi, _sol, 0), b = _yer(hepsi, _sag, hepsi.length - 1);
    final iki = hepsi.length > 1;

    final Widget bas;
    if (!iki) {
      bas = TekFoto(
        foto: hepsi.first,
        sonraki: sonraki,
        bak: () => _bak(hepsi, hepsi.first),
        ekle: _ekle,
      );
    } else if (!acik) {
      // Son fotoğrafı açık; direğin arkasında ilk fotoğrafın ucu görünür.
      bas = UstUste(
        key: const ValueKey('kilitli'),
        sol: hepsi.last,
        sag: hepsi.first,
        kilitli: () => kapidanGec(context, Ozellik.fotografKarsilastir),
      );
    } else if (_yanYana) {
      bas = YanYana(
        key: const ValueKey('yan'),
        sol: hepsi[a],
        sag: hepsi[b],
        bak: (y) => _bak(hepsi, hepsi[y == 0 ? a : b]),
      );
    } else {
      bas = UstUste(key: const ValueKey('ust'), sol: hepsi[a], sag: hepsi[b]);
    }

    return FotoSayfa(
      ad: ad,
      kahramanYuk: h,
      sag: iki && acik
          ? Parcali(
              secenekler: [
                context.m('Kaydır', 'Slide'),
                context.m('Yan yana', 'Side by side'),
              ],
              secili: _yanYana ? 1 : 0,
              sec: (i) => setState(() => _yanYana = i == 1),
            )
          : null,
      kahraman: AnimatedSwitcher(
        duration: Hareket.kisa,
        layoutBuilder: (c, o) =>
            Stack(fit: StackFit.expand, children: [...o, ?c]),
        child: bas,
      ),
      dilimler: [
        if (iki && acik) ...[
          dilim(FarkSatiri(once: hepsi[a], sonra: hepsi[b])),
          dilim(
            CiftSerit(
              hepsi: hepsi,
              a: a,
              b: b,
              etkin: _etkin,
              etkinSec: (i) => setState(() => _etkin = i),
              sec: (i) => _sec(hepsi, i),
              sonraki: sonraki,
              ekle: _ekle,
            ),
          ),
        ] else if (iki)
          dilim(
            _KilitSatiri(
              ilk: hepsi.first,
              son: hepsi.last,
              ac: () => kapidanGec(context, Ozellik.fotografKarsilastir),
            ),
          ),
        dilim(SonrakiFoto(son: son, sonraki: sonraki)),
        dilim(BolumBasi(context.m('Bütün fotoğraflar', 'All photos'))),
        const SliverToBoxAdapter(child: SizedBox(height: 14)),
        SliverList.builder(
          itemCount: hepsi.length,
          itemBuilder: (c, i) {
            final f = hepsi[hepsi.length - 1 - i];
            return FotoSatiri(
              key: ValueKey(f['id']),
              foto: f,
              ilk: hepsi.first,
              sira: i,
              sonSira: i == hepsi.length - 1,
              bak: () => _bak(hepsi, f),
              sil: () => _sil(context, f),
            );
          },
        ),
      ],
      dip: AnaDugme(
        hepsi.length == 1
            ? context.m('İkinci fotoğrafı çek', 'Take the second photo')
            : context.m('Yeni fotoğraf', 'New photo'),
        simge: const Simge(Cizim.kamera, boy: 22, renk: Colors.white),
        dokun: _ekle,
      ),
    );
  }
}

class _BosKahraman extends StatelessWidget {
  const _BosKahraman();
  @override
  Widget build(BuildContext context) => const CekimSahnesi();
}

class _BosAnlati extends StatelessWidget {
  const _BosAnlati();
  @override
  Widget build(BuildContext context) {
    final adim = [
      context.m(
        'Telefonu göğüs hizasına koy, 2 metre uzaklaş.',
        'Set the phone at chest height and step back 2 meters.',
      ),
      context.m(
        'Ayakların bitişik, kolların serbest dur.',
        'Stand with feet together and arms loose.',
      ),
      context.m(
        'İki hafta sonra aynı yerde bir daha çek.',
        'Take another one in the same spot two weeks later.',
      ),
    ];
    return Padding(
      padding: const EdgeInsets.fromLTRB(Olcu.kenar, 6, Olcu.kenar, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.m(
              'İlk fotoğrafın yanına iki haftada bir yenisini koy',
              'Add a new photo next to your first one every two weeks',
            ),
            style: baslik(27),
          ),
          const SizedBox(height: 10),
          Text(
            context.m(
              'Sonra direği sürükle, arada ne kadar uzadığını gör.',
              'Then drag the pole and see how much you grew in between.',
            ),
            style: ince(16),
          ),
          const SizedBox(height: 22),
          for (final (i, a) in adim.indexed)
            Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 30,
                    child: Text(context.sayi('${i + 1}'), style: dar(28)),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 3),
                      child: Text(
                        context.sayi(a),
                        style: yazi(16, k: 520, sat: 1.35),
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _KilitSatiri extends StatelessWidget {
  final Map<String, dynamic> ilk, son;
  final VoidCallback ac;
  const _KilitSatiri({required this.ilk, required this.son, required this.ac});
  @override
  Widget build(BuildContext context) {
    final t = kayitGun(ilk), s = kayitGun(son);
    return Padding(
      padding: const EdgeInsets.fromLTRB(Olcu.kenar, 10, Olcu.kenar, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            t == null || s == null
                ? context.m(
                    'İlk fotoğrafın arkada',
                    'Your first photo is behind',
                  )
                : context.m(
                    '${gunAy(context, t)} fotoğrafın direğin arkasında, aralarında ${gunFarki(t, s)} gün var.',
                    'Your {0} photo is behind the pole, {1} days apart.',
                    [gunAy(context, t), gunFarki(t, s)],
                  ),
            style: yazi(17, k: 560, sat: 1.35),
          ),
          const SizedBox(height: 14),
          IkinciDugme(
            context.m('İkisini üst üste koy', 'Put the two together'),
            yuk: 52,
            punto: 16,
            genis: true,
            kose: Olcu.dugmeKose,
            dokun: ac,
          ),
        ],
      ),
    );
  }
}
