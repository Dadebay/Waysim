import 'package:equatable/equatable.dart';

import '../../../../core/utils/formatters/money.dart';

/// Another user as friends see them.
class Person extends Equatable {
  const Person({
    required this.id,
    required this.nickname,
    this.initial = '',
    this.avatarUrl,
    this.level = 1,
  });

  final String id;
  final String nickname;
  final String initial;
  final String? avatarUrl;
  final int level;

  @override
  List<Object?> get props => [id, nickname, initial, avatarUrl, level];
}

class Friend extends Equatable {
  const Friend({required this.person, this.since, this.esimSupported});

  final Person person;
  final DateTime? since;

  /// Null when the server does not know. Always null for requests.
  final bool? esimSupported;

  @override
  List<Object?> get props => [person, since, esimSupported];
}

class FriendsOverview extends Equatable {
  const FriendsOverview({
    this.friends = const [],
    this.incoming = const [],
    this.outgoing = const [],
  });

  final List<Friend> friends;
  final List<Friend> incoming;
  final List<Friend> outgoing;

  @override
  List<Object?> get props => [friends, incoming, outgoing];
}

enum FriendRelation { none, outgoing, incoming, friends, self, unknown }

class FoundPerson extends Equatable {
  const FoundPerson(this.person, this.relation);

  final Person person;
  final FriendRelation relation;

  @override
  List<Object?> get props => [person, relation];
}

enum GiftDirection { sent, received, unknown }

enum GiftStatus { pending, installed, failed, refunded, unknown }

enum GiftBox { all, sent, received }

class Gift extends Equatable {
  const Gift({
    required this.id,
    required this.direction,
    required this.status,
    required this.title,
    this.friend,
    this.wrap,
    this.message,
    this.amount,
    this.coinsAwarded = 0,
    this.esimId,
    this.openedAt,
    this.installedAt,
    this.createdAt,
  });

  final String id;
  final GiftDirection direction;
  final GiftStatus status;
  final String title;
  final Person? friend;
  final String? wrap;
  final String? message;

  /// Sender only.
  final Money? amount;
  final int coinsAwarded;
  final String? esimId;
  final DateTime? openedAt;
  final DateTime? installedAt;
  final DateTime? createdAt;

  @override
  List<Object?> get props => [
    id,
    direction,
    status,
    title,
    friend,
    wrap,
    message,
    amount,
    coinsAwarded,
    esimId,
    openedAt,
    installedAt,
    createdAt,
  ];
}

class FriendProfile extends Equatable {
  const FriendProfile({required this.friend, this.gifts = const []});

  final Friend friend;
  final List<Gift> gifts;

  @override
  List<Object?> get props => [friend, gifts];
}
