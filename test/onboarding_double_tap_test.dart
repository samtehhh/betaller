import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:boyuzatma_app/l10n/app_localizations_en.dart';
import 'package:boyuzatma_app/providers/app_provider.dart';
import 'package:boyuzatma_app/widgets/premium_paywall.dart';

import 'onboarding_v2_test.dart'
    show onboardingApp, mockNotificationsChannel, loadInter;

/// App Review rejected 1.7.7 (2026-11-30, iPad Air 11"): stuck on the birth
/// date page with Continue greyed out. A second tap on Continue mid-slide
/// moved the page index on while the view stayed behind, so the button
/// checked a question that was not on screen.
void main() {
  setUp(() {
    paywallAsksOnExit = false;
    SharedPreferences.setMockInitialValues({});
    mockNotificationsChannel();
  });

  for (final size in const [Size(820, 1180), Size(440, 956)]) {
    testWidgets('a double tap on Continue never strands the birth date page '
        '(${size.width.toInt()}x${size.height.toInt()})', (t) async {
      await loadInter();
      t.view.physicalSize = size;
      t.view.devicePixelRatio = 1;
      addTearDown(t.view.reset);
      final l = AppLocalizationsEn();
      await t.pumpWidget(onboardingApp(AppProvider(), 'en'));

      Future<void> settle() async {
        for (var i = 0; i < 6; i++) {
          await t.pump(const Duration(milliseconds: 150));
        }
      }

      Future<void> tap(String text) async {
        await t.tap(find.text(text).last);
        await settle();
      }

      await tap(l.letsStart); // pain hook
      await tap(l.continueBtn); // gender
      await tap(l.continueBtn); // name
      await t.enterText(find.byType(TextField).last, 'Sam');
      await t.pump();
      // Two quick taps: the second lands while the page is still sliding.
      await t.tap(find.text(l.continueBtn).last);
      await t.pump(const Duration(milliseconds: 60));
      await t.tap(find.text(l.continueBtn).last);
      await settle();

      expect(find.text(l.whenWereYouBorn).hitTestable(), findsOneWidget);
      await tap(l.continueBtn);
      expect(find.text(l.whenWereYouBorn).hitTestable(), findsNothing);
      expect(find.text(l.obWhyTitle).hitTestable(), findsOneWidget);
    });
  }
}
