import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:waysim/app/app.dart';
import 'package:waysim/app/cubit/locale_cubit.dart';
import 'package:waysim/app/session_coordinator.dart';
import 'package:waysim/app/view/home_shell.dart';
import 'package:waysim/core/di/injector.dart';
import 'package:waysim/core/error/failure.dart';
import 'package:waysim/core/services/esim_support_cubit.dart';
import 'package:waysim/core/services/push_router.dart';
import 'package:waysim/core/theme/app_theme.dart';
import 'package:waysim/core/utils/result.dart';
import 'package:waysim/core/widgets/error_view.dart';
import 'package:waysim/features/friends/presentation/view/scan_friend_page.dart';
import 'package:waysim/features/profile/presentation/widgets/avatar_button.dart';
import 'package:waysim/features/purchase/presentation/purchase_flow.dart';
import 'package:waysim/features/rewards/domain/entities/rewards_entities.dart';
import 'package:waysim/features/rewards/presentation/view/reward_events_host.dart';
import 'package:waysim/l10n/app_localizations.dart';
import 'package:waysim/core/widgets/app_button.dart';
import 'package:waysim/features/auth/domain/repositories/auth_repository.dart';
import 'package:waysim/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:waysim/features/auth/presentation/view/login_page.dart';
import 'package:waysim/features/catalog/presentation/cubit/catalog_cubit.dart';
import 'package:waysim/features/config/presentation/cubit/config_cubit.dart';
import 'package:waysim/features/purchase/domain/repositories/purchase_repository.dart';
import 'package:waysim/features/purchase/presentation/cubit/quote_cubit.dart';

import '../helpers/load_fonts.dart';
import '../helpers/test_dependencies.dart';

class _NoQuote implements PurchaseRepository {
  @override
  dynamic noSuchMethod(Invocation invocation) =>
      Future<Result<OrderQuote>>.value(const Error(NetworkFailure()));
}

/// Pumps the app in English; [email] null stays a guest.
Future<GoRouter> _start(
  WidgetTester tester, {
  String? email = 'anna@example.com',
  bool events = false,
}) async {
  tester.view.physicalSize = const Size(390 * 3, 844 * 3);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  await tester.runAsync(() async {
    (await setUpTestDependencies()).rewardEvents = events;
    await getIt<CatalogCubit>().load();
    await getIt<EsimSupportCubit>().check();
    await getIt<ConfigCubit>().refresh();
    if (email == null) {
      await getIt<AuthCubit>().restore();
    } else {
      final result = await getIt<AuthRepository>().verifyCode(
        email: email,
        code: '123456',
      );
      getIt<AuthCubit>().signedIn(result.dataOrNull!.user);
    }
    getIt<SessionCoordinator>().start();
    getIt<LocaleCubit>().setLocale(const Locale('en'));
    await Future<void>.delayed(const Duration(milliseconds: 100));
  });
  await tester.pumpWidget(const App());
  await tester.pumpAndSettle();
  return GoRouter.of(
    tester.element(find.byType(HomeShell, skipOffstage: false)),
  );
}

Future<void> _openCheckout(WidgetTester tester, GoRouter router) async {
  unawaited(router.push('/destination/TR'));
  await tester.pumpAndSettle();
  await tester.tap(find.text(r'Buy for $5.99'));
  await tester.pumpAndSettle();
}

Future<void> _tap(WidgetTester tester, Finder finder) async {
  await tester.ensureVisible(finder);
  await tester.pumpAndSettle();
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

AppButton _pay(WidgetTester tester) =>
    tester.widget(find.byKey(const ValueKey('checkout-pay')));

void main() {
  setUpAll(loadAppFonts);

  testWidgets('coins lower the price of a checkout', (tester) async {
    final router = await _start(tester);
    await _openCheckout(tester, router);
    expect(_pay(tester).label, r'Pay $5.99');

    await _tap(tester, find.byKey(const ValueKey('checkout-coins')));
    expect(_pay(tester).label, r'Pay $2.39');
    expect(find.textContaining('paid with coins'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('a gift needs a friend, warns and ends without an eSIM', (
    tester,
  ) async {
    final router = await _start(tester);
    await _openCheckout(tester, router);

    await _tap(tester, find.byKey(const ValueKey('checkout-friend')));
    expect(_pay(tester).onPressed, isNull);

    await _tap(tester, find.text('Timur'));
    expect(find.textContaining('may not support eSIM'), findsOneWidget);
    await _tap(tester, find.text('Mila'));
    expect(find.textContaining('may not support eSIM'), findsNothing);

    await _tap(tester, find.byKey(const ValueKey('checkout-coins')));
    await _tap(tester, find.byKey(const ValueKey('checkout-pay')));
    expect(find.text('The gift is on its way'), findsOneWidget);
    expect(find.text('Go to My eSIM'), findsNothing);

    router.go('/profile');
    await tester.pumpAndSettle();
    unawaited(router.push('/orders'));
    await tester.pumpAndSettle();
    expect(find.text('Gift for Mila · −12 coins'), findsOneWidget);
    expect(find.text(r'−$2.39'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('no quote, no payment', (tester) async {
    final router = await _start(tester);
    getIt
      ..unregister<QuoteCubit>()
      ..registerFactoryParam<QuoteCubit, String, int?>(
        (id, days) => QuoteCubit(_NoQuote(), packageId: id, days: days),
      );
    await _openCheckout(tester, router);

    expect(_pay(tester).onPressed, isNull);
    expect(find.text('Retry'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('without the program nothing of it shows', (tester) async {
    final router = await _start(tester, email: 'new@example.com');
    unawaited(router.push('/profile'));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('profile-rewards-menu')), findsNothing);

    unawaited(router.push(PushRouter.routeForLink('waysim://coins')!));
    await tester.pumpAndSettle();
    expect(router.routerDelegate.currentConfiguration.uri.path, '/home');

    await _openCheckout(tester, router);
    expect(find.byKey(const ValueKey('checkout-friend')), findsNothing);
    expect(find.byKey(const ValueKey('checkout-coins')), findsNothing);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('a signed-out link goes through login', (tester) async {
    final router = await _start(tester, email: null);
    unawaited(router.push(PushRouter.routeForLink('waysim://friends')!));
    // The gate under the login page keeps spinning, so no pumpAndSettle.
    for (var i = 0; i < 10; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(find.byType(LoginPage), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('a reward screen shows once', (tester) async {
    await _start(tester, events: true);
    expect(find.byKey(const ValueKey('reward-event')), findsOneWidget);

    await _tap(tester, find.byKey(const ValueKey('reward-event-close')));
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('reward-event')), findsNothing);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('a gift started on a profile keeps its friend until it is paid', (
    tester,
  ) async {
    final router = await _start(tester);
    unawaited(router.push('/friends/A000127'));
    await tester.pumpAndSettle();
    await _tap(tester, find.text('Give an eSIM'));
    expect(giftFriendId, 'A000127');

    await _openCheckout(tester, router);
    expect(_pay(tester).onPressed, isNotNull);
    Navigator.of(
      tester.element(find.byKey(const ValueKey('checkout-pay'))),
    ).pop();
    await tester.pumpAndSettle();
    await tester.tap(find.text(r'Buy for $5.99'));
    await tester.pumpAndSettle();
    await _tap(tester, find.byKey(const ValueKey('checkout-coins')));
    await _tap(tester, find.byKey(const ValueKey('checkout-pay')));
    expect(find.text('The gift is on its way'), findsOneWidget);
    expect(giftFriendId, isNull);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('leaving the catalog forgets the friend', (tester) async {
    final router = await _start(tester);
    unawaited(router.push('/friends/A000127'));
    await tester.pumpAndSettle();
    await _tap(tester, find.text('Give an eSIM'));
    router.go('/profile');
    await tester.pumpAndSettle();
    expect(giftFriendId, isNull);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('a scanned friend link searches at once', (tester) async {
    final router = await _start(tester);
    final path = PushRouter.routeForLink(friendLink('A000127'));
    expect(path, '/friends/add?id=A000127');
    unawaited(router.push(path!));
    await tester.pumpAndSettle();
    expect(find.text('Mila'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });

  test('only our own codes give a friend id', () {
    expect(friendIdFromCode(friendLink('A000127')), 'A000127');
    expect(friendIdFromCode(' a000127 '), 'A000127');
    for (final code in [
      null,
      '',
      'https://evil.example/A000127',
      r'LPA:1$smdp.example.com$ABC',
      'waysim://friend/../coins',
    ]) {
      expect(friendIdFromCode(code), isNull, reason: code);
    }
  });

  testWidgets('a photo becomes a 512 px square PNG', (tester) async {
    await tester.runAsync(() async {
      final photo = await File(
        'assets/brand/waysim_google_play_feature_graphic_1024x500.png',
      ).readAsBytes();
      final avatar = await squareAvatar(photo);
      final image = await decodeImageFromList(avatar);
      expect((image.width, image.height), (512, 512));
      expect(avatar.length, lessThan(2 * 1024 * 1024));
      await expectLater(squareAvatar(Uint8List(8)), throwsA(anything));
    });
  });

  testWidgets('an error shows the id support needs', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('en'),
        theme: AppTheme.light,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: Scaffold(
          body: ErrorView(
            failure: const ServerFailure(statusCode: 500, requestId: 'req-7'),
            onRetry: () {},
          ),
        ),
      ),
    );
    expect(find.text('ID: req-7'), findsOneWidget);
  });

  testWidgets('with less motion a new level shows its final state at once', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('en'),
        theme: AppTheme.light,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context).copyWith(disableAnimations: true),
          child: child!,
        ),
        home: const RewardEventScreen(
          event: RewardEvent(
            id: 'e',
            type: RewardEventType.levelUp,
            level: 5,
            coins: 2,
          ),
        ),
      ),
    );
    await tester.pump();
    expect(find.text('+2 coins'), findsOneWidget);
    expect(tester.hasRunningAnimations, isFalse);
  });

  test('new pushes open their screens', () {
    String? route(String type, [Map<String, String> data = const {}]) =>
        PushRouter.routeFor({'type': type, ...data});
    expect(route('gift_received', {'giftId': 'g1'}), '/gifts/g1');
    expect(route('friend_request'), '/friends');
    expect(route('season_ending_top'), '/achievements');
    expect(route('referral_coins'), '/coins');
    expect(PushRouter.routeForLink('waysim://gifts/g1'), '/gifts/g1');
    expect(PushRouter.routeForLink('waysim://achievements'), '/achievements');
  });
}
