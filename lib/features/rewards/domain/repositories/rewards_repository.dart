import '../../../../core/utils/result.dart';
import '../entities/rewards_entities.dart';

abstract interface class RewardsRepository {
  Future<Result<RewardsSummary>> summary();
  Future<Result<TicketCollection>> tickets();
  Future<Result<List<CoinEntry>>> coinEntries();

  /// Not yet acknowledged, oldest first, at most 20.
  Future<Result<List<RewardEvent>>> events();
  Future<Result<void>> acknowledge(List<String> ids);
}
