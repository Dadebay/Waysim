import 'package:equatable/equatable.dart';

import '../../../../core/utils/formatters/money.dart';
import '../../../friends/domain/entities/friends_entities.dart';

enum OrderType { purchase, topUp }

enum OrderOutcome {
  completed,
  failedRefunded,
  refunded,
  pending,
  processing,
  review,
  failed,
}

class OrderGift extends Equatable {
  const OrderGift({
    this.to,
    this.wrap,
    this.message,
    this.status = GiftStatus.unknown,
  });

  final Person? to;
  final String? wrap;
  final String? message;
  final GiftStatus status;

  @override
  List<Object?> get props => [to, wrap, message, status];
}

class WalletOrder extends Equatable {
  const WalletOrder({
    required this.number,
    required this.type,
    required this.outcome,
    required this.amount,
    required this.createdAt,
    required this.destinationNames,
    this.id,
    this.slug,
    this.esimId,
    this.failedReason,
    this.doneAt,
    this.volumeBytes,
    this.days,
    this.unlimited = false,
    this.addOn = false,
    this.payment,
    this.serverTitle,
    this.coinsSpent = 0,
    this.cash,
    this.gift,
    this.isGift = false,
  });

  final String number;
  final String? id;
  final String? slug;
  final String? esimId;
  final String? failedReason;
  final DateTime? doneAt;
  final OrderType type;
  final OrderOutcome outcome;

  final Money amount;
  final DateTime createdAt;
  final Map<String, String> destinationNames;
  final int? volumeBytes;
  final int? days;
  final bool unlimited;

  final bool addOn;

  /// Set for a card payment, null for an order.
  final PaymentInfo? payment;
  final String? serverTitle;

  final int coinsSpent;

  /// The part paid with money; null when the server does not say.
  final Money? cash;
  final OrderGift? gift;

  /// Bought for a friend: there is no eSIM of mine behind it.
  final bool isGift;

  /// What left the balance: coins are not money.
  Money get charged => coinsSpent > 0 ? cash ?? amount : amount;

  String nameFor(String language) =>
      destinationNames[language] ?? destinationNames['en'] ?? '';

  @override
  List<Object?> get props => [
    number,
    id,
    slug,
    esimId,
    failedReason,
    doneAt,
    type,
    outcome,
    amount,
    createdAt,
    destinationNames,
    volumeBytes,
    days,
    unlimited,
    addOn,
    payment,
    serverTitle,
    coinsSpent,
    cash,
    gift,
    isGift,
  ];
}

class PaymentInfo extends Equatable {
  const PaymentInfo({this.card, this.isOrder = false});

  /// "Visa •••• 4242 · Apple Pay"; null until the card is known.
  final String? card;

  /// Paid for an order directly instead of topping up the balance.
  final bool isOrder;

  @override
  List<Object?> get props => [card, isOrder];
}

enum TopUpStatus {
  waiting,
  processing,
  confirming,
  credited,
  review,
  expired,
  refunded,
  failed,
}

class TopUpSession extends Equatable {
  const TopUpSession({
    required this.id,
    required this.amount,
    this.publicNo,
    this.rawStatus,
    this.createdAt,
    this.creditedAt,
    this.info = const PaymentInfo(),
    this.status = TopUpStatus.waiting,
    this.creditedAmount,
    this.refunded = const Money.zero(),
    this.orderId,
    this.orderError,
  });

  final String id;
  final int? publicNo;
  final Money amount;
  final String? rawStatus;
  final DateTime? createdAt;
  final DateTime? creditedAt;
  final PaymentInfo info;

  final TopUpStatus status;
  final Money? creditedAmount;
  final Money refunded;

  final String? orderId;

  /// Why the paid order could not be placed; the money is on the balance then.
  final String? orderError;

  @override
  List<Object?> get props => [
    id,
    publicNo,
    amount,
    rawStatus,
    createdAt,
    creditedAt,
    info,
    status,
    creditedAmount,
    refunded,
    orderId,
    orderError,
  ];

  @override
  String toString() =>
      'TopUpSession(id: $id, publicNo: $publicNo, status: ${status.name}, amount: $amount)';
}
