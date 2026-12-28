import 'package:equatable/equatable.dart';

import '../../../../core/utils/formatters/money.dart';
import '../../../friends/domain/entities/friends_entities.dart';
import '../../../referral/domain/entities/referral.dart';

class CoinBalance extends Equatable {
  const CoinBalance({required this.balance, required this.value});

  final int balance;
  final Money value;

  @override
  List<Object?> get props => [balance, value];
}

class LevelProgress extends Equatable {
  const LevelProgress({
    required this.level,
    required this.name,
    this.count = 0,
    this.next,
    this.nextName,
    this.nextNeed,
    this.left,
    this.top = false,
  });

  final int level;
  final String name;

  /// eSIMs counted this season.
  final int count;
  final int? next;
  final String? nextName;
  final int? nextNeed;
  final int? left;
  final bool top;

  @override
  List<Object?> get props => [
    level,
    name,
    count,
    next,
    nextName,
    nextNeed,
    left,
    top,
  ];
}

class Season extends Equatable {
  const Season({this.startedAt, this.endsAt, this.daysLeft = 0});

  final DateTime? startedAt;
  final DateTime? endsAt;
  final int daysLeft;

  @override
  List<Object?> get props => [startedAt, endsAt, daysLeft];
}

class LevelStep extends Equatable {
  const LevelStep({
    required this.level,
    required this.name,
    this.need = 0,
    this.coins = 0,
    this.reached = false,
    this.reachedAt,
  });

  final int level;
  final String name;
  final int need;
  final int coins;
  final bool reached;
  final DateTime? reachedAt;

  @override
  List<Object?> get props => [level, name, need, coins, reached, reachedAt];
}

class RewardsRules extends Equatable {
  const RewardsRules({
    required this.coinValue,
    required this.levelMin,
    required this.giftCoins,
    required this.giftMin,
    required this.refInviterCoins,
    required this.refInviteeCoins,
    required this.refMin,
    required this.refPerYear,
    required this.countryCoins,
    required this.countryMin,
    this.coinOrderEarns = false,
  });

  final Money coinValue;
  final Money levelMin;
  final int giftCoins;
  final Money giftMin;
  final int refInviterCoins;
  final int refInviteeCoins;
  final Money refMin;
  final int refPerYear;
  final int countryCoins;
  final Money countryMin;
  final bool coinOrderEarns;

  @override
  List<Object?> get props => [
    coinValue,
    levelMin,
    giftCoins,
    giftMin,
    refInviterCoins,
    refInviteeCoins,
    refMin,
    refPerYear,
    countryCoins,
    countryMin,
    coinOrderEarns,
  ];
}

/// Set when this user came with an invite code.
class Invitation extends Equatable {
  const Invitation({
    required this.status,
    this.by,
    this.coins = 0,
    this.min = const Money.zero(),
  });

  final InviteStatus status;
  final Person? by;
  final int coins;
  final Money min;

  @override
  List<Object?> get props => [status, by, coins, min];
}

enum CoverageKind { country, region, unknown }

class Ticket extends Equatable {
  const Ticket({
    required this.id,
    required this.title,
    this.esimId,
    this.coverageKind = CoverageKind.unknown,
    this.coverageCode = '',
    this.coverageName = '',
    this.countriesCount = 0,
    this.dataBytes,
    this.days,
    this.installedAt,
    this.giftFrom,
  });

  final String id;
  final String title;
  final String? esimId;
  final CoverageKind coverageKind;
  final String coverageCode;
  final String coverageName;
  final int countriesCount;

  /// Null for unlimited plans.
  final int? dataBytes;
  final int? days;
  final DateTime? installedAt;
  final Person? giftFrom;

  @override
  List<Object?> get props => [
    id,
    title,
    esimId,
    coverageKind,
    coverageCode,
    coverageName,
    countriesCount,
    dataBytes,
    days,
    installedAt,
    giftFrom,
  ];
}

class TicketCollection extends Equatable {
  const TicketCollection({
    this.tickets = const [],
    this.trips = 0,
    this.daysOnline = 0,
    this.dataBytes = 0,
    this.unlimited = 0,
  });

  final List<Ticket> tickets;
  final int trips;
  final int daysOnline;
  final int dataBytes;
  final int unlimited;

  @override
  List<Object?> get props => [tickets, trips, daysOnline, dataBytes, unlimited];
}

class RewardsSummary extends Equatable {
  const RewardsSummary({
    required this.enabled,
    required this.coins,
    required this.level,
    required this.season,
    required this.rules,
    this.levels = const [],
    this.ticketCount = 0,
    this.latestTickets = const [],
    this.invitation,
    this.unseenEvents = 0,
  });

  final bool enabled;
  final CoinBalance coins;
  final LevelProgress level;
  final Season season;
  final RewardsRules rules;
  final List<LevelStep> levels;
  final int ticketCount;
  final List<Ticket> latestTickets;
  final Invitation? invitation;
  final int unseenEvents;

  @override
  List<Object?> get props => [
    enabled,
    coins,
    level,
    season,
    rules,
    levels,
    ticketCount,
    latestTickets,
    invitation,
    unseenEvents,
  ];
}

enum CoinKind {
  level,
  gift,
  referralInviter,
  referralInvitee,
  country,
  spend,
  spendReturn,
  clawback,
  refundCover,
  adjustment,
  unknown,
}

class CoinEntry extends Equatable {
  const CoinEntry({
    required this.id,
    required this.kind,
    required this.coins,
    required this.balanceAfter,
    required this.title,
    this.friend,
    this.level,
    this.countryCode,
    this.orderId,
    this.createdAt,
  });

  final String id;
  final CoinKind kind;

  /// Signed.
  final int coins;
  final int balanceAfter;
  final String title;
  final Person? friend;
  final int? level;
  final String? countryCode;
  final String? orderId;
  final DateTime? createdAt;

  @override
  List<Object?> get props => [
    id,
    kind,
    coins,
    balanceAfter,
    title,
    friend,
    level,
    countryCode,
    orderId,
    createdAt,
  ];
}

enum RewardEventType {
  levelUp,
  ticketNew,
  giftReceived,
  giftInstalled,
  seasonReset,
  unknown,
}

/// A one-time screen; which fields are set depends on [type].
class RewardEvent extends Equatable {
  const RewardEvent({
    required this.id,
    required this.type,
    this.createdAt,
    this.level,
    this.levelName,
    this.coins,
    this.count,
    this.coinBalance,
    this.ticket,
    this.countryCoins,
    this.giftId,
    this.friend,
    this.previousLevel,
    this.previousLevelName,
    this.previousCount,
    this.ticketCount,
  });

  final String id;
  final RewardEventType type;
  final DateTime? createdAt;
  final int? level;
  final String? levelName;
  final int? coins;
  final int? count;
  final int? coinBalance;
  final Ticket? ticket;
  final int? countryCoins;
  final String? giftId;
  final Person? friend;
  final int? previousLevel;
  final String? previousLevelName;
  final int? previousCount;
  final int? ticketCount;

  @override
  List<Object?> get props => [
    id,
    type,
    createdAt,
    level,
    levelName,
    coins,
    count,
    coinBalance,
    ticket,
    countryCoins,
    giftId,
    friend,
    previousLevel,
    previousLevelName,
    previousCount,
    ticketCount,
  ];
}
