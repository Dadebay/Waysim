import '../core/error/failure.dart';
import '../core/utils/formatters/money.dart';
import '../core/utils/result.dart';
import '../features/auth/domain/entities/user.dart';
import '../features/catalog/data/mock/catalog_fixtures.dart';
import '../features/catalog/domain/entities/destination.dart';
import '../features/catalog/domain/entities/esim_package.dart';
import '../features/config/domain/entities/app_config.dart';
import '../features/esim/domain/entities/esim.dart';
import '../features/friends/domain/entities/friends_entities.dart';
import '../features/purchase/domain/repositories/purchase_repository.dart';
import '../features/referral/domain/entities/referral.dart';
import '../features/rewards/domain/entities/rewards_entities.dart';
import '../features/wallet/domain/entities/wallet_entities.dart';
import 'demo_credentials.dart';
import 'mock_program.dart';

class MockBackend {
  MockBackend({
    DateTime Function()? now,
    this.latency = const Duration(milliseconds: 400),
    this.purchaseLatency = const Duration(milliseconds: 1600),
  }) : _now = now ?? DateTime.now {
    config = const AppConfig(
      contacts: AppContacts(
        website: ContactLink(label: 'waysim.co', url: 'https://waysim.co'),
        email: ContactLink(
          label: 'support@waysim.co',
          url: 'mailto:support@waysim.co',
        ),
        telegram: ContactLink(
          label: '@waysim_support',
          url: 'https://t.me/waysim_support',
        ),
      ),
    );
  }

  final DateTime Function() _now;
  final Duration latency;
  final Duration purchaseLatency;

  late AppConfig config;

  static const guestPublicId = 'A0000';

  static const _paidByCard = PaymentInfo(card: 'Visa •••• 4242');

  User? _user;
  Money _balance = const Money(2450);
  final _esims = <Esim>[];
  final _orders = <WalletOrder>[];
  final _receipts = <String, PurchaseReceipt>{};
  var _orderSeq = 10240;
  var _esimSeq = 0;

  /// Off in tests of other screens: a one-time screen would cover them.
  bool rewardEvents = true;

  /// Way Coin; null while the program is off for the signed-in account.
  MockProgram? _program;

  User? get user => _user;
  bool get signedIn => _user != null;

  Future<void> _wait([Duration? d]) => latency == Duration.zero
      ? Future<void>.value()
      : Future<void>.delayed(d ?? latency);

  Failure get _unauthorized => const UnauthorizedFailure();

  Future<Result<void>> requestCode(String email) async {
    await _wait();
    final ok = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email.trim());
    if (!ok) {
      return const Error(ApiFailure(code: 'validation_error', statusCode: 400));
    }
    return const Success(null);
  }

  Future<Result<SignInResult>> verifyCode(String email, String code) async {
    await _wait();
    if (code == '000000') {
      return const Error(
        ApiFailure(code: ApiCodes.otpInvalid, statusCode: 400),
      );
    }
    final isNew = email.trim().toLowerCase() != DemoCredentials.existingEmail;
    _user = User(
      publicId: 'A0123',
      email: email.trim().toLowerCase(),
      name: isNew ? null : 'Anna',
    );
    _balance = const Money(2450);
    _esims.clear();
    _orders.clear();
    _program = isNew ? null : MockProgram(_now, events: rewardEvents);
    if (_program case final program?) {
      _user = _user!.copyWith(rewards: program.userRewards);
      _seedHistory();
    }
    return Success(SignInResult(user: _user!, isNewUser: isNew));
  }

  Future<Result<User>> updateName(String name) async {
    await _wait();
    final u = _user;
    if (u == null) return Error(_unauthorized);
    return Success(_user = u.copyWith(name: name.trim()));
  }

  Future<Result<User>> setAvatar(String? url) async {
    await _wait();
    final u = _user;
    if (u == null) return Error(_unauthorized);
    return Success(
      _user = User(
        publicId: u.publicId,
        email: u.email,
        name: u.name,
        supportUnread: u.supportUnread,
        avatarUrl: url,
        rewards: u.rewards,
      ),
    );
  }

  /// Runs a Way Coin call for the signed-in account.
  Future<Result<T>> program<T>(
    Result<T> Function(MockProgram program) action,
  ) async {
    await _wait();
    if (!signedIn) return Error(_unauthorized);
    final program = _program;
    if (program == null) {
      return const Error(ApiFailure(code: 'forbidden', statusCode: 403));
    }
    return action(program);
  }

  Future<Result<RewardsSummary>> rewardsSummary() async {
    await _wait();
    if (!signedIn) return Error(_unauthorized);
    return Success((_program ?? MockProgram(_now, enabled: false)).summary());
  }

  Future<Result<OrderQuote>> quote(String packageId, OrderExtras extras) async {
    await _wait();
    if (!signedIn) return Error(_unauthorized);
    final package = _findPackage(packageId);
    if (package == null) {
      return const Error(
        ApiFailure(code: ApiCodes.packageUnavailable, statusCode: 409),
      );
    }
    return _quote(package, extras);
  }

  /// Coins go to my own eSIM first.
  Result<OrderQuote> _quote(EsimPackage package, OrderExtras extras) {
    final program = _program;
    if (program == null && extras != const OrderExtras()) {
      return const Error(ApiFailure(code: 'validation', statusCode: 422));
    }
    final friendId = (extras.gift ?? extras.alsoGift)?.to;
    final friend = friendId == null ? null : program!.friend(friendId);
    if (friendId != null && friend == null) {
      return const Error(
        ApiFailure(code: ApiCodes.notFriends, statusCode: 409),
      );
    }
    final price = package.price.cents;
    final balance = program?.coins ?? 0;
    const coin = MockProgram.coinCents;
    final count = extras.alsoGift == null ? 1 : 2;
    var left = extras.coins.clamp(0, balance);
    final items = <QuoteItem>[];
    for (var i = 0; i < count; i++) {
      final gift = extras.gift != null || i == 1;
      final needed = (price + coin - 1) ~/ coin;
      final used = left < needed ? left : needed;
      left -= used;
      final value = used * coin < price ? used * coin : price;
      items.add(
        QuoteItem(
          kind: gift ? QuoteItemKind.gift : QuoteItemKind.purchase,
          amount: package.price,
          coinsSpent: used,
          coinsValue: Money(value),
          cash: Money(price - value),
          to: gift ? friend?.person : null,
          esimSupported: gift ? friend?.esimSupported : null,
          levelStep: program != null && used == 0 && price >= 500,
          giftCoins: gift && used == 0 && price >= 1000 ? 2 : 0,
          tooCheap: program != null && price < 500,
        ),
      );
    }
    final spent = items.fold(0, (sum, i) => sum + i.coinsSpent);
    final value = items.fold(0, (sum, i) => sum + i.coinsValue.cents);
    final cash = Money(price * count - value);
    return Success(
      OrderQuote(
        amount: Money(price * count),
        coinsSpent: spent,
        coinsValue: Money(value),
        cash: cash,
        coinBalance: balance,
        balance: _balance,
        enoughBalance: !(_balance < cash),
        coinsCoverAll: cash.cents == 0,
        items: items,
      ),
    );
  }

  void signOut() {
    _program = null;
    _user = null;
    _esims.clear();
    _orders.clear();
  }

  Future<Result<void>> deleteAccount(String code) async {
    await _wait();
    if (code == '000000') {
      return const Error(
        ApiFailure(code: ApiCodes.otpInvalid, statusCode: 400),
      );
    }
    signOut();
    return const Success(null);
  }

  Future<Result<Money>> balance() async {
    await _wait(const Duration(milliseconds: 150));
    return signedIn ? Success(_balance) : Error(_unauthorized);
  }

  /// What RevenueCat's webhook does on the real backend.
  void creditTopUp(Money amount) {
    _balance += amount;
    _orders.insert(
      0,
      WalletOrder(
        number: '${++_orderSeq}',
        type: OrderType.topUp,
        outcome: OrderOutcome.completed,
        amount: amount,
        createdAt: _now(),
        destinationNames: const {},
        payment: const PaymentInfo(),
      ),
    );
  }

  Future<Result<TopUpSession>> payment(String id) async {
    await _wait();
    if (!signedIn) return Error(_unauthorized);
    final order = _orders
        .where(
          (item) =>
              item.type == OrderType.topUp &&
              item.payment != null &&
              item.number == id,
        )
        .firstOrNull;
    if (order == null) return const Error(NotFoundFailure());
    final status = switch (order.outcome) {
      OrderOutcome.completed => TopUpStatus.credited,
      OrderOutcome.pending => TopUpStatus.waiting,
      OrderOutcome.processing => TopUpStatus.processing,
      OrderOutcome.review => TopUpStatus.review,
      OrderOutcome.refunded => TopUpStatus.refunded,
      OrderOutcome.failed || OrderOutcome.failedRefunded => TopUpStatus.failed,
    };
    return Success(
      TopUpSession(
        id: id,
        publicNo: int.tryParse(id),
        info: order.payment!,
        amount: order.amount,
        status: status,
        creditedAmount: status == TopUpStatus.credited ? order.amount : null,
        createdAt: order.createdAt,
        creditedAt: status == TopUpStatus.credited ? order.createdAt : null,
      ),
    );
  }

  Future<Result<WalletOrder>> order(String id) async {
    await _wait();
    if (!signedIn) return Error(_unauthorized);
    final found = _orders
        .where(
          (item) =>
              item.payment == null && (item.id == id || item.number == id),
        )
        .firstOrNull;
    return found == null ? const Error(NotFoundFailure()) : Success(found);
  }

  Future<Result<List<WalletOrder>>> orders(OrderType type) async {
    await _wait();
    if (!signedIn) return Error(_unauthorized);
    return Success([
      for (final o in _orders)
        if ((type == OrderType.topUp) == (o.type == OrderType.topUp)) o,
    ]);
  }

  Future<Result<List<Esim>>> esims() async {
    await _wait();
    if (!signedIn) return Error(_unauthorized);
    return Success(List.unmodifiable(_esims));
  }

  Future<Result<Esim>> esim(String id) async {
    await _wait(const Duration(milliseconds: 150));
    final found = _esims.where((e) => e.id == id);
    return found.isEmpty
        ? const Error(NotFoundFailure())
        : Success(found.first);
  }

  Future<Result<Esim>> bindToDevice(String id, String deviceName) async {
    await _wait();
    final i = _esims.indexWhere((e) => e.id == id);
    if (i < 0) return const Error(NotFoundFailure());
    final current = _esims[i];
    if (current.deviceName != null && current.deviceName != deviceName) {
      return const Error(
        ApiFailure(code: 'esim-bound-to-another-device', statusCode: 409),
      );
    }
    return Success(
      _esims[i] = current.copyWith(deviceName: deviceName, updatedAt: _now()),
    );
  }

  String? destinationOfEsim(String id) {
    for (final e in _esims) {
      if (e.id == id) return e.destinationCode;
    }
    return null;
  }

  Future<Result<PurchaseReceipt>> buy(
    String packageId,
    String key,
    Money expected, {
    OrderExtras extras = const OrderExtras(),
  }) async {
    await _wait(purchaseLatency);
    final cached = _receipts[key];
    if (cached != null) return Success(cached);
    if (!signedIn) return Error(_unauthorized);
    if (config.maintenance) {
      return const Error(
        ApiFailure(code: ApiCodes.maintenance, statusCode: 503),
      );
    }

    final package = _findPackage(packageId);
    if (package == null) {
      return const Error(
        ApiFailure(code: ApiCodes.packageUnavailable, statusCode: 409),
      );
    }
    final quoted = _quote(package, extras);
    if (quoted case Error(:final failure)) return Error(failure);
    final quote = quoted.dataOrNull!;
    final priceFailure = _checkPrice(quote.amount, expected, due: quote.cash);
    if (priceFailure != null) return Error(priceFailure);

    final destination = _destination(package.destinationCode);

    if (packageId == 'TH_3_30') {
      _orders.insert(
        0,
        _order(package, destination, OrderOutcome.failedRefunded),
      );
      return const Error(ApiFailure(code: 'order-failed', statusCode: 502));
    }

    _balance -= quote.cash;
    final request = extras.gift ?? extras.alsoGift;
    Esim? esim;
    final orderIds = <String>[];
    for (final item in quote.items) {
      final gift = item.kind == QuoteItemKind.gift;
      final order = _order(
        package,
        destination,
        OrderOutcome.completed,
        item: _program == null ? null : item,
        gift: gift
            ? OrderGift(
                to: item.to,
                wrap: request!.wrap,
                message: request.message,
                status: GiftStatus.pending,
              )
            : null,
      );
      _orders.insert(0, order);
      orderIds.add(order.id!);
      if (gift) {
        _program!.sendGift(order, item.to!);
      } else {
        esim = _newEsim(package, destination);
        _esims.insert(0, esim);
      }
    }
    if (_program case final program? when quote.coinsSpent > 0) {
      program.spend(quote.coinsSpent, orderIds.first);
      _user = _user!.copyWith(rewards: program.userRewards);
    }
    return Success(
      _receipts[key] = PurchaseReceipt(
        orderId: orderIds.first,
        giftOrderId: orderIds.length > 1 ? orderIds.last : null,
        charged: quote.items.first.cash,
        esimId: esim?.id,
        esim: esim,
        balanceAfter: _balance,
      ),
    );
  }

  Future<Result<PurchaseReceipt>> topUp(
    String esimId,
    String packageId,
    String key,
    Money expected,
  ) async {
    await _wait(purchaseLatency);
    final cached = _receipts[key];
    if (cached != null) return Success(cached);
    if (!signedIn) return Error(_unauthorized);
    final i = _esims.indexWhere((e) => e.id == esimId);
    if (i < 0) return const Error(NotFoundFailure());
    final current = _esims[i];
    if (current.status == EsimStatus.expired) {
      return const Error(
        ApiFailure(code: ApiCodes.packageUnavailable, statusCode: 409),
      );
    }
    final package = CatalogFixtures.topUps(
      current.destinationCode,
    ).where((p) => p.id == packageId).firstOrNull;
    if (package == null) {
      return const Error(
        ApiFailure(code: ApiCodes.packageUnavailable, statusCode: 409),
      );
    }
    final priceFailure = _checkPrice(
      package.price,
      expected,
      due: package.price,
    );
    if (priceFailure != null) return Error(priceFailure);

    _balance -= package.price;
    final base = current.expiresAt ?? _now();
    final updated = current.copyWith(
      volumeBytes: (current.volumeBytes ?? 0) + (package.volumeBytes ?? 0),
      days: current.days + package.days,
      expiresAt: current.expiresAt == null
          ? null
          : base.add(Duration(days: package.days)),
      status: current.status == EsimStatus.usedUp
          ? EsimStatus.active
          : current.status,
      updatedAt: _now(),
    );
    _esims[i] = updated;
    final order = _order(
      package,
      _destination(package.destinationCode),
      OrderOutcome.completed,
      addOn: true,
    );
    _orders.insert(0, order);
    return Success(
      _receipts[key] = PurchaseReceipt(
        orderId: order.id!,
        charged: order.amount,
        esimId: updated.id,
        esim: updated,
        balanceAfter: _balance,
      ),
    );
  }

  /// [due] is what the balance has to pay.
  Failure? _checkPrice(Money price, Money expected, {required Money due}) {
    if (price != expected) {
      return ApiFailure(
        code: ApiCodes.priceChanged,
        statusCode: 409,
        details: {'newPriceCents': price.cents},
      );
    }
    if (_balance < due) {
      return ApiFailure(
        code: ApiCodes.insufficientBalance,
        statusCode: 402,
        details: {'missingCents': due.cents - _balance.cents},
      );
    }
    return null;
  }

  EsimPackage? _findPackage(String id) {
    final code = id.split('_').first;
    return CatalogFixtures.packages(code).where((p) => p.id == id).firstOrNull;
  }

  Destination _destination(String code) =>
      CatalogFixtures.destinations().firstWhere((d) => d.code == code);

  WalletOrder _order(
    EsimPackage p,
    Destination d,
    OrderOutcome outcome, {
    bool addOn = false,
    QuoteItem? item,
    OrderGift? gift,
  }) => WalletOrder(
    coinsSpent: item?.coinsSpent ?? 0,
    cash: item?.cash,
    gift: gift,
    isGift: gift != null,
    number: '${++_orderSeq}',
    id: 'mock-order-$_orderSeq',
    type: addOn ? OrderType.topUp : OrderType.purchase,
    outcome: outcome,
    amount: p.price,
    createdAt: _now(),
    destinationNames: d.names,
    volumeBytes: p.volumeBytes,
    days: p.days,
    unlimited: p.isUnlimited,
    addOn: addOn,
  );

  Esim _newEsim(EsimPackage p, Destination d) {
    final n = ++_esimSeq;
    return Esim(
      id: 'esim_$n',
      destinationCode: d.code,
      destinationNames: d.names,
      countryCount: d.countryCount,
      kind: p.kind,
      days: p.days,
      volumeBytes: p.volumeBytes,
      dailyBytes: p.dailyBytes,
      status: EsimStatus.notInstalled,
      smdpAddress: 'smdp.example.com',
      activationCode: _activationCode(n),
      iccid: '8999000000001234${(567 + n).toString().padLeft(3, '0')}',
      installBy: _now().add(Duration(days: p.installWithinDays)),
      updatedAt: _now(),
      topUpSupported: p.topUp,
    );
  }

  String _activationCode(int n) {
    const chars = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';
    String block(int seed) => String.fromCharCodes([
      for (var i = 0; i < 4; i++)
        chars.codeUnitAt((seed * 7 + i * 11 + n * 5) % chars.length),
    ]);
    return 'K$n-${block(3)}-${block(5)}-${block(9)}';
  }

  Future<Result<ReferralInfo>> referral() async {
    await _wait();
    if (!signedIn) return Error(_unauthorized);
    final reward = Money(config.referralRewardCents);
    final now = _now();
    return Success(
      ReferralInfo(
        code: 'WAY7K2Q',
        link: Uri.parse('https://waysim.co/r/WAY7K2Q'),
        reward: reward,
        invited: 5,
        credited: const Money(900),
        pending: 1,
        rejected: 1,
        coins: _program == null
            ? null
            : const ReferralCoins(
                inviter: 3,
                invitee: 2,
                minPurchase: Money(1000),
                perYear: 10,
                earned: 6,
              ),
        invites: [
          Invite(
            maskedEmail: 'a***@gmail.com',
            registeredAt: DateTime(now.year, 10, 2),
            status: InviteStatus.credited,
            reward: reward,
          ),
          Invite(
            maskedEmail: 'm***@mail.ru',
            registeredAt: DateTime(now.year, 9, 30),
            status: InviteStatus.pending,
          ),
          Invite(
            maskedEmail: 'd***@icloud.com',
            registeredAt: DateTime(now.year, 9, 26),
            status: InviteStatus.credited,
            reward: reward,
          ),
          Invite(
            maskedEmail: 'k***@yandex.ru',
            registeredAt: DateTime(now.year, 9, 21),
            status: InviteStatus.rejected,
          ),
        ],
      ),
    );
  }

  void _seedHistory() {
    final now = _now();
    final names = {for (final d in CatalogFixtures.destinations()) d.code: d};
    const gb = 1024 * 1024 * 1024;

    Esim seed(
      String id,
      String code,
      PackageKind kind,
      int days,
      EsimStatus status, {
      int? volume,
      int? daily,
      int used = 0,
      DateTime? expires,
      DateTime? installBy,
      String? device,
      Duration? updated,
      EsimGift? gift,
    }) {
      final d = names[code]!;
      return Esim(
        id: id,
        destinationCode: code,
        destinationNames: d.names,
        countryCount: d.countryCount,
        kind: kind,
        days: days,
        volumeBytes: volume,
        dailyBytes: daily,
        usedBytes: used,
        status: status,
        expiresAt: expires,
        installBy: installBy,
        deviceName: device,
        gift: gift,
        updatedAt: updated == null ? null : now.subtract(updated),
        smdpAddress: 'smdp.example.com',
        activationCode: _activationCode(_esimSeq++ + 40),
        iccid: '8999000000001234${(500 + _esimSeq).toString().padLeft(3, '0')}',
      );
    }

    _esims.addAll([
      seed(
        'esim_seed_tr',
        'TR',
        PackageKind.limited,
        30,
        EsimStatus.active,
        volume: 5 * gb,
        used: (1.8 * gb).round(),
        expires: now.add(const Duration(days: 18, hours: 3)),
        device: 'iPhone 15',
        updated: const Duration(minutes: 12),
      ),
      seed(
        'esim_seed_ge',
        'GE',
        PackageKind.unlimited,
        7,
        EsimStatus.notInstalled,
        daily: gb,
        installBy: DateTime(now.year + 1, 4, 1),
        gift: MockProgram.esimGift,
      ),
      seed(
        'esim_seed_eu',
        'EU',
        PackageKind.limited,
        30,
        EsimStatus.installed,
        volume: 10 * gb,
        installBy: DateTime(now.year + 1, 3, 20),
        device: 'iPhone 15',
        updated: const Duration(hours: 5),
      ),
      seed(
        'esim_seed_th',
        'TH',
        PackageKind.limited,
        30,
        EsimStatus.expired,
        volume: 3 * gb,
        used: (2.4 * gb).round(),
        expires: now.subtract(const Duration(days: 40)),
        device: 'iPhone 15',
      ),
      seed(
        'esim_seed_jp',
        'JP',
        PackageKind.limited,
        7,
        EsimStatus.usedUp,
        volume: 1 * gb,
        used: 1 * gb,
        expires: now.add(const Duration(days: 2)),
        device: 'iPhone 15',
      ),
    ]);

    WalletOrder order(
      String n,
      OrderType type,
      OrderOutcome outcome,
      int cents,
      DateTime at, {
      String? code,
      int? gbs,
      int? days,
      bool unlimited = false,
      bool addOn = false,
      PaymentInfo? payment,
    }) => WalletOrder(
      number: n,
      type: type,
      outcome: outcome,
      amount: Money(cents),
      createdAt: at,
      destinationNames: code == null ? const {} : names[code]!.names,
      volumeBytes: gbs == null ? null : gbs * gb,
      days: days,
      unlimited: unlimited,
      addOn: addOn,
      payment: payment,
    );

    final y = now.year;
    _orders.addAll([
      order(
        '10234',
        OrderType.purchase,
        OrderOutcome.completed,
        599,
        DateTime(y, 10, 3, 14, 20),
        code: 'TR',
        gbs: 5,
        days: 30,
      ),
      order(
        '10229',
        OrderType.topUp,
        OrderOutcome.completed,
        399,
        DateTime(y, 10, 1, 9, 5),
        code: 'TR',
        gbs: 3,
        days: 30,
        addOn: true,
      ),
      order(
        '10211',
        OrderType.purchase,
        OrderOutcome.completed,
        1699,
        DateTime(y, 9, 28, 19, 42),
        code: 'GE',
        days: 7,
        unlimited: true,
      ),
      order(
        '10198',
        OrderType.purchase,
        OrderOutcome.failedRefunded,
        499,
        DateTime(y, 9, 21, 11, 15),
        code: 'TH',
        gbs: 3,
        days: 30,
      ),
      order(
        '10187',
        OrderType.purchase,
        OrderOutcome.completed,
        1499,
        DateTime(y, 9, 15, 8, 30),
        code: 'EU',
        gbs: 10,
        days: 30,
      ),
      order(
        '10176',
        OrderType.topUp,
        OrderOutcome.completed,
        2000,
        DateTime(y, 10, 2, 10, 12),
        payment: _paidByCard,
      ),
      order(
        '10150',
        OrderType.topUp,
        OrderOutcome.completed,
        1000,
        DateTime(y, 9, 12, 16, 40),
        payment: _paidByCard,
      ),
    ]);
  }
}
