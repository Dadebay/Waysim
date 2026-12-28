import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:waysim/app/app.dart';
import 'package:waysim/app/cubit/locale_cubit.dart';
import 'package:waysim/app/session_coordinator.dart';
import 'package:waysim/app/view/home_shell.dart';
import 'package:waysim/core/di/injector.dart';
import 'package:waysim/core/localization/app_language.dart';
import 'package:waysim/core/services/esim_support_cubit.dart';
import 'package:waysim/features/auth/domain/repositories/auth_repository.dart';
import 'package:waysim/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:waysim/features/catalog/presentation/cubit/catalog_cubit.dart';
import 'package:waysim/features/config/presentation/cubit/config_cubit.dart';
import 'package:waysim/l10n/app_localizations.dart';

import '../helpers/load_fonts.dart';
import '../helpers/test_dependencies.dart';

void main() {
  setUpAll(loadAppFonts);

  for (final language in AppLanguage.values) {
    testWidgets('main screens fit a small phone in ${language.name}', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(360 * 3, 690 * 3);
      tester.view.devicePixelRatio = 3;
      addTearDown(tester.view.reset);
      await tester.runAsync(() async {
        (await setUpTestDependencies()).rewardEvents = true;
        await getIt<CatalogCubit>().load();
        await getIt<EsimSupportCubit>().check();
        await getIt<ConfigCubit>().refresh();
        final result = await getIt<AuthRepository>().verifyCode(
          email: 'anna@example.com',
          code: '123456',
        );
        getIt<AuthCubit>().signedIn(result.dataOrNull!.user);
        getIt<SessionCoordinator>().start();
        getIt<LocaleCubit>().setLocale(language.locale);
        await Future<void>.delayed(const Duration(milliseconds: 100));
      });
      await tester.pumpWidget(const App());
      await tester.pumpAndSettle();
      // The one-time gift screen is shown first.
      expect(tester.takeException(), isNull, reason: 'reward event');
      await tester.tap(find.byKey(const ValueKey('reward-event-close')));
      await tester.pumpAndSettle();
      final context = tester.element(find.byType(HomeShell));
      final router = GoRouter.of(context);
      final l10n = AppLocalizations.of(context);

      for (final path in [
        '/my-esim',
        '/profile',
        '/settings',
        '/balance/top-up',
        '/orders',
        '/esim/esim_seed_ge',
        '/achievements',
        '/tickets',
        '/coins',
        '/friends',
        '/friends/add',
        '/friends/blocked',
        '/friends/A000127',
        '/gifts',
        '/gifts/gift_received',
        '/gifts/gift_sent',
        '/referral',
        '/destination/TR',
      ]) {
        unawaited(router.push(path));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull, reason: path);
        if (path == '/destination/TR') {
          await tester.tap(find.text(l10n.buyFor(r'$5.99')));
          await tester.pumpAndSettle();
          expect(tester.takeException(), isNull, reason: 'confirm sheet');
          await tester.tap(find.byKey(const ValueKey('checkout-coins')));
          await tester.pumpAndSettle();
          await tester.tap(find.byKey(const ValueKey('checkout-friend')));
          await tester.pumpAndSettle();
          await tester.tap(find.text('Timur'));
          await tester.pumpAndSettle();
          expect(tester.takeException(), isNull, reason: 'gift checkout');
          router.pop();
          await tester.pumpAndSettle();
        } else {
          router.pop();
          await tester.pumpAndSettle();
        }
      }
      await tester.pumpWidget(const SizedBox());
    });
  }
}
