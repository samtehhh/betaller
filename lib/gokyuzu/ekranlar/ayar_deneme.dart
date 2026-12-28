import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/user_profile.dart';
import '../../providers/app_provider.dart';
import '../../screens/main_screen.dart';
import '../deneme.dart';
import '../eylem.dart';
import '../kabuk.dart';
import '../parcalar.dart';
import '../tema.dart';
import '../yollar.dart';
import 'ayar_sifirla.dart';
import 'ayar_tur.dart';

/// Uygulamayı ilk kez açılmış gibi girişten başlatır.
Future<void> giristenBaslat(BuildContext context) async {
  final evet = await onayAl(
    context,
    soru: context.m('Girişten başlasın mı?', 'Start from the opening?'),
    aciklama: context.m(
      'Bu deneme hesabı silinir, uygulama ilk kez açılmış gibi başlar. Örnek hesabı Ayarlar\'dan geri yükleyebilirsin.',
      'This test account is deleted and the app starts like a first launch. You can load the sample account again in Settings.',
    ),
    evet: context.m('Sil ve başlat', 'Delete and start'),
    sil: true,
  );
  if (!evet || !context.mounted) return;
  // Yeni gelen biri gibi: sonuçtan sonra Pro sayfası da görülsün.
  context.read<AppProvider>().setPremium(false);
  await hesabiSil(context);
}

/// Deneme sürümünde Ben sekmesinin en üstünde durur.
class GiristenBaslatKarti extends StatelessWidget {
  const GiristenBaslatKarti({super.key});

  @override
  Widget build(BuildContext context) => Kart(
    ic: const EdgeInsetsDirectional.fromSTEB(18, 4, 14, 4),
    child: Satir(
      ad: context.m('Girişten başlat', 'Start from the opening'),
      alt: context.m(
        'Uygulamayı ilk kez açmış gibi',
        'Like opening the app for the first time',
      ),
      ok: true,
      dokun: () => giristenBaslat(context),
    ),
  );
}

/// Yalnız geliştirme derlemesinde: hâller arasında hızlı geçiş.
class DenemeBolumu extends StatefulWidget {
  const DenemeBolumu({super.key});
  @override
  State<DenemeBolumu> createState() => _DenemeBolumuState();
}

class _DenemeBolumuState extends State<DenemeBolumu> {
  bool _bekle = false;

  Future<void> _ornek() async {
    if (_bekle) return;
    setState(() => _bekle = true);
    final p = context.read<AppProvider>();
    try {
      await denemeVerisiKur(p);
    } catch (e) {
      debugPrint('Örnek veri kurulamadı: $e');
    }
    if (!mounted) return;
    setState(() => _bekle = false);
    await hatirlaticilariKur(context);
    if (!mounted) return;
    haberVer(
      context,
      context.m('Örnek hesap yüklendi', 'Sample account loaded'),
      alt: 28,
    );
  }

  /// Soruları yeni bitirmiş, tek ölçümlü, ücretsiz hesap.
  Future<void> _bos() async {
    final evet = await onayAl(
      context,
      soru: context.m('Boş hesap açılsın mı?', 'Open an empty account?'),
      aciklama: context.m(
        'Bu hesaptaki her şey silinir, bugün başlamış biri olursun.',
        'Everything here is deleted and you start as of today.',
      ),
      evet: context.m('Sil ve aç', 'Delete and open'),
      sil: true,
    );
    if (!evet || !mounted) return;
    final p = context.read<AppProvider>();
    final n = Navigator.of(context);
    // Eski kabuk kalkmadan yenisi kurulursa iki tur hedefi çakışır.
    unawaited(
      n.pushAndRemoveUntil(
        PageRouteBuilder<void>(
          transitionDuration: Duration.zero,
          pageBuilder: (_, _, _) => const ColoredBox(color: Renk.zemin),
        ),
        (_) => false,
      ),
    );
    await hesabiSil(n.context, sorular: false);
    // Silme diskte bitmeden yazılan profil de silinirdi.
    await Future<void>.delayed(const Duration(milliseconds: 350));
    final t = DateTime.now();
    p.setProfile(
      UserProfile(
        name: 'User',
        gender: 'male',
        birthDate: gunAnahtari(DateTime(t.year - 14, t.month - 2, 9)),
        currentHeight: 158,
        weight: 47,
        fatherHeight: 176,
        motherHeight: 163,
      ),
    );
    p.setPremium(false);
    p.restartFreeDay();
    p.completeJourneyStep(0);
    if (!n.mounted) return;
    sekme.value = 0;
    await n.pushReplacement(
      PageRouteBuilder<void>(pageBuilder: (_, _, _) => const Kabuk()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = context.watch<AppProvider>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        BolumBasi(
          context.m('Deneme', 'Developer'),
          alt: context.m(
            'Yalnız bu deneme sürümünde görünür',
            'Only in this test build',
          ),
        ),
        Kart(
          ic: const EdgeInsetsDirectional.fromSTEB(18, 4, 14, 4),
          child: Column(
            children: [
              Satir(
                ad: 'Pro',
                alt: p.isPremium
                    ? context.m('Açık', 'On')
                    : context.m(
                        'Kapalı, ücretsiz hâli gör',
                        'Off, see the free app',
                      ),
                son: Anahtar(
                  acik: p.isPremium,
                  etiket: 'Pro',
                  degis: (v) {
                    p.setPremium(v);
                    hatirlaticilariKur(context);
                  },
                ),
              ),
              Satir(
                ad: context.m('Örnek hesabı yükle', 'Load the sample account'),
                alt: context.m(
                  'Kerem, altı aylık ölçüm',
                  'Kerem, six months of readings',
                ),
                cizgi: true,
                ok: !_bekle,
                son: _bekle
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.2,
                          color: Renk.lila,
                        ),
                      )
                    : null,
                dokun: _ornek,
              ),
              Satir(
                ad: context.m('Boş hesapla aç', 'Open an empty account'),
                alt: context.m('Tek ölçüm, ücretsiz', 'One reading, free'),
                cizgi: true,
                ok: true,
                dokun: _bos,
              ),
              Satir(
                ad: context.m('Girişten başlat', 'Start from the opening'),
                cizgi: true,
                ok: true,
                dokun: () => giristenBaslat(context),
              ),
              Satir(
                ad: context.m(
                  'Zorunlu ölçüm sayfası',
                  'Required measuring page',
                ),
                cizgi: true,
                ok: true,
                dokun: () => olcAc(context, zorunlu: true),
              ),
              Satir(
                ad: context.m('Tur', 'Tour'),
                cizgi: true,
                ok: true,
                dokun: () => turuAc(context),
              ),
              Satir(
                ad: context.m('Eski tasarım', 'Old design'),
                cizgi: true,
                ok: true,
                dokun: () => sayfaAc(context, const MainScreen()),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
