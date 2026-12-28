import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:waysim/core/error/failure.dart';
import 'package:waysim/core/network/api_client.dart';
import 'package:waysim/core/network/device_session.dart';
import 'package:waysim/core/services/crash_report.dart';
import 'package:waysim/core/services/esim_compatibility.dart';
import 'package:waysim/core/services/push_service.dart';
import 'package:waysim/core/storage/local_storage.dart';
import 'package:waysim/core/utils/formatters/money.dart';
import 'package:waysim/features/auth/data/api_auth_repository.dart';
import 'package:waysim/features/catalog/domain/entities/esim_package.dart';
import 'package:waysim/features/esim/data/api_esim_repository.dart';
import 'package:waysim/features/esim/domain/entities/esim.dart';
import 'package:waysim/features/esim/presentation/cubit/esim_list_cubit.dart';
import 'package:waysim/features/friends/data/api_friends_repository.dart';
import 'package:waysim/features/friends/domain/entities/friends_entities.dart';
import 'package:waysim/features/purchase/data/api_purchase_repository.dart';
import 'package:waysim/features/purchase/domain/repositories/purchase_repository.dart';
import 'package:waysim/features/purchase/presentation/cubit/purchase_cubit.dart';
import 'package:waysim/features/referral/data/api_referral_repository.dart';
import 'package:waysim/features/rewards/data/api_rewards_repository.dart';
import 'package:waysim/features/rewards/domain/entities/rewards_entities.dart';
import 'package:waysim/features/rewards/presentation/cubit/reward_events_cubit.dart';
import 'package:waysim/features/wallet/data/api_wallet_repository.dart';
import 'package:waysim/features/wallet/domain/entities/wallet_entities.dart';
import 'package:waysim/features/wallet/presentation/cubit/wallet_cubit.dart';
import 'package:waysim/mock/mock_backend.dart';

import '../helpers/test_dependencies.dart';
import 'client_api_test.dart' show ContractAdapter, body, reply, transport;

ApiClient client(ContractAdapter adapter) => ApiClient(transport(adapter));

const mila = {'id': 'A000127', 'nickname': 'Mila', 'level': 6};

const giftOrder = {
  'id': 'order-gift',
  'kind': 'gift',
  'status': 'done',
  'amountCents': 1000,
  'cashCents': 700,
  'coinsSpent': 10,
  'esimId': null,
  'gift': {'to': mila, 'wrap': 'blue', 'message': 'hi', 'status': 'teleported'},
};

const quote = {
  'amountCents': 2000,
  'coinsSpent': 10,
  'coinsCents': 300,
  'cashCents': 1700,
  'coinBalance': 12,
  'balanceCents': 2500,
  'enoughBalance': true,
  'coinsCoverAll': false,
  'items': [
    {'kind': 'purchase', 'amountCents': 1000, 'cashCents': 700},
    {
      'kind': 'gift',
      'amountCents': 1000,
      'cashCents': 1000,
      'to': mila,
      'esimSupported': false,
      'giftCoins': 2,
    },
  ],
};

class Phone implements EsimCompatibility {
  Phone(this.support);
  final EsimSupport support;
  @override
  Future<EsimSupport> check() async => support;
  @override
  Future<bool> supportsOneTapInstall() async => false;
  @override
  Future<String> deviceName() async => '';
}

void main() {
  late LocalStorage local;
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    local = LocalStorageImpl(await SharedPreferences.getInstance());
  });

  test('summary, coins and unknown enum values are read safely', () async {
    final adapter = ContractAdapter(
      (o) => switch (o.path) {
        '/v1/rewards' => {
          'enabled': true,
          'coins': {'balance': 7, 'valueCents': 210},
          'level': {'level': 3, 'name': 'Traveler', 'count': 4, 'left': 3},
          'levels': [
            {'level': 2, 'name': 'Tourist', 'need': 2, 'reached': true},
          ],
          'rules': {
            'coinCents': 30,
            'levelMinCents': 500,
            'giftMinCents': 1000,
            'refMinCents': 1000,
            'countryMinCents': 500,
          },
          'tickets': {
            'count': 1,
            'latest': [
              {
                'id': 't1',
                'coverage': {'kind': 'planet'},
              },
            ],
          },
          'invitation': {'by': mila, 'status': 'new_status', 'coins': 2},
        },
        '/v1/rewards/coins' => {
          'items': [
            {'id': 'c1', 'kind': 'spend_return', 'coins': 3},
            {'id': 'c2', 'kind': 'lottery', 'coins': -1},
          ],
          'nextCursor': null,
        },
        '/v1/rewards/tickets' => {
          'items': <Object>[],
          'nextCursor': null,
          'stats': {'trips': 5, 'daysOnline': 60},
        },
        '/v1/friends/search' => {...mila, 'relation': 'soulmate'},
        _ => throw StateError('Unexpected ${o.path}'),
      },
    );
    final repo = ApiRewardsRepository(client(adapter));
    final summary = (await repo.summary()).dataOrNull!;
    expect(summary.coins.value, const Money(210));
    expect(summary.rules.coinValue, const Money(30));
    expect(summary.latestTickets.single.coverageKind, CoverageKind.unknown);
    expect((await repo.coinEntries()).dataOrNull!.map((e) => e.kind), [
      CoinKind.spendReturn,
      CoinKind.unknown,
    ]);
    expect((await repo.tickets()).dataOrNull!.trips, 5);
    final found = await ApiFriendsRepository(client(adapter)).search('A000127');
    expect(found.dataOrNull!.relation, FriendRelation.unknown);
  });

  test('events the app cannot show are acknowledged', () async {
    var pages = 0;
    final adapter = ContractAdapter(
      (o) => o.method == 'POST'
          ? {'acknowledged': 1}
          : ++pages == 1
          ? [
              {'id': 'e1', 'type': 'confetti'},
            ]
          : [
              {'id': 'e2', 'type': 'level_up', 'level': 4},
            ],
    );
    final cubit = RewardEventsCubit(ApiRewardsRepository(client(adapter)));
    addTearDown(cubit.close);
    await cubit.load();
    expect(cubit.state.single.type, RewardEventType.levelUp);
    expect(body(adapter.requests[1]), {
      'ids': ['e1'],
    });
  });

  test('quote sends the choice without a price and reads the split', () async {
    final adapter = ContractAdapter((o) => quote);
    final result = await ApiPurchaseRepository(client(adapter)).quote(
      packageId: 'pkg-1',
      extras: const OrderExtras(
        coins: 10,
        alsoGift: GiftRequest(to: 'A000127'),
      ),
    );
    expect(adapter.requests.single.path, '/v1/orders/quote');
    expect(adapter.requests.single.headers['Idempotency-Key'], isNull);
    expect(body(adapter.requests.single), {
      'packageId': 'pkg-1',
      'coins': 10,
      'alsoGift': {'to': 'A000127'},
    });
    expect(result.dataOrNull!.cash, const Money(1700));
    expect(result.dataOrNull!.items.last.esimSupported, isFalse);
  });

  test('order body carries coins and gift; gift order has no eSIM', () async {
    final adapter = ContractAdapter(
      (o) => {'order': giftOrder, 'giftOrder': null},
    );
    final result = await ApiPurchaseRepository(client(adapter)).buy(
      packageId: 'pkg-1',
      idempotencyKey: 'key',
      expectedPrice: const Money(1000),
      extras: const OrderExtras(
        coins: 10,
        gift: GiftRequest(to: 'A000127', wrap: 'blue', message: 'hi'),
      ),
    );
    expect(body(adapter.requests.single), {
      'packageId': 'pkg-1',
      'coins': 10,
      'gift': {'to': 'A000127', 'wrap': 'blue', 'message': 'hi'},
      'expectedPriceCents': 1000,
    });
    expect(result.dataOrNull!.esimId, isNull);
    expect(result.dataOrNull!.charged, const Money(700));

    final order = walletOrderFromApi(giftOrder, OrderType.purchase);
    expect(order.isGift, isTrue);
    expect(order.coinsSpent, 10);
    expect(order.cash, const Money(700));
    expect(order.gift!.to!.nickname, 'Mila');
    expect(order.gift!.status, GiftStatus.unknown);
  });

  test('alsoGift returns the friend order id too', () async {
    final adapter = ContractAdapter(
      (o) => {
        'order': {'id': 'order-1', 'status': 'done', 'esimId': 'esim-1'},
        'giftOrder': {'id': 'order-2'},
      },
    );
    final result = await ApiPurchaseRepository(client(adapter)).buy(
      packageId: 'pkg-1',
      idempotencyKey: 'key',
      expectedPrice: const Money(2000),
      extras: const OrderExtras(alsoGift: GiftRequest(to: 'A000127')),
    );
    expect(result.dataOrNull!.giftOrderId, 'order-2');
  });

  test('coins cover everything: POST /v1/orders; a retry keeps the key, a new '
      'choice gets a new one', () async {
    var fail = true;
    final adapter = ContractAdapter((o) {
      if (o.path != '/v1/orders') return reply({'code': 'x'}, 503);
      if (fail) return reply({'code': 'insufficient_coins'}, 402);
      return {'order': giftOrder};
    });
    final api = client(adapter);
    final wallet = WalletCubit(ApiWalletRepository(api));
    final esims = EsimListCubit(ApiEsimRepository(api, local));
    addTearDown(wallet.close);
    addTearDown(esims.close);
    PurchaseCubit checkout(int coins) {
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
        extras: OrderExtras(coins: coins),
        quote: const OrderQuote(
          amount: Money(1000),
          coinsSpent: 34,
          coinsValue: Money(1000),
          cash: Money.zero(),
          coinBalance: 40,
          balance: Money.zero(),
          enoughBalance: true,
          coinsCoverAll: true,
        ),
      );
      addTearDown(cubit.close);
      return cubit;
    }

    final first = checkout(34);
    await first.run();
    expect(first.state.failure!.code, ApiCodes.insufficientCoins);
    fail = false;
    await first.run();
    expect(first.state.phase, PurchasePhase.success);
    await checkout(20).run();

    final sent = adapter.requests.where((o) => o.method == 'POST').toList();
    expect(sent.map((o) => o.path), everyElement('/v1/orders'));
    expect(body(sent.first)['expectedPriceCents'], 1000);
    final keys = [for (final o in sent) o.headers['Idempotency-Key']];
    expect(keys[0], keys[1]);
    expect(keys[2], isNot(keys[0]));
  });

  test('me without rewards is disabled; avatar upload is multipart', () async {
    var rewards = false;
    final adapter = ContractAdapter(
      (o) => {
        'id': 'A000003',
        'email': 'a@b.co',
        if (rewards) 'avatarUrl': 'https://api.test/a.png',
        if (rewards)
          'rewards': {'enabled': true, 'level': 3, 'coinBalance': 12},
      },
    );
    final secure = MemorySecureStorage();
    final repo = ApiAuthRepository(
      client(adapter),
      secure,
      DeviceSession(client(adapter), secure, local, DeviceContext.unknown),
    );
    final off = (await repo.updateName('a')).dataOrNull!;
    expect(off.rewards.enabled, isFalse);
    expect(off.avatarUrl, isNull);
    rewards = true;
    final on = (await repo.uploadAvatar(
      Uint8List.fromList([1, 2, 3]),
      'me.jpg',
    )).dataOrNull!;
    expect(on.rewards.coinBalance, 12);
    expect(on.avatarUrl, isNotNull);
    final file = (adapter.requests.last.data as FormData).files.single;
    expect(file.key, 'file');
    expect(file.value.contentType.toString(), 'image/jpeg');
  });

  test('referral switches to coins only when the server says so', () async {
    var coins = false;
    final adapter = ContractAdapter(
      (o) => o.path == '/v1/referral'
          ? {
              'code': 'A1',
              'link': 'https://waysim.co/r/A1',
              if (coins) 'reward': 'coins',
              if (coins) 'coins': {'inviter': 3, 'invitee': 2},
              'stats': {'earnedCoins': 6},
            }
          : {'items': <Object>[], 'nextCursor': null},
    );
    final repo = ApiReferralRepository(client(adapter));
    expect((await repo.load()).dataOrNull!.coins, isNull);
    coins = true;
    expect((await repo.load()).dataOrNull!.coins!.earned, 6);
  });

  test('a gifted eSIM keeps its sender in the offline copy', () async {
    final adapter = ContractAdapter(
      (o) => o.path.startsWith('/v1/esims')
          ? {
              'id': 'esim-1',
              'status': 'installed',
              'gift': {'id': 'g1', 'from': mila, 'message': 'hi'},
            }
          : reply({}, 404),
    );
    final esim = (await ApiEsimRepository(
      client(adapter),
      local,
    ).get('esim-1')).dataOrNull!;
    expect(esim.gift!.from!.nickname, 'Mila');
    expect(Esim.fromJson(esim.toJson()).gift, esim.gift);
  });

  test('device registration reports eSIM support only when known', () async {
    for (final (support, sent) in [
      (EsimSupport.yes, true),
      (EsimSupport.no, false),
      (EsimSupport.likely, null),
    ]) {
      final adapter = ContractAdapter(
        (o) => {
          'device': {'id': 'd1'},
          'deviceToken': 't',
          'signedIn': false,
        },
      );
      await DeviceSession(
        client(adapter),
        MemorySecureStorage(),
        local,
        DeviceContext.unknown,
        compatibility: Phone(support),
      ).ensure();
      expect(body(adapter.requests.single)['esimSupported'], sent);
    }
  });

  test(
    'mock: program only for the demo customer; alsoGift with coins',
    () async {
      final b = MockBackend(
        latency: Duration.zero,
        purchaseLatency: Duration.zero,
      );
      await b.verifyCode('new@example.com', '123456');
      expect(b.user!.rewards.enabled, isFalse);
      expect((await b.rewardsSummary()).dataOrNull!.enabled, isFalse);
      expect((await b.program((p) => p.overview())).isError, isTrue);
      expect((await b.referral()).dataOrNull!.coins, isNull);
      expect(
        (await b.quote('TR_5_30', const OrderExtras(coins: 1))).isError,
        isTrue,
      );

      await b.verifyCode('anna@example.com', '123456');
      expect(b.user!.rewards.enabled, isTrue);
      const extras = OrderExtras(
        coins: 5,
        alsoGift: GiftRequest(to: 'A000127'),
      );
      final q = (await b.quote('TR_5_30', extras)).dataOrNull!;
      expect(q.amount, const Money(1198));
      expect(q.cash, const Money(1048));
      final receipt = (await b.buy(
        'TR_5_30',
        'k',
        q.amount,
        extras: extras,
      )).dataOrNull!;
      expect(receipt.esimId, isNotNull);
      expect(receipt.giftOrderId, isNotNull);
      expect(receipt.balanceAfter, const Money(2450 - 1048));
      expect(b.user!.rewards.coinBalance, 7);
      final sent = await b.program((p) => p.giftList(GiftBox.sent));
      expect(sent.dataOrNull, hasLength(2));
      final stranger = await b.quote(
        'TR_5_30',
        const OrderExtras(gift: GiftRequest(to: 'A000098')),
      );
      expect(stranger.failureOrNull!.code, ApiCodes.notFriends);
    },
  );
}
