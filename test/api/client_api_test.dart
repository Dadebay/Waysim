import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:waysim/core/error/failure.dart';
import 'package:waysim/core/utils/result.dart';
import 'package:waysim/core/services/push_router.dart';
import 'package:waysim/core/services/push_service.dart';
import 'package:waysim/features/notification/presentation/cubit/notification_prefs_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:waysim/core/network/api_client.dart';
import 'package:waysim/core/network/device_session.dart';
import 'package:waysim/core/network/interceptors/auth_interceptor.dart';
import 'package:waysim/core/network/api_helpers.dart';
import 'package:waysim/core/services/crash_report.dart';
import 'package:waysim/core/storage/local_storage.dart';
import 'package:waysim/core/storage/storage_keys.dart';
import 'package:waysim/core/utils/formatters/money.dart';
import 'package:waysim/features/auth/data/api_auth_repository.dart';
import 'package:waysim/features/auth/data/auth_token_refresher.dart';
import 'package:waysim/features/catalog/data/api_catalog_repository.dart';
import 'package:waysim/features/catalog/domain/entities/esim_package.dart';
import 'package:waysim/features/config/data/api_config_repository.dart';
import 'package:waysim/features/esim/data/api_esim_repository.dart';
import 'package:waysim/features/esim/domain/entities/esim.dart';
import 'package:waysim/features/esim/presentation/cubit/esim_list_cubit.dart';
import 'package:waysim/features/legal/data/api_legal_repository.dart';
import 'package:waysim/features/purchase/data/api_purchase_repository.dart';
import 'package:waysim/features/purchase/presentation/cubit/purchase_cubit.dart';
import 'package:waysim/features/referral/data/api_referral_repository.dart';
import 'package:waysim/features/support/data/api_support_repository.dart';
import 'package:waysim/features/support/presentation/cubit/chat_cubit.dart';
import 'package:waysim/features/wallet/data/api_wallet_repository.dart';
import 'package:waysim/features/wallet/domain/entities/wallet_entities.dart';
import 'package:waysim/features/wallet/presentation/cubit/wallet_cubit.dart';

import '../helpers/test_dependencies.dart';

class ContractAdapter implements HttpClientAdapter {
  ContractAdapter(this.respond);
  final FutureOr<Object?> Function(RequestOptions) respond;
  final requests = <RequestOptions>[];
  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(options);
    final value = await respond(options);
    if (value is ResponseBody) return value;
    return reply(value);
  }

  @override
  void close({bool force = false}) {}
}

ResponseBody reply(Object? data, [int status = 200]) => ResponseBody.fromString(
  jsonEncode(data),
  status,
  headers: {
    Headers.contentTypeHeader: [Headers.jsonContentType],
  },
);
Map<String, dynamic> body(RequestOptions request) => request.data is String
    ? jsonDecode(request.data as String) as Map<String, dynamic>
    : request.data as Map<String, dynamic>;
Dio transport(ContractAdapter adapter) =>
    Dio(BaseOptions(baseUrl: 'https://api.test'))..httpClientAdapter = adapter;
const package = {
  'id': 'pkg-1',
  'slug': 'TR_5_30',
  'name': 'Türkiye 5 GB',
  'dataBytes': 5368709120,
  'unlimited': false,
  'perDay': false,
  'days': 30,
  'priceCents': 599,
  'direction': {'kind': 'country', 'code': 'TR', 'name': 'Türkiye'},
  'topUpAllowed': true,
};
Map<String, dynamic> esim({bool detail = false}) => {
  'id': 'esim-1',
  'title': 'Türkiye · 5 GB · 30 days',
  'status': 'not_installed',
  'usage': {'usedBytes': 0, 'totalBytes': 5368709120},
  'package': {'id': 'pkg-1', 'locationCode': 'TR', 'directionKind': 'country'},
  if (detail)
    'install': {
      'iccid': '890000001',
      'smdpAddress': 'smdp.test',
      'activationCode': 'activation',
      'lpaString': 'LPA:1\$smdp.test\$activation',
      'appleUniversalLink':
          'https://esimsetup.apple.com/esim_qrcode_provisioning?carddata=test',
    },
  if (detail) 'topup': {'allowed': true, 'count': 0, 'max': 9},
};
Map<String, dynamic> payment([
  String status = 'pending',
  Map<String, dynamic> extra = const {},
]) => {
  'id': 'payment-1',
  'publicNo': 58012,
  'provider': 'stripe',
  'purpose': 'topup',
  'status': status,
  'amountCents': 2500,
  'creditedCents': status == 'credited' ? 2400 : null,
  'createdAt': '2026-10-16T11:00:00Z',
  ...extra,
};
void main() {
  late LocalStorage local;
  late MemorySecureStorage secure;
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    local = LocalStorageImpl(await SharedPreferences.getInstance());
    secure = MemorySecureStorage();
  });
  const deviceInfo = DeviceContext(
    platform: 'android',
    osVersion: '16',
    model: 'Test phone',
    appVersion: '1.0.0',
    buildNumber: '1',
    locale: 'en',
    flavor: 'dev',
    timezone: 'Asia/Ashgabat',
    isEmulator: true,
    isRooted: true,
  );

  test('meta supplies the support address', () async {
    final adapter = ContractAdapter((o) {
      expect(o.path, '/v1/meta');
      return {'supportEmail': 'help@waysim.co', 'maintenance': false};
    });
    final config = (await ApiConfigRepository(
      ApiClient(transport(adapter)),
    ).load()).dataOrNull!;
    expect(config.supportEmail, 'help@waysim.co');
  });

  test(
    'meta contacts keep the server labels and drop empty channels',
    () async {
      final adapter = ContractAdapter(
        (o) => {
          'supportEmail': 'old@waysim.co',
          'contacts': {
            'website': {'label': 'waysim.co', 'url': 'https://waysim.co'},
            'email': {
              'label': 'support@waysim.co',
              'url': 'mailto:support@waysim.co',
            },
            'telegram': {
              'label': '@waysim_support',
              'url': 'https://t.me/waysim_support',
            },
            'instagram': null,
            'youtube': {
              'label': 'Waysim',
              'url': 'https://youtube.com/@waysim',
            },
          },
        },
      );
      final config = (await ApiConfigRepository(
        ApiClient(transport(adapter)),
      ).load()).dataOrNull!;
      expect(config.contacts.website?.url, 'https://waysim.co');
      expect(config.contacts.telegram?.label, '@waysim_support');
      expect(config.contacts.instagram, isNull);
      expect(config.contacts.youtube?.url, 'https://youtube.com/@waysim');

      expect(config.supportEmail, 'support@waysim.co');
      expect(config.minTopUpCents, 100);
    },
  );

  test('invite links and a credited-payment push open the right screens', () {
    for (final link in [
      'https://waysim.co/r/A001248',
      'https://waysim.co/ru/r/A001248',
      'waysim://invite/A001248',
    ]) {
      expect(PushRouter.routeForLink(link), '/r/A001248', reason: link);
    }
    expect(PushRouter.routeForLink('https://waysim.co/xx/r/A001248'), isNull);
    expect(
      PushRouter.routeFor({
        'type': 'payment_credited',
        'deepLink': 'waysim://wallet',
        'paymentId': '01a125bb-c253-7672-be0a-bd2fcb9113e1',
      }),
      '/payments/01a125bb-c253-7672-be0a-bd2fcb9113e1',
    );
    expect(
      PushRouter.routeFor({
        'type': 'payment_credited',
        'paymentId': '../login',
      }),
      '/profile',
    );
  });

  test(
    'server push links map to supported screens and reject external commands',
    () {
      expect(
        PushRouter.routeFor({
          'type': 'broadcast',
          'deepLink': 'waysim://country/TR',
        }),
        '/destination/TR',
      );
      expect(
        PushRouter.routeFor({
          'type': 'broadcast',
          'deepLink': 'waysim://region/eu-42',
        }),
        '/destination/eu-42',
      );
      expect(
        PushRouter.routeFor({'type': 'esim_usage_low', 'esimId': 'esim-1'}),
        '/esim/esim-1',
      );
      expect(PushRouter.routeForLink('waysim://esims/esim-1'), '/esim/esim-1');
      expect(
        PushRouter.routeForLink('waysim://packages/pkg-1'),
        '/package/pkg-1',
      );
      expect(
        PushRouter.routeForLink('waysim://payment/payment-1'),
        '/payments/payment-1',
      );
      expect(PushRouter.routeForLink('https://evil.test/payment/1'), isNull);
      expect(PushRouter.routeForLink('waysim://esims/%2F%2Fevil.test'), isNull);
    },
  );

  test(
    'failed notification preference save rolls back and exposes failure',
    () async {
      HydratedBloc.storage = MemoryStorage();
      final saved = Completer<Result<void>>();
      final cubit = NotificationPrefsCubit(
        save: (esim, marketing) {
          expect(esim, true);
          expect(marketing, false);
          return saved.future;
        },
      );
      addTearDown(cubit.close);
      cubit.setNews(false);
      expect(cubit.state.news, false);
      final rollback = cubit.stream.firstWhere((s) => s.failure != null);
      saved.complete(const Error(NetworkFailure()));
      expect((await rollback).news, true);
    },
  );

  test(
    'parallel first requests register one install and use device bearer/header context',
    () async {
      final registration = ContractAdapter((o) {
        expect(o.path, '/v1/devices');
        expect(body(o)['platform'], 'android');
        expect(body(o)['installId'], matches(RegExp(r'^[0-9a-f-]{36}$')));
        expect(body(o), containsPair('timezone', 'Asia/Ashgabat'));
        expect(body(o), containsPair('isEmulator', true));
        expect(body(o), containsPair('isRooted', true));
        return {
          'device': {'id': 'device-1'},
          'deviceToken': 'guest-token',
          'user': null,
        };
      });
      await secure.saveTokens(accessToken: 'mock-session', refreshToken: 'old');
      final session = DeviceSession(
        ApiClient(transport(registration)),
        secure,
        local,
        deviceInfo,
      );
      final requests = ContractAdapter((o) {
        expect(o.headers['Authorization'], 'Bearer guest-token');
        expect(o.headers['X-Device-Id'], 'device-1');
        expect(o.headers['X-App-Version'], '1.0.0 (1)');
        return {};
      });
      final dio = transport(requests)
        ..interceptors.add(
          AuthInterceptor(
            secure,
            deviceSession: session,
            refresher: () => AuthTokenRefresher(secure),
          ),
        );
      await Future.wait([
        dio.get<dynamic>('/v1/catalog/home'),
        dio.get<dynamic>('/v1/catalog/search'),
      ]);
      expect(registration.requests, hasLength(1));
      final install = local.getString(StorageKeys.installId);
      await DeviceSession(
        ApiClient(transport(registration)),
        secure,
        local,
        deviceInfo,
      ).ensure();
      expect(body(registration.requests.last)['installId'], install);
      expect(await secure.readAccessToken(), isNull);

      final update = ContractAdapter((o) {
        expect(o.path, '/v1/devices/me');
        expect(body(o)['timezone'], 'Asia/Ashgabat');
        return {};
      });
      await session.update(ApiClient(transport(update)));
    },
  );

  test(
    'OTP contract validates invite, sends consent, rotates tokens and logout keeps device identity',
    () async {
      final adapter = ContractAdapter(
        (o) => switch (o.path) {
          '/v1/referral/codes/A001248' => {'valid': true},
          '/v1/auth/otp/request' => {
            'resendAfterSeconds': 90,
            'ttlSeconds': 600,
          },
          '/v1/auth/otp/verify' => {
            'user': {
              'id': 'A001248',
              'email': 'user@example.test',
              'name': 'User',
              'notifications': {'esim': true, 'marketing': false},
              'support': {'unread': 2},
            },
            'isNewUser': false,
            'tokens': {'accessToken': 'access', 'refreshToken': 'refresh'},
          },
          '/v1/auth/logout' => {'deviceToken': 'new-guest'},
          _ => throw StateError('Unexpected ${o.path}'),
        },
      );
      final api = ApiClient(transport(adapter));
      final repository = ApiAuthRepository(
        api,
        secure,
        DeviceSession(api, secure, local, deviceInfo),
      );
      expect(
        (await repository.requestCode(
          email: 'user@example.test',
          inviteCode: 'A001248',
        )).isSuccess,
        true,
      );
      expect(body(adapter.requests[1]), {
        'email': 'user@example.test',
        'adultConsent': true,
        'inviteCode': 'A001248',
      });
      expect(repository.resendAfterSeconds, 90);
      final login = await repository.verifyCode(
        email: 'user@example.test',
        code: '123456',
      );
      expect(login.dataOrNull!.user.notifyMarketing, false);
      expect(login.dataOrNull!.user.supportUnread, 2);
      expect(await secure.readRefreshToken(), 'refresh');
      await repository.signOut();
      expect(body(adapter.requests.last), {'refreshToken': 'refresh'});
      expect(await secure.readAccessToken(), isNull);
      expect(await secure.readDeviceToken(), 'new-guest');
    },
  );

  test('an invalid invite code stops before requesting an OTP', () async {
    final adapter = ContractAdapter((o) {
      expect(o.path, '/v1/referral/codes/INVALID');
      return {'valid': false};
    });
    final api = ApiClient(transport(adapter));
    final repository = ApiAuthRepository(
      api,
      secure,
      DeviceSession(api, secure, local, deviceInfo),
    );

    final result = await repository.requestCode(
      email: 'user@example.test',
      inviteCode: 'INVALID',
    );

    expect(result.failureOrNull, isA<ApiFailure>());
    expect(result.failureOrNull?.code, 'invite_code_invalid');
    expect(adapter.requests, hasLength(1));
  });

  for (final failureAt in [null, 'verification', 'push']) {
    test(
      'account deletion removes push token before deleting ($failureAt)',
      () async {
        var deleting = false;
        final adapter = ContractAdapter((o) {
          switch (o.path) {
            case '/v1/auth/otp/verify':
              if (deleting && failureAt == 'verification') {
                return reply({
                  'code': 'otp_invalid',
                  'message': 'Invalid code',
                }, 400);
              }
              return {
                'user': {'id': 'A001248', 'email': 'user@example.test'},
                'isNewUser': false,
                'tokens': {'accessToken': 'access', 'refreshToken': 'refresh'},
              };
            case '/v1/devices/me/push-token':
              expect(o.method, 'DELETE');
              expect(secure.readAccessToken(), completion('access'));
              return failureAt == 'push'
                  ? reply({'message': 'Unavailable'}, 503)
                  : reply(null, 204);
            case '/v1/me/delete':
              expect(o.method, 'POST');
              expect(body(o), {'confirm': true});
              return reply(null, 204);
            default:
              throw StateError('Unexpected ${o.path}');
          }
        });
        final api = ApiClient(transport(adapter));
        final repository = ApiAuthRepository(
          api,
          secure,
          DeviceSession(api, secure, local, deviceInfo),
        );
        await repository.verifyCode(email: 'user@example.test', code: '123456');
        adapter.requests.clear();
        deleting = true;
        final result = await repository.deleteAccount(code: '123456');
        expect(adapter.requests.map((o) => o.path).toList(), [
          '/v1/auth/otp/verify',
          if (failureAt != 'verification') '/v1/devices/me/push-token',
          if (failureAt == null) '/v1/me/delete',
        ]);
        expect(result.isSuccess, failureAt == null);
        expect(
          await secure.readAccessToken(),
          failureAt == null ? isNull : 'access',
        );
      },
    );
  }

  test(
    'devices use registered identity and revoke the chosen id, not the model',
    () async {
      await secure.saveDeviceId('old-install');
      final adapter = ContractAdapter((o) {
        if (o.method == 'GET') {
          expect(o.path, '/v1/me/devices');
          return [
            {
              'id': 'current',
              'model': 'Samsung SM-A346E',
              'osVersion': 'Android 16',
              'current': true,
            },
            {
              'id': 'old-install',
              'model': 'Samsung SM-A346E',
              'osVersion': 'Android 16',
              'current': false,
            },
            {'id': 'iphone', 'model': 'iPhone11,6', 'osVersion': 'iOS 18.7.10'},
          ];
        }
        expect(o.method, 'DELETE');
        expect(o.path, '/v1/me/devices/old-install');
        return reply(null, 204);
      });
      final api = ApiClient(transport(adapter));
      final repository = ApiAuthRepository(
        api,
        secure,
        DeviceSession(api, secure, local, deviceInfo),
      );
      final devices = (await repository.devices()).dataOrNull!;
      expect(devices, hasLength(3));
      expect(devices.where((d) => d.isCurrent).single.id, 'current');
      expect((await repository.revokeDevice(devices[1].id)).isSuccess, true);
    },
  );

  test(
    'catalog maps home/search, per-day totals and detailed package fields',
    () async {
      final adapter = ContractAdapter(
        (o) => switch (o.path) {
          '/v1/catalog/home' => {
            'banners': [
              {
                'id': 'banner-1',
                'imageUrl': 'https://cdn.test/banner.png',
                'width': 1000,
                'height': 1000,
                'link': 'waysim://country/TR',
              },
            ],
            'local': [
              {'code': 'TR', 'name': 'Türkiye', 'fromCents': 99},
            ],
            'regional': [],
          },
          '/v1/catalog/search' => {
            'countries': [
              {'code': 'TR', 'name': 'Türkiye', 'fromCents': 99},
            ],
            'regions': [],
          },
          '/v1/catalog/locations/TR' => {
            'limited': [package],
            'unlimited': [
              {
                ...package,
                'id': 'daily',
                'unlimited': false,
                'perDay': true,
                'days': null,
                'dataBytes': 524288000,
                'priceCents': 199,
              },
            ],
            'perDay': {'minDays': 2, 'maxDays': 3},
          },
          '/v1/catalog/packages/daily' => {
            ...package,
            'id': 'daily',
            'unlimited': true,
            'perDay': true,
            'priceCents': 199,
            'network': '4G/5G',
            'hotspot': true,
          },
          _ => throw StateError('Unexpected ${o.path}'),
        },
      );
      final repo = ApiCatalogRepository(ApiClient(transport(adapter)), local);
      expect(
        (await repo.destinations()).dataOrNull!.single.nameFor('en'),
        'Türkiye',
      );
      expect(repo.banners!.single.link, 'waysim://country/TR');
      await repo.search('турция');
      expect(adapter.requests.last.queryParameters, {'q': 'турция'});
      final packages = (await repo.packages('TR')).dataOrNull!;
      expect(packages, hasLength(2));
      final daily = packages.singleWhere((p) => p.id == 'daily');
      expect(daily.kind, PackageKind.unlimited);
      expect(daily.price.cents, 398);
      expect(daily.purchaseDays, 2);
      expect(daily.minPurchaseDays, 2);
      expect(daily.maxPurchaseDays, 3);
      final threeDays = daily.withPurchaseDays(3);
      expect(threeDays.price.cents, 597);
      expect(threeDays.selectionKey, isNot(daily.selectionKey));
      final detail = (await repo.detail(threeDays)).dataOrNull!;
      expect(detail.purchaseDays, 3);
      expect(detail.price.cents, 597);
      expect(detail.network, '4G/5G');
    },
  );

  test(
    'location keeps all unlimited and limited API plans as separate cards',
    () async {
      final adapter = ContractAdapter((o) {
        expect(o.path, '/v1/catalog/locations/AL');
        return {
          'location': {'code': 'AL', 'kind': 'country', 'name': 'Albania'},
          'unlimited': [
            for (var i = 0; i < 5; i++)
              {
                ...package,
                'id': 'unlimited-$i',
                'direction': {
                  'kind': 'country',
                  'code': 'AL',
                  'name': 'Albania',
                },

                'unlimited': false,
                'perDay': true,
                'days': null,
              },
          ],
          'limited': [
            for (var i = 0; i < 9; i++)
              {
                ...package,
                'id': 'limited-$i',
                'direction': {
                  'kind': 'country',
                  'code': 'AL',
                  'name': 'Albania',
                },
              },
          ],
          'perDay': {'minDays': 1, 'maxDays': 30},
        };
      });
      final repo = ApiCatalogRepository(ApiClient(transport(adapter)), local);
      final plans = (await repo.packages('AL')).dataOrNull!;

      expect(plans, hasLength(14));
      expect(plans.where((p) => p.kind == PackageKind.unlimited), hasLength(5));
      expect(plans.where((p) => p.kind == PackageKind.limited), hasLength(9));
      expect(plans.map((p) => p.id).toSet(), hasLength(14));
      expect(plans.where((p) => p.dailyPrice != null), hasLength(5));
    },
  );

  test('regional location countries populate package coverage', () async {
    final adapter = ContractAdapter((o) {
      expect(o.path, '/v1/catalog/locations/GLOBAL');
      return {
        'location': {
          'code': 'GLOBAL',
          'kind': 'region',
          'countriesCount': 2,
          'countries': [
            {'code': 'TR', 'name': 'Türkiye'},
            {'code': 'XK', 'name': 'Kosovo'},
          ],
        },
        'limited': [
          {
            ...package,
            'id': 'global-1',
            'direction': {'kind': 'region', 'code': 'GLOBAL', 'name': 'Global'},
          },
        ],
        'unlimited': [],
      };
    });
    final plans = (await ApiCatalogRepository(
      ApiClient(transport(adapter)),
      local,
    ).packages('GLOBAL')).dataOrNull!;

    expect(plans.single.coverage, ['TR', 'XK']);
    expect(plans.single.coverageNames['XK'], 'Kosovo');
    expect(adapter.requests, hasLength(1));
  });

  test('regional coverage falls back to package detail', () async {
    final adapter = ContractAdapter(
      (o) => switch (o.path) {
        '/v1/catalog/locations/GLOBAL' => {
          'location': {'code': 'GLOBAL', 'kind': 'region', 'countriesCount': 2},
          'limited': [
            {
              ...package,
              'id': 'global-1',
              'direction': {
                'kind': 'region',
                'code': 'GLOBAL',
                'name': 'Global',
              },
            },
          ],
          'unlimited': [],
        },
        '/v1/catalog/packages/global-1' => {
          ...package,
          'coverage': [
            {'code': 'TR', 'name': 'Türkiye'},
            {'code': 'XK', 'name': 'Kosovo'},
          ],
        },
        _ => throw StateError('Unexpected ${o.path}'),
      },
    );
    final plans = (await ApiCatalogRepository(
      ApiClient(transport(adapter)),
      local,
    ).packages('GLOBAL')).dataOrNull!;

    expect(plans.single.coverage, ['TR', 'XK']);
    expect(plans.single.coverageNames['TR'], 'Türkiye');
    expect(adapter.requests, hasLength(2));
  });

  test(
    'purchase polls to done and retries the same order without another POST',
    () async {
      var polls = 0;
      final adapter = ContractAdapter(
        (o) => switch (o.path) {
          '/v1/orders' => {
            'order': {
              'id': 'order-1',
              'status': 'processing',
              'amountCents': 599,
            },
            'pollAfterMs': 1000,
          },
          '/v1/orders/order-1' => {
            'id': 'order-1',
            'status': ++polls < 2 ? 'processing' : 'done',
            'amountCents': 575,
            'esimId': 'esim-1',
          },
          _ => throw StateError('Unexpected ${o.path}'),
        },
      );
      final api = ApiClient(transport(adapter));
      final repo = ApiPurchaseRepository(api, delay: (_) async {});
      final result = await repo.buy(
        packageId: 'pkg-1',
        idempotencyKey: 'key-1',
        expectedPrice: const Money(599),
        days: 7,
      );
      expect(result.isSuccess, true);
      expect(result.dataOrNull!.orderId, 'order-1');
      expect(result.dataOrNull!.charged.cents, 575);
      expect(result.dataOrNull!.esimId, 'esim-1');
      expect(adapter.requests.first.headers['Idempotency-Key'], 'key-1');
      expect(body(adapter.requests.first), {
        'packageId': 'pkg-1',
        'days': 7,
        'expectedPriceCents': 599,
      });
      await repo.buy(
        packageId: 'pkg-1',
        idempotencyKey: 'key-1',
        expectedPrice: const Money(599),
        days: 7,
      );
      expect(adapter.requests.where((o) => o.method == 'POST'), hasLength(1));
    },
  );

  test('refunded order never produces success or a second charge', () async {
    final adapter = ContractAdapter(
      (o) => {
        'order': {
          'id': 'failed',
          'status': 'failed_refunded',
          'failedReason': 'supplier_balance',
        },
      },
    );
    final api = ApiClient(transport(adapter));
    final result = await ApiPurchaseRepository(api).buy(
      packageId: 'p',
      idempotencyKey: 'key',
      expectedPrice: const Money(500),
    );
    expect(result.failureOrNull?.code, 'order_failed_refunded');
    expect(adapter.requests, hasLength(1));
  });

  test('a completed order succeeds before eSIM and wallet reads', () async {
    final adapter = ContractAdapter(
      (o) => switch (o.path) {
        '/v1/orders' => {
          'order': {
            'id': 'order-done',
            'status': 'done',
            'amountCents': 575,
            'esimId': 'esim-1',
          },
        },
        _ => throw StateError('Post-purchase read is unavailable: ${o.path}'),
      },
    );
    final api = ApiClient(transport(adapter));
    final result = await ApiPurchaseRepository(api).buy(
      packageId: 'pkg-1',
      idempotencyKey: 'done-key',
      expectedPrice: const Money(599),
    );

    expect(result.isSuccess, true);
    expect(result.dataOrNull?.orderId, 'order-done');
    expect(result.dataOrNull?.charged.cents, 575);
    expect(adapter.requests.map((o) => o.path), ['/v1/orders']);
  });

  test('a completed order without an eSIM ID still reports success', () async {
    final adapter = ContractAdapter(
      (o) => {
        'order': {'id': 'order-done', 'status': 'done', 'amountCents': 575},
      },
    );
    final result = await ApiPurchaseRepository(ApiClient(transport(adapter)))
        .buy(
          packageId: 'pkg-1',
          idempotencyKey: 'done-key',
          expectedPrice: const Money(599),
        );

    expect(result.isSuccess, true);
    expect(result.dataOrNull?.esimId, isNull);
    expect(adapter.requests, hasLength(1));
  });

  test(
    'purchase success survives failed background eSIM and wallet loads',
    () async {
      final detail = Completer<Object?>();
      final walletRead = Completer<Object?>();
      final readsStarted = Completer<void>();
      final requested = <String>{};
      final adapter = ContractAdapter((o) {
        if (o.path == '/v1/esims/esim-1' || o.path == '/v1/wallet') {
          requested.add(o.path);
          if (requested.length == 2) readsStarted.complete();
        }
        return switch (o.path) {
          '/v1/orders' => {
            'order': {
              'id': 'order-done',
              'status': 'done',
              'amountCents': 575,
              'esimId': 'esim-1',
            },
          },
          '/v1/esims/esim-1' => detail.future,
          '/v1/wallet' => walletRead.future,
          _ => throw StateError('Unexpected ${o.path}'),
        };
      });
      final api = ApiClient(transport(adapter));
      final esims = EsimListCubit(ApiEsimRepository(api, local));
      final wallet = WalletCubit(ApiWalletRepository(api));
      final cubit = PurchaseCubit(
        repository: ApiPurchaseRepository(api),
        wallet: wallet,
        esims: esims,
        pushGate: PushPermissionGate(NoopPushService(), local),
        analytics: RecordingAnalytics(),
        package: const EsimPackage(
          id: 'pkg-1',
          destinationCode: 'TR',
          kind: PackageKind.limited,
          days: 7,
          price: Money(599),
        ),
      );
      addTearDown(cubit.close);
      addTearDown(esims.close);
      addTearDown(wallet.close);

      await cubit.run();
      expect(cubit.state.phase, PurchasePhase.success);
      await readsStarted.future.timeout(const Duration(seconds: 2));
      expect(
        adapter.requests.map((o) => o.path),
        containsAll(['/v1/orders', '/v1/esims/esim-1', '/v1/wallet']),
      );

      detail.complete(reply({'error': 'unavailable'}, 503));
      walletRead.complete(reply({'error': 'unavailable'}, 503));
      await Future<void>.delayed(Duration.zero);
      expect(cubit.state.phase, PurchasePhase.success);
    },
  );

  test('completed purchase hydrates eSIM and balance after success', () async {
    final adapter = ContractAdapter(
      (o) => switch (o.path) {
        '/v1/orders' => {
          'order': {
            'id': 'order-done',
            'status': 'done',
            'amountCents': 575,
            'esimId': 'esim-1',
          },
        },
        '/v1/esims/esim-1' => esim(detail: true),
        '/v1/catalog/packages/pkg-1' => package,
        '/v1/wallet' => {'balanceCents': 1851},
        _ => throw StateError('Unexpected ${o.path}'),
      },
    );
    final api = ApiClient(transport(adapter));
    final esims = EsimListCubit(ApiEsimRepository(api, local));
    final wallet = WalletCubit(ApiWalletRepository(api));
    final cubit = PurchaseCubit(
      repository: ApiPurchaseRepository(api),
      wallet: wallet,
      esims: esims,
      pushGate: PushPermissionGate(NoopPushService(), local),
      analytics: RecordingAnalytics(),
      package: const EsimPackage(
        id: 'pkg-1',
        destinationCode: 'TR',
        kind: PackageKind.limited,
        days: 7,
        price: Money(599),
      ),
    );
    addTearDown(cubit.close);
    addTearDown(esims.close);
    addTearDown(wallet.close);

    final loadedEsim = cubit.stream.firstWhere((s) => s.esim != null);
    final loadedBalance = wallet.stream.firstWhere((s) => s.balance != null);
    await cubit.run();
    expect(cubit.state.phase, PurchasePhase.success);
    await Future.wait([
      loadedEsim.timeout(const Duration(seconds: 2)),
      loadedBalance.timeout(const Duration(seconds: 2)),
    ]);
    expect(cubit.state.esim?.lpa, 'LPA:1\$smdp.test\$activation');
    expect(wallet.state.balance, const Money(1851));
    expect(esims.byId('esim-1'), isNotNull);
  });

  test('payment statuses', () {
    for (final (status, expected) in [
      ('credited', TopUpStatus.credited),
      ('review_late', TopUpStatus.review),
      ('disputed', TopUpStatus.review),
      ('refunded', TopUpStatus.refunded),
      ('failed', TopUpStatus.failed),
    ]) {
      expect(paymentStatus(status), expected, reason: status);
    }
  });

  test('unknown payment and order statuses remain in progress', () {
    expect(paymentStatus('provider_new_state'), TopUpStatus.processing);
    expect(
      walletOrderFromApi({
        'id': 'order-1',
        'publicNo': 1,
        'status': 'provider_new_state',
        'amountCents': 100,
      }, OrderType.purchase).outcome,
      OrderOutcome.processing,
    );
  });

  test('languages the backend does not know are sent as English', () async {
    final adapter = ContractAdapter((o) => {'documents': <Object>[]});
    final repo = ApiLegalRepository(ApiClient(transport(adapter)));
    await repo.documents('tr');
    await repo.documents('ru');
    expect(adapter.requests.map((o) => o.queryParameters['locale']), [
      'en',
      'ru',
    ]);
  });

  test('payment details load by public number with card and refund', () async {
    final adapter = ContractAdapter(
      (o) => payment('credited', {
        'publicNo': 58008,
        'refundedCents': 300,
        'method': {
          'type': 'card',
          'brand': 'visa',
          'last4': '4242',
          'wallet': 'apple_pay',
        },
      }),
    );
    final details = (await ApiWalletRepository(
      ApiClient(transport(adapter)),
    ).payment('58008')).dataOrNull!;

    expect(adapter.requests.single.path, '/v1/payments/58008');
    expect(details.publicNo, 58008);
    expect(details.info.card, 'Visa •••• 4242 · Apple Pay');
    expect(details.refunded.cents, 300);
  });

  test('purchase order details load by UUID', () async {
    final adapter = ContractAdapter(
      (request) => switch (request.path) {
        '/v1/orders/order-uuid' => {
          'id': 'order-uuid',
          'publicNo': 10234,
          'kind': 'purchase',
          'status': 'done',
          'title': 'Türkiye 5 GB',
          'slug': 'TR_5_30',
          'amountCents': 599,
          'esimId': 'esim-uuid',
          'createdAt': '2026-10-22T10:00:00Z',
          'doneAt': '2026-10-22T10:00:30Z',
        },
        _ => throw StateError('Unexpected ${request.path}'),
      },
    );
    final repo = ApiWalletRepository(ApiClient(transport(adapter)));
    final order = (await repo.order('order-uuid')).dataOrNull!;

    expect(adapter.requests.single.path, '/v1/orders/order-uuid');
    expect(order.number, '10234');
    expect(order.outcome, OrderOutcome.completed);
    expect(order.slug, 'TR_5_30');
    expect(order.esimId, 'esim-uuid');
    expect(order.doneAt, DateTime.utc(2026, 10, 22, 10, 0, 30));
  });

  test('purchase history reads order list and maps its status', () async {
    final adapter = ContractAdapter(
      (request) => switch (request.path) {
        '/v1/orders' => {
          'items': [
            {
              'id': 'order-uuid',
              'publicNo': 10234,
              'kind': 'purchase',
              'status': 'processing',
              'title': 'Türkiye 5 GB',
              'amountCents': 599,
              'createdAt': '2026-10-22T10:00:00Z',
            },
          ],
          'nextCursor': null,
        },
        _ => throw StateError('Unexpected ${request.path}'),
      },
    );
    final result = await ApiWalletRepository(
      ApiClient(transport(adapter)),
    ).orders(OrderType.purchase);

    expect(adapter.requests.single.path, '/v1/orders');
    expect(result.dataOrNull, hasLength(1));
    expect(result.dataOrNull!.single.id, 'order-uuid');
    expect(result.dataOrNull!.single.outcome, OrderOutcome.processing);
  });

  test(
    'cursor APIs aggregate pages; loops fail instead of running forever',
    () async {
      final adapter = ContractAdapter(
        (o) => {
          'items': [
            {'id': o.queryParameters['cursor'] ?? 'first'},
          ],
          'nextCursor': o.queryParameters['cursor'] == null ? 'next' : null,
        },
      );
      expect(
        await apiPages(ApiClient(transport(adapter)), '/list'),
        hasLength(2),
      );
      final repeated = ContractAdapter(
        (o) => {'items': [], 'nextCursor': 'same'},
      );
      expect(
        apiPages(ApiClient(transport(repeated)), '/list'),
        throwsA(isA<Exception>()),
      );
    },
  );

  test(
    'eSIM list gets both tabs and refresh does not fabricate an installation',
    () async {
      final adapter = ContractAdapter(
        (o) => switch (o.path) {
          '/v1/esims' => {
            'items': o.queryParameters['tab'] == 'current' ? [esim()] : [],
            'nextCursor': null,
          },
          '/v1/catalog/packages/pkg-1' => package,
          '/v1/esims/esim-1' ||
          '/v1/esims/esim-1/refresh' => esim(detail: true),
          _ => throw StateError('Unexpected ${o.path}'),
        },
      );
      final repo = ApiEsimRepository(ApiClient(transport(adapter)), local);
      expect((await repo.list()).dataOrNull, hasLength(1));
      expect(
        (await repo.bindToDevice(
          'esim-1',
          deviceName: 'phone',
        )).dataOrNull!.status,
        EsimStatus.notInstalled,
      );
      await repo.refresh('esim-1');
      expect(adapter.requests.last.method, 'POST');
      expect(adapter.requests.last.path, '/v1/esims/esim-1/refresh');
    },
  );

  test('padded install details give an encoded one-tap link', () async {
    final padded = esim(detail: true)
      ..['install'] = {
        'iccid': '890000001',
        'smdpAddress': ' smdp.test\n',
        'activationCode': 'activation ',
      };
    final adapter = ContractAdapter(
      (o) => switch (o.path) {
        '/v1/catalog/packages/pkg-1' => package,
        '/v1/esims/esim-1' => padded,
        _ => throw StateError('Unexpected ${o.path}'),
      },
    );
    final repo = ApiEsimRepository(ApiClient(transport(adapter)), local);
    final installed = (await repo.bindToDevice(
      'esim-1',
      deviceName: 'phone',
    )).dataOrNull!;

    expect(installed.lpa, 'LPA:1\$smdp.test\$activation');
    expect(
      installed.appleInstallUri.toString(),
      'https://esimsetup.apple.com/esim_qrcode_provisioning'
      '?carddata=LPA%3A1%24smdp.test%24activation',
    );
  });

  test(
    'legal and referral use server content including enabled flag and masked invitations',
    () async {
      final adapter = ContractAdapter(
        (o) => switch (o.path) {
          '/v1/legal' => {
            'documents': [
              {'key': 'acceptable_use'},
            ],
          },
          '/v1/legal/acceptable_use' => {
            'key': 'acceptable_use',
            'title': 'Fair use',
            'body': '# Rules\n\n**Read** these rules.',
          },
          '/v1/referral' => {
            'code': 'A001248',
            'link': 'https://waysim.co/r/A001248',
            'enabled': false,
            'bonusCents': 250,
            'rulesText': 'After first purchase',
            'stats': {'invited': 1, 'pending': 1, 'earnedCents': 0},
          },
          '/v1/referral/invitations' => {
            'items': [
              {
                'id': 'i1',
                'email': 'u***@test',
                'status': 'pending',
                'registeredAt': '2026-10-16T00:00:00Z',
              },
            ],
            'nextCursor': null,
          },
          _ => throw StateError('Unexpected ${o.path}'),
        },
      );
      final api = ApiClient(transport(adapter));
      final doc = (await ApiLegalRepository(
        api,
      ).documents('en')).dataOrNull!.single;
      expect(
        adapter.requests
            .where((r) => r.path.startsWith('/v1/legal'))
            .every((r) => r.queryParameters['locale'] == 'en'),
        isTrue,
      );
      expect(doc.id, 'acceptable-use');
      expect(doc.markdown, true);
      expect(doc.body, contains('**Read**'));
      final referral = (await ApiReferralRepository(api).load()).dataOrNull!;
      expect(referral.enabled, false);
      expect(referral.reward.cents, 250);
      expect(referral.invites.single.maskedEmail, 'u***@test');
    },
  );

  test(
    'support reads real messages and keeps replies sent before the user message',
    () async {
      final adapter = ContractAdapter((o) {
        if (o.path == '/v1/support/thread') {
          return {
            'messages': [
              {'id': '01', 'sender': 'user', 'text': 'first'},
            ],
          };
        }
        if (o.path == '/v1/support/read') return {'unread': 0};
        if (o.method == 'POST') {
          return {'id': '03', 'sender': 'user', 'text': 'follow up'};
        }
        expect(o.queryParameters['after'], '01');
        return {
          'items': [
            {'id': '02', 'sender': 'staff', 'text': 'reply'},
            {'id': '03', 'sender': 'user', 'text': 'follow up'},
          ],
          'nextAfter': '03',
        };
      });
      final cubit = ChatCubit(
        ApiSupportRepository(ApiClient(transport(adapter))),
      );
      addTearDown(cubit.close);
      await cubit.load();
      await cubit.send('follow up', language: 'en');
      await cubit.load();
      expect(cubit.state.messages.map((m) => m.id), ['01', '02', '03']);
      expect(cubit.state.messages.map((m) => m.text), [
        'first',
        'reply',
        'follow up',
      ]);
    },
  );

  test('support polls new replies after opening an empty thread', () async {
    final adapter = ContractAdapter((o) {
      if (o.path == '/v1/support/thread') return {'messages': <Object>[]};
      if (o.path == '/v1/support/messages') {
        expect(o.queryParameters['after'], '');
        return {
          'items': [
            {'id': '01', 'sender': 'staff', 'text': 'Hello'},
          ],
          'nextAfter': '01',
        };
      }
      if (o.path == '/v1/support/read') return {'unread': 0};
      throw StateError('Unexpected request: ${o.path}');
    });
    final cubit = ChatCubit(
      ApiSupportRepository(ApiClient(transport(adapter))),
    );
    addTearDown(cubit.close);

    await cubit.load();
    expect(cubit.state.messages, isEmpty);
    await cubit.load();

    expect(cubit.state.messages.single.text, 'Hello');
    expect(adapter.requests.map((request) => request.path), [
      '/v1/support/thread',
      '/v1/support/messages',
      '/v1/support/read',
    ]);
  });
}
