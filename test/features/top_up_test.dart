import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:waysim/core/error/failure.dart';
import 'package:waysim/core/services/store_purchases.dart';
import 'package:waysim/core/utils/formatters/money.dart';
import 'package:waysim/core/utils/result.dart';
import 'package:waysim/features/wallet/domain/entities/wallet_entities.dart';
import 'package:waysim/features/wallet/domain/repositories/wallet_repository.dart';
import 'package:waysim/features/wallet/presentation/cubit/top_up_cubit.dart';
import 'package:waysim/features/wallet/presentation/cubit/wallet_cubit.dart';

import '../helpers/test_dependencies.dart';

class _Wallet implements WalletRepository {
  Result<Money> result = const Success(Money(100));

  @override
  Future<Result<Money>> balance() async => result;
  @override
  Future<Result<TopUpSession>> payment(String id) => throw UnimplementedError();
  @override
  Future<Result<List<Map<String, dynamic>>>> ledger() =>
      throw UnimplementedError();
  @override
  Future<Result<List<WalletOrder>>> orders(OrderType type) =>
      throw UnimplementedError();
  @override
  Future<Result<WalletOrder>> order(String id) => throw UnimplementedError();
}

class _Store extends MockStorePurchases {
  _Store() : super((_) {});

  StorePurchaseResult result = StorePurchaseResult.completed;
  final bought = <(String, String)>[];

  @override
  Future<StorePurchaseResult> buy(String userId, StoreTopUp topUp) async {
    bought.add((userId, topUp.id));
    return result;
  }
}

void main() {
  late _Wallet wallet;
  late _Store store;

  setUp(() {
    WidgetsFlutterBinding.ensureInitialized();
    wallet = _Wallet();
    store = _Store();
  });

  Future<TopUpCubit> open({int? needed, String? userId = 'A001248'}) async {
    final walletCubit = WalletCubit(wallet);
    final cubit = TopUpCubit(
      repository: wallet,
      wallet: walletCubit,
      analytics: RecordingAnalytics(),
      store: store,
      userId: userId,
      needed: needed == null ? null : Money(needed),
    );
    addTearDown(walletCubit.close);
    addTearDown(cubit.close);
    await cubit.initialize();
    return cubit;
  }

  test(
    'the cheapest top-up that covers the missing amount is chosen',
    () async {
      expect((await open()).state.selected, isNull);
      expect((await open(needed: 500)).state.selected?.credit.cents, 500);
      expect((await open(needed: 501)).state.selected?.credit.cents, 1000);
      expect((await open(needed: 99999)).state.selected?.credit.cents, 10000);
    },
  );

  test('only the backend balance counts as credited', () async {
    final cubit = await open(needed: 1000);
    await cubit.submit();
    expect(store.bought, [('A001248', 'waysim_topup_1000')]);
    expect(cubit.state.phase, TopUpPhase.paying);

    // The same balance again, then an error: still waiting.
    await cubit.checkNow();
    wallet.result = const Error(NetworkFailure());
    await cubit.checkNow();
    expect(cubit.state.phase, TopUpPhase.paying);

    wallet.result = const Success(Money(1100));
    await cubit.checkNow();
    expect(cubit.state.phase, TopUpPhase.credited);
  });

  test('nothing is bought without a user or a reachable backend', () async {
    await (await open(needed: 500, userId: null)).submit();
    final cubit = await open(needed: 500);
    wallet.result = const Error(NetworkFailure());
    await cubit.submit();
    expect(store.bought, isEmpty);
    expect(cubit.state.phase, TopUpPhase.form);
    expect(cubit.state.failure, isNotNull);
  });

  test('canceled, failed and pending purchases', () async {
    final cubit = await open(needed: 500);
    store.result = StorePurchaseResult.canceled;
    await cubit.submit();
    expect((cubit.state.phase, cubit.state.failure), (TopUpPhase.form, null));
    store.result = StorePurchaseResult.failed;
    await cubit.submit();
    expect(cubit.state.failure?.code, ApiCodes.cardFailed);
    store.result = StorePurchaseResult.pending;
    await cubit.submit();
    expect(cubit.state.phase, TopUpPhase.paying);
    expect(cubit.state.slow, isTrue);
  });
}
