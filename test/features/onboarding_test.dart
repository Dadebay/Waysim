import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:waysim/app/app.dart';
import 'package:waysim/app/cubit/locale_cubit.dart';
import 'package:waysim/core/di/injector.dart';
import 'package:waysim/core/localization/app_language.dart';
import 'package:waysim/core/services/esim_support_cubit.dart';
import 'package:waysim/core/storage/local_storage.dart';
import 'package:waysim/core/storage/storage_keys.dart';
import 'package:waysim/core/widgets/app_button.dart';
import 'package:waysim/features/catalog/presentation/cubit/catalog_cubit.dart';
import 'package:waysim/features/onboarding/intro_gate.dart';
import 'package:waysim/features/onboarding/onboarding_slides.dart';

import '../helpers/load_fonts.dart';
import '../helpers/test_dependencies.dart';

void main() {
  setUpAll(loadAppFonts);
  setUp(() async {
    await setUpTestDependencies();
    await getIt<CatalogCubit>().load();
    await getIt<EsimSupportCubit>().check();
  });

  bool? seen() => getIt<LocalStorage>().getBool(StorageKeys.onboardingSeen);

  Future<void> start(WidgetTester tester) async {
    await tester.pumpWidget(const App(intro: true));
    await tester.pump();
    expect(find.byType(OnboardingSlides), findsNothing);
    await tester.pump(IntroGate.splashDuration);
    await tester.pumpAndSettle();
  }

  testWidgets('first start: splash, four slides, then never again', (
    tester,
  ) async {
    await start(tester);
    for (var slide = 1; slide <= 4; slide++) {
      expect(find.byType(OnboardingSlides), findsOneWidget, reason: '$slide');
      expect(seen(), isNull);
      await tester.tap(
        find.descendant(
          of: find.byType(OnboardingSlides),
          matching: find.byType(AppButton),
        ),
      );
      await tester.pumpAndSettle();
    }
    expect(find.byType(OnboardingSlides), findsNothing);
    expect(seen(), isTrue);

    await tester.pumpWidget(const SizedBox());
    await start(tester);
    expect(find.byType(OnboardingSlides), findsNothing);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('Skip closes the slides for good', (tester) async {
    await start(tester);
    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();
    expect(find.byType(OnboardingSlides), findsNothing);
    expect(seen(), isTrue);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('slides fit a small phone in every language', (tester) async {
    tester.view.physicalSize = const Size(360 * 3, 640 * 3);
    tester.view.devicePixelRatio = 3;
    tester.platformDispatcher.textScaleFactorTestValue = 1.3;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    for (final language in AppLanguage.values) {
      getIt<LocaleCubit>().setLocale(language.locale);
      await start(tester);
      for (var slide = 1; slide <= 4; slide++) {
        expect(
          tester.takeException(),
          isNull,
          reason: '${language.name} $slide',
        );
        final button = find.descendant(
          of: find.byType(OnboardingSlides),
          matching: find.byType(AppButton),
        );
        expect(button.hitTestable(), findsOneWidget);
        if (slide < 4) await tester.tap(button);
        await tester.pumpAndSettle();
      }
      await tester.pumpWidget(const SizedBox());
    }
  });
}
