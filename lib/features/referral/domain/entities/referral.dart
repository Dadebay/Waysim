import 'package:equatable/equatable.dart';

import '../../../../core/utils/formatters/money.dart';

enum InviteStatus { credited, pending, rejected }

class Invite extends Equatable {
  const Invite({
    required this.maskedEmail,
    required this.registeredAt,
    required this.status,
    this.reward,
    this.nickname,
    this.avatarUrl,
    this.hasEsim = false,
    this.coins = 0,
  });

  final String maskedEmail;
  final DateTime registeredAt;
  final InviteStatus status;
  final Money? reward;
  final String? nickname;
  final String? avatarUrl;
  final bool hasEsim;
  final int coins;

  @override
  List<Object?> get props => [
    maskedEmail,
    registeredAt,
    status,
    reward,
    nickname,
    avatarUrl,
    hasEsim,
    coins,
  ];
}

/// The invite reward while Way Coin is on.
class ReferralCoins extends Equatable {
  const ReferralCoins({
    required this.inviter,
    required this.invitee,
    required this.minPurchase,
    required this.perYear,
    this.earned = 0,
  });

  final int inviter;
  final int invitee;
  final Money minPurchase;
  final int perYear;
  final int earned;

  @override
  List<Object?> get props => [inviter, invitee, minPurchase, perYear, earned];
}

class ReferralInfo extends Equatable {
  const ReferralInfo({
    required this.code,
    required this.link,
    required this.reward,
    required this.invited,
    required this.credited,
    required this.pending,
    required this.rejected,
    required this.invites,
    this.enabled = true,
    this.rulesText,
    this.coins,
  });

  /// Null: the money bonus, as without Way Coin.
  final ReferralCoins? coins;
  final bool enabled;
  final String? rulesText;
  final String code;
  final Uri link;

  final Money reward;
  final int invited;
  final Money credited;
  final int pending;
  final int rejected;
  final List<Invite> invites;

  @override
  List<Object?> get props => [
    code,
    link,
    reward,
    invited,
    credited,
    pending,
    rejected,
    invites,
    coins,
  ];
}
