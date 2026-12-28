import '../../../core/error/exceptions.dart';
import '../../../core/network/api_client.dart';
import '../../../core/network/api_helpers.dart';
import '../../../core/network/api_response.dart';
import '../../../core/utils/formatters/money.dart';
import '../../../core/utils/app_logger.dart';
import '../../../core/utils/result.dart';
import '../../friends/data/api_friends_repository.dart' show personOrNull;
import '../domain/repositories/purchase_repository.dart';

class ApiPurchaseRepository implements PurchaseRepository {
  ApiPurchaseRepository(this.api, {this.delay = Future<void>.delayed});
  final ApiClient api;
  final Future<void> Function(Duration) delay;
  final _orders = <String, String>{};

  /// The friend's order of an `alsoGift`, per key.
  final _giftOrders = <String, String>{};

  static Map<String, dynamic> _checkout(
    String packageId,
    int? days,
    OrderExtras extras,
  ) {
    Map<String, dynamic> gift(GiftRequest g) => {
      'to': g.to,
      'wrap': ?g.wrap,
      'message': ?g.message,
    };
    return {
      'packageId': packageId,
      'days': ?days,
      if (extras.coins > 0) 'coins': extras.coins,
      if (extras.gift case final g?) 'gift': gift(g),
      if (extras.alsoGift case final g?) 'alsoGift': gift(g),
    };
  }

  @override
  Future<Result<OrderQuote>> quote({
    required String packageId,
    int? days,
    OrderExtras extras = const OrderExtras(),
  }) => apiResult(() async {
    final j = asMap(
      await api.post(
        '/v1/orders/quote',
        data: _checkout(packageId, days, extras),
      ),
    );
    return OrderQuote(
      amount: Money(j.reqInt('amountCents')),
      coinsSpent: j.reqInt('coinsSpent'),
      coinsValue: Money(j.reqInt('coinsCents')),
      cash: Money(j.reqInt('cashCents')),
      coinBalance: j.intVal('coinBalance'),
      balance: Money(j.reqInt('balanceCents')),
      enoughBalance: j.boolVal('enoughBalance'),
      coinsCoverAll: j.boolVal('coinsCoverAll'),
      items: [
        for (final i in j.listOf('items'))
          QuoteItem(
            kind:
                QuoteItemKind.values.asNameMap()[i.str('kind')] ??
                QuoteItemKind.unknown,
            amount: Money(i.reqInt('amountCents')),
            coinsSpent: i.intVal('coinsSpent'),
            coinsValue: Money(i.intVal('coinsCents')),
            cash: Money(i.reqInt('cashCents')),
            to: personOrNull(i.mapOrNull('to')),
            esimSupported: i['esimSupported'] as bool?,
            levelStep: i.boolVal('levelStep'),
            giftCoins: i.intVal('giftCoins'),
            tooCheap: i.boolVal('tooCheap'),
          ),
      ],
    );
  });

  @override
  Future<Result<PurchaseReceipt>> buy({
    required String packageId,
    required String idempotencyKey,
    required Money expectedPrice,
    int? days,
    OrderExtras extras = const OrderExtras(),
    bool Function()? cancelled,
  }) => _order(
    '/v1/orders',
    idempotencyKey,
    // The total the user saw; a different current price answers
    // 409 price_changed and charges nothing.
    {
      ..._checkout(packageId, days, extras),
      'expectedPriceCents': expectedPrice.cents,
    },
    expectedPrice: expectedPrice,
    cancelled: cancelled,
  );
  @override
  Future<Result<PurchaseReceipt>> topUp({
    required String esimId,
    required String packageId,
    required String idempotencyKey,
    required Money expectedPrice,
    int? days,
    bool Function()? cancelled,
  }) => _order(
    '/v1/esims/${Uri.encodeComponent(esimId)}/topups',
    idempotencyKey,
    {'packageId': packageId, 'expectedPriceCents': expectedPrice.cents},
    expectedPrice: expectedPrice,
    cancelled: cancelled,
  );

  Future<Result<PurchaseReceipt>> _order(
    String path,
    String key,
    Map<String, dynamic> body, {
    required Money expectedPrice,
    bool Function()? cancelled,
  }) => apiResult(() async {
    Map<String, dynamic> order;
    var interval = 2000;
    final elapsed = Stopwatch()..start();
    final kind = path == '/v1/orders' ? 'purchase' : 'add-on';
    final keyTag = key.length <= 8 ? key : key.substring(0, 8);
    final existing = _orders[key];
    AppLogger.group(
      '[ORDER] ${existing == null ? 'Create' : 'Resume'} $kind',
      lines: [
        'packageId=${body['packageId']} days=${body['days'] ?? '-'} key=$keyTag',
        if (existing != null) 'orderId=$existing',
      ],
      level: Level.info,
    );
    if (existing != null) {
      order = asMap(
        await api.get('/v1/orders/${Uri.encodeComponent(existing)}'),
      );
    } else {
      final result = asMap(
        await api.post(path, data: body, headers: {'Idempotency-Key': key}),
      );
      order = asMap(result['order']);
      interval = result.intVal('pollAfterMs', 2000).clamp(1000, 10000);
      _orders[key] = order.str('id');
      if (result.mapOrNull('giftOrder')?.strOrNull('id') case final id?) {
        _giftOrders[key] = id;
      }
    }
    final orderId = order.str('id');
    final acceptedAmount = order.intOrNull('amountCents');
    var status = order.str('status');
    var polls = 0;
    AppLogger.group(
      '[ORDER] Accepted $kind',
      lines: [
        'orderId=$orderId number=${order['publicNo'] ?? '-'} status=$status',
        'amountCents=${order['amountCents'] ?? '-'} pollAfterMs=$interval',
      ],
      level: Level.info,
    );
    final deadline = DateTime.now().add(const Duration(minutes: 10));
    while (status == 'pending' || status == 'processing') {
      if (cancelled?.call() ?? false) {
        AppLogger.w(
          '[ORDER] View closed; orderId=$orderId continues on server',
        );
        throw const NetworkException('Order continues on the server');
      }
      if (DateTime.now().isAfter(deadline)) {
        AppLogger.w(
          '[ORDER] Poll timeout orderId=$orderId status=$status polls=$polls',
        );
        throw const TimeoutException();
      }
      await delay(Duration(milliseconds: interval));
      if (cancelled?.call() ?? false) {
        AppLogger.w(
          '[ORDER] View closed; orderId=$orderId continues on server',
        );
        throw const NetworkException('Order continues on the server');
      }
      order = asMap(
        await api.get('/v1/orders/${Uri.encodeComponent(orderId)}'),
      );
      polls++;
      final nextStatus = order.str('status');
      if (nextStatus != status) {
        AppLogger.i(
          '[ORDER] Status orderId=$orderId $status → $nextStatus '
          'polls=$polls elapsedMs=${elapsed.elapsedMilliseconds}',
        );
      }
      status = nextStatus;
    }
    if (status == 'failed_refunded') {
      AppLogger.w(
        '[ORDER] Refunded orderId=$orderId reason=${order['failedReason'] ?? '-'}',
      );
      throw ServerException(
        'Order failed and was refunded',
        code: 'order_failed_refunded',
        details: {'reason': order['failedReason']},
      );
    }
    final esimId = order.strOrNull('esimId');
    if (status != 'done') {
      AppLogger.w(
        '[ORDER] Incomplete orderId=$orderId status=$status esimId=${esimId ?? '-'}',
      );
      throw const ParsingException('Incomplete order');
    }
    AppLogger.i(
      '[ORDER] Done orderId=$orderId esimId=$esimId '
      'elapsedMs=${elapsed.elapsedMilliseconds}',
    );
    return PurchaseReceipt(
      orderId: orderId,
      // What was paid with money: coins are not revenue.
      charged: Money(
        order.intOrNull('cashCents') ??
            order.intOrNull('amountCents') ??
            acceptedAmount ??
            expectedPrice.cents,
      ),
      giftOrderId: _giftOrders[key],
      esimId: esimId,
    );
  });
}
