import '../../../../core/utils/formatters/money.dart';
import '../../../../core/utils/result.dart';
import '../../../esim/domain/entities/esim.dart';
import '../entities/order_entities.dart';

export '../entities/order_entities.dart';

class PurchaseReceipt {
  const PurchaseReceipt({
    required this.orderId,
    required this.charged,
    required this.esimId,
    this.esim,
    this.balanceAfter,
    this.giftOrderId,
  });

  final String orderId;
  final Money charged;
  final String? esimId;
  final Esim? esim;
  final Money? balanceAfter;

  /// The friend's order of an `alsoGift`.
  final String? giftOrderId;
}

abstract interface class PurchaseRepository {
  /// Nothing is charged.
  Future<Result<OrderQuote>> quote({
    required String packageId,
    int? days,
    OrderExtras extras = const OrderExtras(),
  });

  /// Paid from the balance. [expectedPrice] is the total before coins, both
  /// eSIMs of an `alsoGift` included. A gift order has no `esimId`.
  Future<Result<PurchaseReceipt>> buy({
    required String packageId,
    required String idempotencyKey,
    required Money expectedPrice,
    int? days,
    OrderExtras extras = const OrderExtras(),
    bool Function()? cancelled,
  });

  Future<Result<PurchaseReceipt>> topUp({
    required String esimId,
    required String packageId,
    required String idempotencyKey,
    required Money expectedPrice,
    int? days,
    bool Function()? cancelled,
  });
}
