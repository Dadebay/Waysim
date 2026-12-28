import '../../../../core/utils/result.dart';
import '../entities/friends_entities.dart';

/// `id` of a person is the public id (`A001249`).
abstract interface class FriendsRepository {
  Future<Result<FriendsOverview>> overview();
  Future<Result<FoundPerson>> search(String id);
  Future<Result<FoundPerson>> sendRequest(String id);
  Future<Result<FoundPerson>> accept(String id);

  /// Declines a request to me or cancels mine.
  Future<Result<void>> decline(String id);
  Future<Result<List<Person>>> blocked();
  Future<Result<FriendProfile>> profile(String id);
  Future<Result<void>> remove(String id);
  Future<Result<void>> block(String id);
  Future<Result<void>> unblock(String id);

  Future<Result<List<Gift>>> gifts({GiftBox box = GiftBox.all});
  Future<Result<Gift>> gift(String id);
  Future<Result<Gift>> openGift(String id);
}
