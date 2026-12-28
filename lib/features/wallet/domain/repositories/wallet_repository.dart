import '../../../../core/utils/formatters/money.dart';
import '../../../../core/utils/result.dart';
import '../entities/wallet_entities.dart';

abstract interface class WalletRepository {
  Future<Result<List<Map<String, dynamic>>>> ledger();
  Future<Result<Money>> balance();
  Future<Result<TopUpSession>> payment(String id);

  Future<Result<List<WalletOrder>>> orders(OrderType type);
  Future<Result<WalletOrder>> order(String id);
}
