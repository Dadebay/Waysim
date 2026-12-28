import '../../../core/utils/formatters/money.dart';
import '../../../core/utils/result.dart';
import '../../../mock/mock_backend.dart';
import '../domain/entities/wallet_entities.dart';
import '../domain/repositories/wallet_repository.dart';

class MockWalletRepository implements WalletRepository {
  @override
  Future<Result<List<Map<String, dynamic>>>> ledger() async =>
      const Success([]);
  MockWalletRepository(this._backend);

  final MockBackend _backend;
  @override
  Future<Result<TopUpSession>> payment(String id) => _backend.payment(id);

  @override
  Future<Result<Money>> balance() => _backend.balance();

  @override
  Future<Result<List<WalletOrder>>> orders(OrderType type) =>
      _backend.orders(type);

  @override
  Future<Result<WalletOrder>> order(String id) => _backend.order(id);
}
