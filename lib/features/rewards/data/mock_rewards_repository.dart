import '../../../core/utils/result.dart';
import '../../../mock/mock_backend.dart';
import '../domain/entities/rewards_entities.dart';
import '../domain/repositories/rewards_repository.dart';

class MockRewardsRepository implements RewardsRepository {
  MockRewardsRepository(this._backend);

  final MockBackend _backend;

  @override
  Future<Result<RewardsSummary>> summary() => _backend.rewardsSummary();
  @override
  Future<Result<TicketCollection>> tickets() =>
      _backend.program((p) => p.ticketCollection());
  @override
  Future<Result<List<CoinEntry>>> coinEntries() =>
      _backend.program((p) => p.coinEntries());
  @override
  Future<Result<List<RewardEvent>>> events() =>
      _backend.program((p) => p.events());
  @override
  Future<Result<void>> acknowledge(List<String> ids) =>
      _backend.program((p) => p.acknowledge(ids));
}
