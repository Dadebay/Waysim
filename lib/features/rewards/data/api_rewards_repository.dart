import '../../../core/network/api_client.dart';
import '../../../core/network/api_helpers.dart';
import '../../../core/network/api_response.dart';
import '../../../core/utils/formatters/money.dart';
import '../../../core/utils/result.dart';
import '../../friends/data/api_friends_repository.dart';
import '../../referral/domain/entities/referral.dart';
import '../domain/entities/rewards_entities.dart';
import '../domain/repositories/rewards_repository.dart';

class ApiRewardsRepository implements RewardsRepository {
  ApiRewardsRepository(this.api);
  final ApiClient api;

  @override
  Future<Result<RewardsSummary>> summary() =>
      apiResult(() async => _summary(asMap(await api.get('/v1/rewards'))));

  @override
  Future<Result<TicketCollection>> tickets() => apiResult(() async {
    var stats = <String, dynamic>{};
    final rows = await apiPages(
      api,
      '/v1/rewards/tickets',
      onPage: (page) => stats = page.mapOrNull('stats') ?? stats,
    );
    return TicketCollection(
      tickets: rows.map(_ticket).toList(),
      trips: stats.intVal('trips'),
      daysOnline: stats.intVal('daysOnline'),
      dataBytes: stats.intVal('dataBytes'),
      unlimited: stats.intVal('unlimited'),
    );
  });

  @override
  Future<Result<List<CoinEntry>>> coinEntries() => apiResult(
    () async =>
        (await apiPages(api, '/v1/rewards/coins')).map(_coinEntry).toList(),
  );

  @override
  Future<Result<List<RewardEvent>>> events() => apiResult(
    () async => parseList(await api.get('/v1/rewards/events'), _event),
  );

  @override
  Future<Result<void>> acknowledge(List<String> ids) => apiResult(() async {
    await api.post('/v1/rewards/events/ack', data: {'ids': ids});
  });

  static RewardsSummary _summary(Map<String, dynamic> j) {
    final coins = asMap(j['coins']);
    final level = asMap(j['level']);
    final season = j.mapOrNull('season') ?? {};
    final rules = asMap(j['rules']);
    final tickets = j.mapOrNull('tickets') ?? {};
    final invitation = j.mapOrNull('invitation');
    Money rule(String key) => Money(rules.reqInt(key));
    return RewardsSummary(
      enabled: j.boolVal('enabled'),
      coins: CoinBalance(
        balance: coins.reqInt('balance'),
        value: Money(coins.reqInt('valueCents')),
      ),
      level: LevelProgress(
        level: level.intVal('level', 1),
        name: level.str('name'),
        count: level.intVal('count'),
        next: level.intOrNull('next'),
        nextName: level.strOrNull('nextName'),
        nextNeed: level.intOrNull('nextNeed'),
        left: level.intOrNull('left'),
        top: level.boolVal('top'),
      ),
      season: Season(
        startedAt: season.dateOrNull('startedAt'),
        endsAt: season.dateOrNull('endsAt'),
        daysLeft: season.intVal('daysLeft'),
      ),
      levels: [
        for (final l in j.listOf('levels'))
          LevelStep(
            level: l.intVal('level'),
            name: l.str('name'),
            need: l.intVal('need'),
            coins: l.intVal('coins'),
            reached: l.boolVal('reached'),
            reachedAt: l.dateOrNull('reachedAt'),
          ),
      ],
      rules: RewardsRules(
        coinValue: rule('coinCents'),
        levelMin: rule('levelMinCents'),
        giftCoins: rules.intVal('giftCoins'),
        giftMin: rule('giftMinCents'),
        refInviterCoins: rules.intVal('refInviterCoins'),
        refInviteeCoins: rules.intVal('refInviteeCoins'),
        refMin: rule('refMinCents'),
        refPerYear: rules.intVal('refPerYear'),
        countryCoins: rules.intVal('countryCoins'),
        countryMin: rule('countryMinCents'),
        coinOrderEarns: rules.boolVal('coinOrderEarns'),
      ),
      ticketCount: tickets.intVal('count'),
      latestTickets: tickets.listOf('latest').map(_ticket).toList(),
      invitation: invitation == null
          ? null
          : Invitation(
              status:
                  InviteStatus.values.asNameMap()[invitation.str('status')] ??
                  InviteStatus.pending,
              by: personOrNull(invitation.mapOrNull('by')),
              coins: invitation.intVal('coins'),
              min: Money(invitation.intVal('minCents')),
            ),
      unseenEvents: j.intVal('unseenEvents'),
    );
  }

  static Ticket _ticket(Map<String, dynamic> j) {
    final coverage = j.mapOrNull('coverage') ?? {};
    return Ticket(
      id: j.reqStr('id'),
      title: j.str('title'),
      esimId: j.strOrNull('esimId'),
      coverageKind:
          CoverageKind.values.asNameMap()[coverage.str('kind')] ??
          CoverageKind.unknown,
      coverageCode: coverage.str('code'),
      coverageName: coverage.str('name'),
      countriesCount: coverage.intVal('countriesCount'),
      dataBytes: j.intOrNull('dataBytes'),
      days: j.intOrNull('days'),
      installedAt: j.dateOrNull('installedAt'),
      giftFrom: personOrNull(j.mapOrNull('giftFrom')),
    );
  }

  static CoinEntry _coinEntry(Map<String, dynamic> j) => CoinEntry(
    id: j.reqStr('id'),
    kind: switch (j.str('kind')) {
      'level' => CoinKind.level,
      'gift' => CoinKind.gift,
      'referral_inviter' => CoinKind.referralInviter,
      'referral_invitee' => CoinKind.referralInvitee,
      'country' => CoinKind.country,
      'spend' => CoinKind.spend,
      'spend_return' => CoinKind.spendReturn,
      'clawback' => CoinKind.clawback,
      'refund_cover' => CoinKind.refundCover,
      'adjustment' => CoinKind.adjustment,
      _ => CoinKind.unknown,
    },
    coins: j.reqInt('coins'),
    balanceAfter: j.intVal('balanceAfter'),
    title: j.str('title'),
    friend: personOrNull(j.mapOrNull('friend')),
    level: j.intOrNull('level'),
    countryCode: j.strOrNull('countryCode'),
    orderId: j.strOrNull('orderId'),
    createdAt: j.dateOrNull('createdAt'),
  );

  static RewardEvent _event(Map<String, dynamic> j) {
    final ticket = j.mapOrNull('ticket');
    return RewardEvent(
      id: j.reqStr('id'),
      type: switch (j.str('type')) {
        'level_up' => RewardEventType.levelUp,
        'ticket_new' => RewardEventType.ticketNew,
        'gift_received' => RewardEventType.giftReceived,
        'gift_installed' => RewardEventType.giftInstalled,
        'season_reset' => RewardEventType.seasonReset,
        _ => RewardEventType.unknown,
      },
      createdAt: j.dateOrNull('createdAt'),
      level: j.intOrNull('level'),
      levelName: j.strOrNull('levelName'),
      coins: j.intOrNull('coins'),
      count: j.intOrNull('count'),
      coinBalance: j.intOrNull('coinBalance'),
      ticket: ticket == null ? null : _ticket(ticket),
      countryCoins: j.intOrNull('countryCoins'),
      giftId: j.strOrNull('giftId'),
      friend: personOrNull(j.mapOrNull('friend')),
      previousLevel: j.intOrNull('previousLevel'),
      previousLevelName: j.strOrNull('previousLevelName'),
      previousCount: j.intOrNull('previousCount'),
      // The contract does not give the type of `tickets`.
      ticketCount: j['tickets'] is num ? j.intOrNull('tickets') : null,
    );
  }
}
