import '../../../core/network/api_client.dart';
import '../../../core/network/api_helpers.dart';
import '../../../core/network/api_response.dart';
import '../../../core/utils/formatters/money.dart';
import '../../../core/utils/app_logger.dart';
import '../../../core/utils/result.dart';
import '../../friends/data/api_friends_repository.dart';
import '../domain/entities/wallet_entities.dart';
import '../domain/repositories/wallet_repository.dart';

class ApiWalletRepository implements WalletRepository {
  ApiWalletRepository(this.api);
  final ApiClient api;

  @override
  Future<Result<Money>> balance() => apiResult(
    () async =>
        Money(asMap(await api.get('/v1/wallet')).reqInt('balanceCents')),
  );

  @override
  Future<Result<TopUpSession>> payment(String id) => apiResult(
    () async => paymentFromApi(
      asMap(await api.get('/v1/payments/${Uri.encodeComponent(id)}')),
    ),
  );

  @override
  Future<Result<List<WalletOrder>>> orders(OrderType type) => apiResult(
    () async {
      final payment = type == OrderType.topUp;
      final rows = await apiPages(api, payment ? '/v1/payments' : '/v1/orders');
      if (!payment) {
        AppLogger.i('[ORDER] History loaded count=${rows.length}');
      }
      return rows.map((j) => walletOrderFromApi(j, type)).toList();
    },
  );

  @override
  Future<Result<WalletOrder>> order(String id) => apiResult(() async {
    final response = asMap(
      await api.get('/v1/orders/${Uri.encodeComponent(id)}'),
    );
    AppLogger.i(
      '[ORDER] Detail loaded orderId=$id status=${response.str('status')}',
    );
    return walletOrderFromApi(response, OrderType.purchase);
  });

  @override
  Future<Result<List<Map<String, dynamic>>>> ledger() =>
      apiResult(() => apiPages(api, '/v1/wallet/ledger'));
}

WalletOrder walletOrderFromApi(Map<String, dynamic> j, OrderType type) {
  final payment = type == OrderType.topUp;
  final cash = j.intOrNull('cashCents');
  final gift = j.mapOrNull('gift');
  return WalletOrder(
    number: '${j['publicNo']}',
    id: j.strOrNull('id'),
    slug: j.strOrNull('slug'),
    esimId: j.strOrNull('esimId'),
    failedReason: j.strOrNull('failedReason'),
    doneAt: j.dateOrNull('doneAt'),
    type: type,
    outcome: switch (j.str('status')) {
      'done' || 'credited' => OrderOutcome.completed,
      'failed_refunded' => OrderOutcome.failedRefunded,
      'refunded' => OrderOutcome.refunded,
      'pending' || 'confirming' => OrderOutcome.pending,
      'processing' => OrderOutcome.processing,
      'review_underpaid' ||
      'review_overpaid' ||
      'review_late' ||
      'disputed' => OrderOutcome.review,
      'failed' || 'expired' || 'cancelled' => OrderOutcome.failed,
      _ => OrderOutcome.processing,
    },
    amount: Money(
      payment && j.str('status') == 'credited' && j.str('purpose') != 'order'
          ? j.intVal('creditedCents', j.intVal('amountCents'))
          : j.intVal('amountCents'),
    ),
    createdAt:
        j.dateOrNull('createdAt') ?? DateTime.fromMillisecondsSinceEpoch(0),
    destinationNames: {'en': j.str('title')},
    serverTitle: payment ? null : j.str('title'),
    addOn: j.str('kind') == 'topup',
    payment: payment ? _paymentInfo(j) : null,
    coinsSpent: j.intVal('coinsSpent'),
    cash: cash == null ? null : Money(cash),
    isGift: j.str('kind') == 'gift',
    gift: gift == null
        ? null
        : OrderGift(
            to: personOrNull(gift.mapOrNull('to')),
            wrap: gift.strOrNull('wrap'),
            message: gift.strOrNull('message'),
            status: giftStatus(gift.str('status')),
          ),
  );
}

TopUpStatus paymentStatus(String status) => switch (status) {
  'pending' => TopUpStatus.waiting,
  'processing' => TopUpStatus.processing,
  'confirming' => TopUpStatus.confirming,
  'credited' => TopUpStatus.credited,
  'review_underpaid' ||
  'review_overpaid' ||
  'review_late' ||
  'disputed' => TopUpStatus.review,
  'expired' => TopUpStatus.expired,
  'refunded' => TopUpStatus.refunded,
  'failed' || 'cancelled' => TopUpStatus.failed,
  _ => TopUpStatus.processing,
};

TopUpSession paymentFromApi(Map<String, dynamic> j) {
  final order = j.mapOrNull('order');
  final credited = j.intOrNull('creditedCents');
  return TopUpSession(
    id: j.str('id'),
    publicNo: j.intOrNull('publicNo'),
    amount: Money(j.reqInt('amountCents')),
    rawStatus: j.str('status'),
    createdAt: j.dateOrNull('createdAt'),
    creditedAt: j.dateOrNull('creditedAt'),
    info: _paymentInfo(j),
    status: paymentStatus(j.str('status')),
    creditedAmount: credited == null ? null : Money(credited),
    refunded: Money(j.intVal('refundedCents')),
    orderId: order?.strOrNull('orderId'),
    orderError: order?.mapOrNull('error')?.str('code', 'unknown'),
  );
}

PaymentInfo _paymentInfo(Map<String, dynamic> j) {
  final method = j.mapOrNull('method');
  final last4 = method?.strOrNull('last4');
  final brand = method?.strOrNull('brand') ?? method?.strOrNull('type');
  final wallet = switch (method?.strOrNull('wallet')) {
    null => null,
    'apple_pay' => 'Apple Pay',
    'google_pay' => 'Google Pay',
    final other => _titleCase(other),
  };
  final card = [
    if (brand != null) _titleCase(brand),
    if (last4 != null) '•••• $last4',
  ].join(' ');
  final text = [if (card.isNotEmpty) card, ?wallet].join(' · ');
  return PaymentInfo(
    card: text.isEmpty ? null : text,
    isOrder: j.str('purpose') == 'order',
  );
}

String _titleCase(String value) => value
    .split('_')
    .where((word) => word.isNotEmpty)
    .map((word) => '${word[0].toUpperCase()}${word.substring(1)}')
    .join(' ');
