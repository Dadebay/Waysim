import '../core/error/failure.dart';
import '../core/utils/formatters/money.dart';
import '../core/utils/result.dart';
import '../features/auth/domain/entities/user.dart';
import '../features/esim/domain/entities/esim.dart';
import '../features/friends/domain/entities/friends_entities.dart';
import '../features/rewards/domain/entities/rewards_entities.dart';
import '../features/wallet/domain/entities/wallet_entities.dart';

/// Way Coin data of the demo customer.
class MockProgram {
  MockProgram(this._now, {this.enabled = true, bool events = true}) {
    if (!enabled) return;
    coins = 12;
    _friends.addAll([
      Friend(person: mila, since: _ago(40), esimSupported: true),
      Friend(person: timur, since: _ago(90), esimSupported: false),
    ]);
    _incoming.add(Friend(person: sofia, since: _ago(1)));
    _gifts.addAll([
      Gift(
        id: esimGift.id,
        direction: GiftDirection.received,
        status: GiftStatus.pending,
        title: 'Georgia · 7 days',
        friend: mila,
        wrap: esimGift.wrap,
        message: esimGift.message,
        esimId: 'esim_seed_ge',
        createdAt: _ago(2),
      ),
      Gift(
        id: 'gift_sent',
        direction: GiftDirection.sent,
        status: GiftStatus.installed,
        title: 'Japan · 5 GB · 30 days',
        friend: timur,
        wrap: 'gold',
        amount: const Money(1200),
        coinsAwarded: 2,
        installedAt: _ago(12),
        createdAt: _ago(14),
      ),
    ]);
    _coins.add(
      CoinEntry(
        id: 'coin_1',
        kind: CoinKind.level,
        coins: 2,
        balanceAfter: coins,
        title: 'Level 3',
        level: 3,
        createdAt: _ago(20),
      ),
    );
    if (!events) return;
    _events.add(
      RewardEvent(
        id: 'event_gift',
        type: RewardEventType.giftReceived,
        createdAt: _ago(2),
        giftId: esimGift.id,
        friend: mila,
      ),
    );
  }

  static const coinCents = 30;

  static const mila = Person(
    id: 'A000127',
    nickname: 'Mila',
    initial: 'M',
    level: 6,
  );
  static const timur = Person(
    id: 'A000214',
    nickname: 'Timur',
    initial: 'T',
    level: 3,
  );
  static const sofia = Person(
    id: 'A000098',
    nickname: 'Sofia',
    initial: 'S',
    level: 9,
  );
  static const daniel = Person(id: 'A000341', nickname: 'Daniel', initial: 'D');

  static const esimGift = EsimGift(
    id: 'gift_received',
    from: mila,
    wrap: 'blue',
    message: 'Have a good trip!',
  );

  final DateTime Function() _now;
  final bool enabled;
  int coins = 0;
  final _friends = <Friend>[];
  final _incoming = <Friend>[];
  final _outgoing = <Friend>[];
  final _blocked = <Person>[];
  final _gifts = <Gift>[];
  final _coins = <CoinEntry>[];
  final _events = <RewardEvent>[];

  DateTime _ago(int days) => _now().subtract(Duration(days: days));

  UserRewards get userRewards => UserRewards(
    enabled: enabled,
    level: enabled ? 3 : 1,
    levelName: enabled ? 'Traveler' : '',
    coinBalance: coins,
  );

  List<Ticket> get _tickets => !enabled
      ? const []
      : [
          Ticket(
            id: 'ticket_tr',
            title: 'Turkey · 5 GB · 30 days',
            esimId: 'esim_seed_tr',
            coverageKind: CoverageKind.country,
            coverageCode: 'TR',
            coverageName: 'Turkey',
            countriesCount: 1,
            dataBytes: 5 * 1024 * 1024 * 1024,
            days: 30,
            installedAt: _ago(12),
          ),
          Ticket(
            id: 'ticket_eu',
            title: 'Europe · 10 GB · 30 days',
            esimId: 'esim_seed_eu',
            coverageKind: CoverageKind.region,
            coverageCode: 'EU',
            coverageName: 'Europe',
            countriesCount: 41,
            dataBytes: 10 * 1024 * 1024 * 1024,
            days: 30,
            installedAt: _ago(60),
          ),
        ];

  static const _levels = [
    ('Newcomer', 0, 0),
    ('Tourist', 2, 1),
    ('Traveler', 4, 2),
    ('Navigator', 7, 2),
    ('Explorer', 10, 2),
    ('Nomad', 15, 2),
    ('Adventurer', 20, 3),
    ('Pathfinder', 25, 3),
    ('Globetrotter', 30, 4),
    ('Legend', 40, 16),
  ];

  RewardsSummary summary() {
    final tickets = _tickets;
    return RewardsSummary(
      enabled: enabled,
      coins: CoinBalance(balance: coins, value: Money(coins * coinCents)),
      level: LevelProgress(
        level: userRewards.level,
        name: userRewards.levelName,
        count: enabled ? 4 : 0,
        next: enabled ? 4 : null,
        nextName: enabled ? 'Navigator' : null,
        nextNeed: enabled ? 7 : null,
        left: enabled ? 3 : null,
      ),
      season: Season(
        startedAt: _ago(283),
        endsAt: _now().add(const Duration(days: 82)),
        daysLeft: 82,
      ),
      levels: [
        for (final (i, (name, need, reward)) in _levels.indexed)
          LevelStep(
            level: i + 1,
            name: name,
            need: need,
            coins: reward,
            reached: i < userRewards.level,
          ),
      ],
      rules: const RewardsRules(
        coinValue: Money(coinCents),
        levelMin: Money(500),
        giftCoins: 2,
        giftMin: Money(1000),
        refInviterCoins: 3,
        refInviteeCoins: 2,
        refMin: Money(1000),
        refPerYear: 10,
        countryCoins: 2,
        countryMin: Money(500),
      ),
      ticketCount: tickets.length,
      latestTickets: tickets,
      unseenEvents: _events.length,
    );
  }

  Result<TicketCollection> ticketCollection() {
    final tickets = _tickets;
    return Success(
      TicketCollection(
        tickets: tickets,
        trips: tickets.length,
        daysOnline: tickets.fold(0, (sum, t) => sum + (t.days ?? 0)),
        dataBytes: tickets.fold(0, (sum, t) => sum + (t.dataBytes ?? 0)),
      ),
    );
  }

  Result<List<CoinEntry>> coinEntries() => Success(List.of(_coins));

  Result<List<RewardEvent>> events() => Success(List.of(_events));

  Result<void> acknowledge(List<String> ids) {
    _events.removeWhere((e) => ids.contains(e.id));
    return const Success(null);
  }

  void spend(int amount, String orderId) {
    coins -= amount;
    _coins.insert(
      0,
      CoinEntry(
        id: 'coin_${_coins.length + 1}',
        kind: CoinKind.spend,
        coins: -amount,
        balanceAfter: coins,
        title: 'eSIM',
        orderId: orderId,
        createdAt: _now(),
      ),
    );
  }

  void sendGift(WalletOrder order, Person to) => _gifts.insert(
    0,
    Gift(
      id: 'gift_${order.number}',
      direction: GiftDirection.sent,
      status: GiftStatus.pending,
      title: order.nameFor('en'),
      friend: to,
      wrap: order.gift?.wrap,
      message: order.gift?.message,
      amount: order.amount,
      createdAt: order.createdAt,
    ),
  );

  Friend? friend(String id) =>
      _friends.where((f) => f.person.id == id).firstOrNull;

  Result<FriendsOverview> overview() => Success(
    FriendsOverview(
      friends: List.of(_friends),
      incoming: List.of(_incoming),
      outgoing: List.of(_outgoing),
    ),
  );

  Person? _findable(String id) => [
    mila,
    timur,
    sofia,
    daniel,
  ].where((p) => p.id == id && !_blocked.contains(p)).firstOrNull;

  FriendRelation _relation(String id) {
    bool has(List<Friend> list) => list.any((f) => f.person.id == id);
    if (has(_friends)) return FriendRelation.friends;
    if (has(_incoming)) return FriendRelation.incoming;
    return has(_outgoing) ? FriendRelation.outgoing : FriendRelation.none;
  }

  Result<FoundPerson> search(String id) {
    final person = _findable(id.toUpperCase());
    return person == null
        ? const Error(NotFoundFailure())
        : Success(FoundPerson(person, _relation(person.id)));
  }

  Result<FoundPerson> sendRequest(String id) {
    final person = _findable(id);
    if (person == null) return const Error(NotFoundFailure());
    switch (_relation(person.id)) {
      case FriendRelation.incoming:
        return accept(person.id);
      case FriendRelation.none:
        _outgoing.insert(0, Friend(person: person, since: _now()));
      case _:
    }
    return search(person.id);
  }

  Result<FoundPerson> accept(String id) {
    final request = _incoming.where((f) => f.person.id == id).firstOrNull;
    if (request == null) return const Error(NotFoundFailure());
    _incoming.remove(request);
    _friends.add(Friend(person: request.person, since: _now()));
    return Success(FoundPerson(request.person, FriendRelation.friends));
  }

  Result<void> decline(String id) {
    _incoming.removeWhere((f) => f.person.id == id);
    _outgoing.removeWhere((f) => f.person.id == id);
    return const Success(null);
  }

  Result<void> remove(String id) {
    _friends.removeWhere((f) => f.person.id == id);
    return decline(id);
  }

  Result<void> block(String id) {
    final person = _findable(id);
    if (person != null) _blocked.add(person);
    return remove(id);
  }

  Result<void> unblock(String id) {
    _blocked.removeWhere((p) => p.id == id);
    return const Success(null);
  }

  Result<List<Person>> blockedPeople() => Success(List.of(_blocked));

  Result<FriendProfile> profile(String id) {
    final found = friend(id);
    return found == null
        ? const Error(NotFoundFailure())
        : Success(
            FriendProfile(
              friend: found,
              gifts: [
                for (final g in _gifts)
                  if (g.friend?.id == id) g,
              ],
            ),
          );
  }

  Result<List<Gift>> giftList(GiftBox box) => Success([
    for (final g in _gifts)
      if (box == GiftBox.all || g.direction.name == box.name) g,
  ]);

  Result<Gift> gift(String id) {
    final found = _gifts.where((g) => g.id == id).firstOrNull;
    return found == null ? const Error(NotFoundFailure()) : Success(found);
  }

  Result<Gift> openGift(String id) {
    final i = _gifts.indexWhere(
      (g) => g.id == id && g.direction == GiftDirection.received,
    );
    if (i < 0) return const Error(NotFoundFailure());
    final g = _gifts[i];
    return Success(
      _gifts[i] = Gift(
        id: g.id,
        direction: g.direction,
        status: g.status,
        title: g.title,
        friend: g.friend,
        wrap: g.wrap,
        message: g.message,
        esimId: g.esimId,
        createdAt: g.createdAt,
        openedAt: g.openedAt ?? _now(),
      ),
    );
  }
}
