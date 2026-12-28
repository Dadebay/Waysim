import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/bloc/async_cubit.dart';
import '../../domain/repositories/purchase_repository.dart';

/// The coin/money split of a checkout. [extras] always belongs to the quote in
/// the state: a changed choice drops the old numbers first.
class QuoteCubit extends Cubit<AsyncState<OrderQuote>> {
  QuoteCubit(this._repository, {required this.packageId, this.days})
    : super(const AsyncLoading());

  final PurchaseRepository _repository;
  final String packageId;
  final int? days;
  OrderExtras extras = const OrderExtras();
  int _generation = 0;

  Future<void> load([OrderExtras? next]) async {
    extras = next ?? extras;
    final generation = ++_generation;
    emit(const AsyncLoading());
    final result = await _repository.quote(
      packageId: packageId,
      days: days,
      extras: extras,
    );
    if (isClosed || generation != _generation) return;
    emit(result.fold(AsyncData<OrderQuote>.new, AsyncFailure<OrderQuote>.new));
  }
}
