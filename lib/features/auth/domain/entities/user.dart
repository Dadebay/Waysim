import 'package:equatable/equatable.dart';

/// Way Coin, from `/v1/me`. Disabled hides the whole program.
class UserRewards extends Equatable {
  const UserRewards({
    this.enabled = false,
    this.level = 1,
    this.levelName = '',
    this.coinBalance = 0,
  });

  final bool enabled;
  final int level;
  final String levelName;
  final int coinBalance;

  @override
  List<Object?> get props => [enabled, level, levelName, coinBalance];
}

class User extends Equatable {
  const User({
    required this.publicId,
    required this.email,
    this.name,
    this.notifyEsim,
    this.notifyMarketing,
    this.supportUnread = 0,
    this.avatarUrl,
    this.rewards = const UserRewards(),
  });

  final String publicId;
  final String email;
  final String? name;
  final bool? notifyEsim;
  final bool? notifyMarketing;
  final int supportUnread;
  final String? avatarUrl;
  final UserRewards rewards;

  User copyWith({String? name, int? supportUnread, UserRewards? rewards}) =>
      User(
        publicId: publicId,
        email: email,
        name: name ?? this.name,
        notifyEsim: notifyEsim,
        notifyMarketing: notifyMarketing,
        supportUnread: supportUnread ?? this.supportUnread,
        avatarUrl: avatarUrl,
        rewards: rewards ?? this.rewards,
      );

  @override
  List<Object?> get props => [
    publicId,
    email,
    name,
    notifyEsim,
    notifyMarketing,
    supportUnread,
    avatarUrl,
    rewards,
  ];
}

class SignInResult extends Equatable {
  const SignInResult({required this.user, required this.isNewUser});

  final User user;

  final bool isNewUser;

  @override
  List<Object?> get props => [user, isNewUser];
}

class DeviceInfo extends Equatable {
  const DeviceInfo({
    required this.id,
    required this.model,
    required this.os,
    required this.isCurrent,
    this.lastSeen,
  });

  final String id;
  final String model;
  final String os;
  final bool isCurrent;
  final DateTime? lastSeen;

  @override
  List<Object?> get props => [id, model, os, isCurrent, lastSeen];
}
