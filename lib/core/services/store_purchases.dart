import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:purchases_flutter/purchases_flutter.dart';

import '../constants/app_environment.dart';
import '../utils/app_logger.dart';
import '../utils/formatters/money.dart';

/// A top-up sold in the App Store / Google Play. [price] is what the store
/// charges, in the user's currency; [credit] is what the balance gets.
class StoreTopUp {
  const StoreTopUp({
    required this.id,
    required this.credit,
    required this.price,
  });

  final String id;
  final Money credit;
  final String price;
}

enum StorePurchaseResult {
  /// The store took the money. The balance grows only when RevenueCat has
  /// told the backend, so the app never credits anything itself.
  completed,

  /// Waits for the store: a parent's approval or a slow payment method.
  pending,
  canceled,
  failed,
}

abstract interface class StorePurchases {
  /// Cheapest first; empty when the store cannot sell right now.
  Future<List<StoreTopUp>> topUps(String userId);

  /// [userId] is the public id (A001248) the backend credits.
  Future<StorePurchaseResult> buy(String userId, StoreTopUp topUp);
}

class RevenueCatPurchases implements StorePurchases {
  /// `waysim_topup_<cents>`: the same ids in App Store Connect, Google Play
  /// and RevenueCat; the backend reads the credited amount from them.
  static const _prefix = 'waysim_topup_';
  static const _cents = [500, 1000, 2000, 5000, 10000];

  static String get _apiKey => defaultTargetPlatform == TargetPlatform.iOS
      ? AppEnvironment.revenueCatIosKey
      : AppEnvironment.revenueCatAndroidKey;

  Map<String, StoreProduct> _products = {};

  Future<void> _signIn(String userId) async {
    if (!await Purchases.isConfigured) {
      await Purchases.configure(
        PurchasesConfiguration(_apiKey)..appUserID = userId,
      );
    } else if (await Purchases.appUserID != userId) {
      await Purchases.logIn(userId);
    }
  }

  @override
  Future<List<StoreTopUp>> topUps(String userId) async {
    if (_apiKey.isEmpty) return const [];
    try {
      await _signIn(userId);
      final products = await Purchases.getProducts([
        for (final cents in _cents) '$_prefix$cents',
      ], productCategory: ProductCategory.nonSubscription);
      _products = {for (final p in products) p.identifier: p};
      return [
        for (final cents in _cents)
          if (_products['$_prefix$cents'] case final product?)
            StoreTopUp(
              id: product.identifier,
              credit: Money(cents),
              price: product.priceString,
            ),
      ];
    } on PlatformException catch (e) {
      AppLogger.w(
        '[STORE] Products failed: ${PurchasesErrorHelper.getErrorCode(e).name}',
      );
      return const [];
    }
  }

  @override
  Future<StorePurchaseResult> buy(String userId, StoreTopUp topUp) async {
    final product = _products[topUp.id];
    if (product == null) return StorePurchaseResult.failed;
    try {
      await _signIn(userId);
      await Purchases.purchase(PurchaseParams.storeProduct(product));
      return StorePurchaseResult.completed;
    } on PlatformException catch (e) {
      final code = PurchasesErrorHelper.getErrorCode(e);
      if (code != PurchasesErrorCode.purchaseCancelledError) {
        AppLogger.w('[STORE] Purchase not completed: ${code.name}');
      }
      return switch (code) {
        PurchasesErrorCode.purchaseCancelledError =>
          StorePurchaseResult.canceled,
        PurchasesErrorCode.paymentPendingError => StorePurchaseResult.pending,
        _ => StorePurchaseResult.failed,
      };
    }
  }
}

/// Mock API builds: every purchase goes through and is credited at once.
class MockStorePurchases implements StorePurchases {
  const MockStorePurchases(this._credit);

  final void Function(Money amount) _credit;

  @override
  Future<List<StoreTopUp>> topUps(String userId) async => const [
    StoreTopUp(id: 'waysim_topup_500', credit: Money(500), price: r'$4.99'),
    StoreTopUp(id: 'waysim_topup_1000', credit: Money(1000), price: r'$9.99'),
    StoreTopUp(id: 'waysim_topup_2000', credit: Money(2000), price: r'$19.99'),
    StoreTopUp(id: 'waysim_topup_5000', credit: Money(5000), price: r'$49.99'),
    StoreTopUp(
      id: 'waysim_topup_10000',
      credit: Money(10000),
      price: r'$99.99',
    ),
  ];

  @override
  Future<StorePurchaseResult> buy(String userId, StoreTopUp topUp) async {
    _credit(topUp.credit);
    return StorePurchaseResult.completed;
  }
}
