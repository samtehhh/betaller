import 'dart:io' show Platform;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart' show DateFormat, Intl;
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';
import '../providers/app_provider.dart';
import '../utils/app_languages.dart';
import '../utils/saat.dart';
import 'olcek.dart';
import 'baglanti.dart';
import 'baslangic/akis.dart';
import 'depo.dart';
import 'gun.dart';
import 'kabuk.dart';
import 'sahne.dart' show SahneResimleri;
import 'tema.dart';
import 'yollar.dart';

/// Uygulamanın görünen yüzü; gerçek giriş (main.dart) ve deneme girişi
/// (main_gokyuzu.dart) aynı kabuğu açar.

/// İlk kareden önce gerekenler: kayıtlı veri, dil tarihleri, sahne resimleri.
/// [ornek] deneme girişinde örnek hesabı kurar.
Future<AppProvider> hazirla({Future<void> Function(AppProvider)? ornek}) async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
      statusBarBrightness: Brightness.dark,
      systemNavigationBarColor: Renk.zemin,
      systemNavigationBarIconBrightness: Brightness.light,
    ),
  );
  yeniArayuzuBagla();
  final p = AppProvider();
  await Future.wait([p.loadData(), Depo.i.yukle()]);
  await ornek?.call(p);
  if (p.profile != null) {
    try {
      await SahneResimleri.hazirla(
        Gun.icin(p.profile, p.latestHeight, DateTime.now()),
        kiz: p.profile?.gender == 'female',
      );
    } catch (e) {
      debugPrint('Sahne resmi hazır değil: $e');
    }
  }
  return p;
}

/// Eski ekranların açtığı ana ekran ve Pro sayfası yeni arayüze gider.
void yeniArayuzuBagla() {
  YeniArayuz.kabuk = () => const Kabuk();
  YeniArayuz.baslangic = () => const BaslangicEkrani();
  YeniArayuz.pro =
      (c, {neden, kapatGecikme = Duration.zero, kaynak = 'other'}) =>
          proAc(c, neden: neden, kapatGecikme: kapatGecikme, kaynak: kaynak);
}

class GokyuzuApp extends StatelessWidget {
  /// Testler başka bir ilk ekran verebilir.
  final Widget? ilk;

  /// Bağlantı ve bildirim, bağlam olmadan sayfa açabilsin diye.
  final GlobalKey<NavigatorState>? gezgin;
  const GokyuzuApp({super.key, this.ilk, this.gezgin});

  @override
  Widget build(BuildContext context) {
    final p = context.watch<AppProvider>();
    // Eski ekranların (başlangıç soruları) yazı ailesi olduğu gibi kalır;
    // yeni ekranlar kendi ailesini `yazi()` ile verir.
    final aile = Platform.isIOS ? '.SF Pro Display' : 'Inter';
    return MaterialApp(
      navigatorKey: gezgin,
      title: 'BeTaller',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: Renk.zemin,
        colorScheme: const ColorScheme.dark(
          primary: Renk.mor2,
          secondary: Renk.lila,
          surface: Renk.yuz,
          error: Renk.kizil,
        ),
        useMaterial3: true,
        fontFamily: aile,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
          scrolledUnderElevation: 0,
          foregroundColor: Renk.kemik,
          systemOverlayStyle: SystemUiOverlayStyle.light,
        ),
        splashFactory: NoSplash.splashFactory,
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        textSelectionTheme: const TextSelectionThemeData(
          cursorColor: Renk.lila,
          selectionColor: Color(0x667C3AED),
          selectionHandleColor: Renk.mor2,
        ),
        snackBarTheme: SnackBarThemeData(
          backgroundColor: Renk.yuz2,
          contentTextStyle: yazi(15, k: 600),
        ),
      ),
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      locale: p.locale,
      supportedLocales: supportedAppLocales,
      localeResolutionCallback: (cihaz, _) {
        if (p.locale != null) return p.locale;
        if (cihaz != null) {
          final e = matchAppLocale(cihaz);
          if (e != null) return e;
        }
        return const Locale('en');
      },
      builder: (context, child) {
        Intl.defaultLocale = Localizations.localeOf(context).languageCode;
        // Arapça tarihin rakamları da uygulamanın öteki rakamları gibi yazılır.
        for (final y in const ['ar', 'ar_DZ', 'ar_EG']) {
          DateFormat.useNativeDigitsByDefaultFor(y, false);
        }
        saat12 =
            Intl.defaultLocale == 'en' &&
            !MediaQuery.alwaysUse24HourFormatOf(context);
        return ScrollConfiguration(
          behavior: ScrollConfiguration.of(context).copyWith(overscroll: false),
          child: EkranOlcegi(child: child!),
        );
      },
      home: ilk ?? const _IlkEkran(),
    );
  }
}

/// Profil yoksa başlangıç soruları, varsa kabuk. Karar açılışta bir kez
/// verilir: soruların sonunda profil kaydedilince sonuç ekranı sürerken
/// alttaki sayfa kendiliğinden kabuğa dönmesin.
class _IlkEkran extends StatefulWidget {
  const _IlkEkran();
  @override
  State<_IlkEkran> createState() => _IlkEkranState();
}

class _IlkEkranState extends State<_IlkEkran> {
  late final Widget _ekran = context.read<AppProvider>().profile == null
      ? const BaslangicEkrani()
      : const Kabuk();
  @override
  Widget build(BuildContext context) => _ekran;
}
