import '../../../core/utils/result.dart';
import '../../../mock/mock_backend.dart';
import '../domain/entities/friends_entities.dart';
import '../domain/repositories/friends_repository.dart';

class MockFriendsRepository implements FriendsRepository {
  MockFriendsRepository(this._backend);

  final MockBackend _backend;

  @override
  Future<Result<FriendsOverview>> overview() =>
      _backend.program((p) => p.overview());
  @override
  Future<Result<FoundPerson>> search(String id) =>
      _backend.program((p) => p.search(id));
  @override
  Future<Result<FoundPerson>> sendRequest(String id) =>
      _backend.program((p) => p.sendRequest(id));
  @override
  Future<Result<FoundPerson>> accept(String id) =>
      _backend.program((p) => p.accept(id));
  @override
  Future<Result<void>> decline(String id) =>
      _backend.program((p) => p.decline(id));
  @override
  Future<Result<List<Person>>> blocked() =>
      _backend.program((p) => p.blockedPeople());
  @override
  Future<Result<FriendProfile>> profile(String id) =>
      _backend.program((p) => p.profile(id));
  @override
  Future<Result<void>> remove(String id) =>
      _backend.program((p) => p.remove(id));
  @override
  Future<Result<void>> block(String id) => _backend.program((p) => p.block(id));
  @override
  Future<Result<void>> unblock(String id) =>
      _backend.program((p) => p.unblock(id));
  @override
  Future<Result<List<Gift>>> gifts({GiftBox box = GiftBox.all}) =>
      _backend.program((p) => p.giftList(box));
  @override
  Future<Result<Gift>> gift(String id) => _backend.program((p) => p.gift(id));
  @override
  Future<Result<Gift>> openGift(String id) =>
      _backend.program((p) => p.openGift(id));
}
