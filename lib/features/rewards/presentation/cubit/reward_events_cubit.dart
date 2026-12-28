import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/rewards_entities.dart';
import '../../domain/repositories/rewards_repository.dart';

/// One-time screens: the state is the queue, the first one is on screen.
class RewardEventsCubit extends Cubit<List<RewardEvent>> {
  RewardEventsCubit(this._repository) : super(const []);

  final RewardsRepository _repository;
  bool _loading = false;

  Future<void> load() async {
    if (_loading || state.isNotEmpty) return;
    _loading = true;
    try {
      // Types this build cannot show are acknowledged, or they would fill the
      // 20-item page for good.
      while (true) {
        final events = (await _repository.events()).dataOrNull;
        if (isClosed || events == null) return;
        final known = [
          for (final e in events)
            if (e.type != RewardEventType.unknown) e,
        ];
        final unknown = [
          for (final e in events)
            if (e.type == RewardEventType.unknown) e.id,
        ];
        if (unknown.isNotEmpty) {
          final acked = await _repository.acknowledge(unknown);
          if (isClosed) return;
          if (known.isEmpty && acked.isSuccess) continue;
        }
        emit(known);
        return;
      }
    } finally {
      _loading = false;
    }
  }

  /// The first event was shown.
  Future<void> dismiss() async {
    if (state.isEmpty) return;
    final shown = state.first;
    emit(state.sublist(1));
    final acked = await _repository.acknowledge([shown.id]);
    if (acked.isSuccess && !isClosed && state.isEmpty) await load();
  }
}
