import 'package:equatable/equatable.dart';

import '../../../../core/utils/formatters/money.dart';
import '../../../friends/domain/entities/friends_entities.dart';

class GiftRequest extends Equatable {
  const GiftRequest({required this.to, this.wrap, this.message});

  /// The friend's public id.
  final String to;
  final String? wrap;
  final String? message;

  @override
  List<Object?> get props => [to, wrap, message];
}

/// What Way Coin adds to a checkout; empty keeps the order as it always was.
class OrderExtras extends Equatable {
  const OrderExtras({this.coins = 0, this.gift, this.alsoGift})
    : assert(gift == null || alsoGift == null);

  /// Spend up to this many coins.
  final int coins;

  /// The eSIM is for a friend.
  final GiftRequest? gift;

  /// One for me and one for the friend.
  final GiftRequest? alsoGift;

  @override
  List<Object?> get props => [coins, gift, alsoGift];
}

enum QuoteItemKind { purchase, gift, unknown }

class QuoteItem extends Equatable {
  const QuoteItem({
    required this.kind,
    required this.amount,
    required this.coinsSpent,
    required this.coinsValue,
    required this.cash,
    this.to,
    this.esimSupported,
    this.levelStep = false,
    this.giftCoins = 0,
    this.tooCheap = false,
  });

  final QuoteItemKind kind;
  final Money amount;
  final int coinsSpent;
  final Money coinsValue;
  final Money cash;
  final Person? to;

  /// False: warn before paying for this gift.
  final bool? esimSupported;
  final bool levelStep;
  final int giftCoins;
  final bool tooCheap;

  @override
  List<Object?> get props => [
    kind,
    amount,
    coinsSpent,
    coinsValue,
    cash,
    to,
    esimSupported,
    levelStep,
    giftCoins,
    tooCheap,
  ];
}

class OrderQuote extends Equatable {
  const OrderQuote({
    required this.amount,
    required this.coinsSpent,
    required this.coinsValue,
    required this.cash,
    required this.coinBalance,
    required this.balance,
    required this.enoughBalance,
    required this.coinsCoverAll,
    this.items = const [],
  });

  /// The total before coins; the `expectedPriceCents` of the order.
  final Money amount;
  final int coinsSpent;
  final Money coinsValue;
  final Money cash;
  final int coinBalance;
  final Money balance;
  final bool enoughBalance;
  final bool coinsCoverAll;
  final List<QuoteItem> items;

  @override
  List<Object?> get props => [
    amount,
    coinsSpent,
    coinsValue,
    cash,
    coinBalance,
    balance,
    enoughBalance,
    coinsCoverAll,
    items,
  ];
}
