import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/services/analytics_service.dart';
import '../../../../core/services/store_purchases.dart';
import '../../../../core/utils/app_logger.dart';
import '../../../../core/utils/formatters/money.dart';
import '../../../../core/utils/result.dart';
import '../../domain/repositories/wallet_repository.dart';
import 'wallet_cubit.dart';

enum TopUpPhase { form, buying, paying, credited }

class TopUpState extends Equatable {
  const TopUpState({
    this.options = const [],
    this.loading = true,
    this.selected,
    this.phase = TopUpPhase.form,
    this.failure,
    this.slow = false,
  });

  final List<StoreTopUp> options;
  final bool loading;
  final StoreTopUp? selected;
  final TopUpPhase phase;
  final Failure? failure;

  /// Polling stopped without an answer; a push reports the result.
  final bool slow;

  TopUpState copyWith({
    List<StoreTopUp>? options,
    bool? loading,
    StoreTopUp? selected,
    TopUpPhase? phase,
    Failure? Function()? failure,
    bool? slow,
  }) => TopUpState(
    options: options ?? this.options,
    loading: loading ?? this.loading,
    selected: selected ?? this.selected,
    phase: phase ?? this.phase,
    failure: failure == null ? this.failure : failure(),
    slow: slow ?? this.slow,
  );

  @override
  List<Object?> get props => [options, loading, selected, phase, failure, slow];

  @override
  String toString() =>
      'TopUpState(phase: ${phase.name}, selected: ${selected?.id}, '
      'options: ${options.length}, failure: ${failure?.code})';
}

class TopUpCubit extends Cubit<TopUpState> {
  TopUpCubit({
    required this._repository,
    required this._wallet,
    required this._analytics,
    required this._store,
    required this._userId,
    this._needed,
    this.pollInterval = const Duration(seconds: 2),
  }) : super(const TopUpState());

  static const _method = 'store';

  /// About a minute at the default interval.
  static const maxPolls = 30;

  final WalletRepository _repository;
  final WalletCubit _wallet;
  final AnalyticsService _analytics;
  final StorePurchases _store;
  final String? _userId;

  /// What is missing for the purchase that led here.
  final Money? _needed;
  final Duration pollInterval;

  Timer? _poll;
  int _polls = 0;
  bool _checking = false;
  bool _visible = true;
  Money? _balanceBefore;

  Future<void> initialize() async {
    final userId = _userId;
    emit(state.copyWith(loading: true));
    final options = userId == null
        ? const <StoreTopUp>[]
        : await _store.topUps(userId);
    if (isClosed) return;
    final needed = _needed;
    emit(
      state.copyWith(
        options: options,
        loading: false,
        selected: needed == null
            ? null
            : options
                      .where((o) => o.credit.cents >= needed.cents)
                      .firstOrNull ??
                  options.lastOrNull,
      ),
    );
  }

  void setVisible(bool visible) {
    _visible = visible;
    if (!visible) {
      _poll?.cancel();
    } else if (state.phase == TopUpPhase.paying) {
      _startPolling();
      unawaited(checkNow());
    }
  }

  void select(StoreTopUp option) =>
      emit(state.copyWith(selected: option, failure: () => null));

  Future<void> submit() async {
    final userId = _userId;
    final option = state.selected;
    if (state.phase != TopUpPhase.form || userId == null || option == null) {
      return;
    }
    emit(state.copyWith(phase: TopUpPhase.buying, failure: () => null));

    // The new balance is the only sign that the backend got the money, so
    // nothing is bought while the backend cannot be reached.
    final before = await _repository.balance();
    if (isClosed) return;
    if (before case Error(:final failure)) {
      emit(state.copyWith(phase: TopUpPhase.form, failure: () => failure));
      return;
    }
    _balanceBefore = before.dataOrNull;

    _analytics.startedTopUp(method: _method, amount: option.credit);
    final result = await _store.buy(userId, option);
    AppLogger.i('[TOPUP] Store result=${result.name} product=${option.id}');
    if (isClosed) return;
    switch (result) {
      case StorePurchaseResult.completed:
        emit(state.copyWith(phase: TopUpPhase.paying));
        _startPolling();
        await checkNow();
      case StorePurchaseResult.pending:
        emit(state.copyWith(phase: TopUpPhase.paying, slow: true));
      case StorePurchaseResult.canceled:
        emit(state.copyWith(phase: TopUpPhase.form));
      case StorePurchaseResult.failed:
        emit(
          state.copyWith(
            phase: TopUpPhase.form,
            failure: () => const ApiFailure(code: ApiCodes.cardFailed),
          ),
        );
    }
  }

  /// shortcut: any growth of the balance counts as this top-up; compare store
  /// transaction ids once the backend returns them.
  Future<void> checkNow() async {
    final before = _balanceBefore;
    if (before == null ||
        state.phase != TopUpPhase.paying ||
        _checking ||
        !_visible) {
      return;
    }
    _checking = true;
    final balance = (await _repository.balance()).dataOrNull;
    _checking = false;
    if (isClosed ||
        state.phase != TopUpPhase.paying ||
        balance == null ||
        balance.cents <= before.cents) {
      return;
    }
    _poll?.cancel();
    _analytics.creditedTopUp(method: _method, amount: state.selected!.credit);
    unawaited(_wallet.refresh());
    emit(state.copyWith(phase: TopUpPhase.credited));
  }

  void _startPolling() {
    _poll?.cancel();
    _polls = 0;
    if (!_visible) return;
    if (state.slow) emit(state.copyWith(slow: false));
    _poll = Timer.periodic(pollInterval, (timer) {
      if (++_polls > maxPolls) {
        timer.cancel();
        emit(state.copyWith(slow: true));
      } else {
        unawaited(checkNow());
      }
    });
  }

  @override
  Future<void> close() {
    _poll?.cancel();
    return super.close();
  }
}
