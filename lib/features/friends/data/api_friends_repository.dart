import '../../../core/network/api_client.dart';
import '../../../core/network/api_helpers.dart';
import '../../../core/network/api_response.dart';
import '../../../core/utils/formatters/money.dart';
import '../../../core/utils/result.dart';
import '../domain/entities/friends_entities.dart';
import '../domain/repositories/friends_repository.dart';

class ApiFriendsRepository implements FriendsRepository {
  ApiFriendsRepository(this.api);
  final ApiClient api;

  static String _friend(String id) => '/v1/friends/${Uri.encodeComponent(id)}';

  static String _request(String id) =>
      '/v1/friends/requests/${Uri.encodeComponent(id)}';

  static String _gift(String id) => '/v1/gifts/${Uri.encodeComponent(id)}';

  @override
  Future<Result<FriendsOverview>> overview() => apiResult(() async {
    final j = asMap(await api.get('/v1/friends'));
    List<Friend> list(String key) => j.listOf(key).map(friendFromApi).toList();
    return FriendsOverview(
      friends: list('friends'),
      incoming: list('incoming'),
      outgoing: list('outgoing'),
    );
  });

  @override
  Future<Result<FoundPerson>> search(String id) => apiResult(
    () async => _found(
      await api.get('/v1/friends/search', queryParameters: {'id': id}),
    ),
  );

  @override
  Future<Result<FoundPerson>> sendRequest(String id) => apiResult(
    () async =>
        _found(await api.post('/v1/friends/requests', data: {'id': id})),
  );

  @override
  Future<Result<FoundPerson>> accept(String id) =>
      apiResult(() async => _found(await api.post('${_request(id)}/accept')));

  @override
  Future<Result<void>> decline(String id) => apiResult(() async {
    await api.post('${_request(id)}/decline');
  });

  @override
  Future<Result<List<Person>>> blocked() => apiResult(
    () async => parseList(await api.get('/v1/friends/blocked'), personFromApi),
  );

  @override
  Future<Result<FriendProfile>> profile(String id) => apiResult(() async {
    final j = asMap(await api.get(_friend(id)));
    return FriendProfile(
      friend: friendFromApi(j),
      gifts: j.listOf('gifts').map(giftFromApi).toList(),
    );
  });

  @override
  Future<Result<void>> remove(String id) => apiResult(() async {
    await api.delete(_friend(id));
  });

  @override
  Future<Result<void>> block(String id) => apiResult(() async {
    await api.post('${_friend(id)}/block');
  });

  @override
  Future<Result<void>> unblock(String id) => apiResult(() async {
    await api.delete('${_friend(id)}/block');
  });

  @override
  Future<Result<List<Gift>>> gifts({GiftBox box = GiftBox.all}) =>
      apiResult(() async {
        final rows = await apiPages(api, '/v1/gifts', query: {'box': box.name});
        return rows.map(giftFromApi).toList();
      });

  @override
  Future<Result<Gift>> gift(String id) =>
      apiResult(() async => giftFromApi(asMap(await api.get(_gift(id)))));

  @override
  Future<Result<Gift>> openGift(String id) => apiResult(
    () async => giftFromApi(asMap(await api.post('${_gift(id)}/open'))),
  );

  static FoundPerson _found(dynamic json) {
    final j = asMap(json);
    return FoundPerson(
      personFromApi(j),
      FriendRelation.values.asNameMap()[j.str('relation')] ??
          FriendRelation.unknown,
    );
  }
}

Person personFromApi(Map<String, dynamic> j) => Person(
  id: j.reqStr('id'),
  nickname: j.str('nickname', j.str('id')),
  initial: j.str('initial'),
  avatarUrl: j.strOrNull('avatarUrl'),
  level: j.intVal('level', 1),
);

Person? personOrNull(Map<String, dynamic>? j) =>
    j == null ? null : personFromApi(j);

Friend friendFromApi(Map<String, dynamic> j) => Friend(
  person: personFromApi(j),
  since: j.dateOrNull('since'),
  esimSupported: j['esimSupported'] as bool?,
);

GiftStatus giftStatus(String status) =>
    GiftStatus.values.asNameMap()[status] ?? GiftStatus.unknown;

Gift giftFromApi(Map<String, dynamic> j) {
  final amount = j.intOrNull('amountCents');
  return Gift(
    id: j.reqStr('id'),
    direction:
        GiftDirection.values.asNameMap()[j.str('direction')] ??
        GiftDirection.unknown,
    status: giftStatus(j.str('status')),
    title: j.str('title'),
    friend: personOrNull(j.mapOrNull('friend')),
    wrap: j.strOrNull('wrap'),
    message: j.strOrNull('message'),
    amount: amount == null ? null : Money(amount),
    coinsAwarded: j.intVal('coinsAwarded'),
    esimId: j.strOrNull('esimId'),
    openedAt: j.dateOrNull('openedAt'),
    installedAt: j.dateOrNull('installedAt'),
    createdAt: j.dateOrNull('createdAt'),
  );
}
