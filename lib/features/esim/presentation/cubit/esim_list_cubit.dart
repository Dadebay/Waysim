import '../../../../core/bloc/async_cubit.dart';
import '../../../../core/utils/result.dart';
import '../../domain/entities/esim.dart';
import '../../domain/repositories/esim_repository.dart';

class EsimListCubit extends AsyncCubit<List<Esim>> {
  EsimListCubit(this._repository) : super(_repository.list);

  final EsimRepository _repository;
  int _session = 0;

  /// Shows the eSIMs saved on the phone straight away and refreshes them from
  /// the network behind them, so the list opens at once offline (or behind a
  /// VPN with no internet) instead of after the connection times out.
  @override
  Future<void> load({bool silent = false}) async {
    if (!silent && state is! AsyncData<List<Esim>>) {
      final saved = await _repository.cached();
      if (isClosed) return;
      if (saved.isNotEmpty && state is! AsyncData<List<Esim>>) {
        put(saved);
        return super.load(silent: true);
      }
    }
    return super.load(silent: silent);
  }

  Esim? byId(String id) {
    for (final e in state.dataOrNull ?? const <Esim>[]) {
      if (e.id == id) return e;
    }
    return null;
  }

  void replace(Esim esim) {
    final current = state.dataOrNull ?? const <Esim>[];
    if (isClosed) return;
    final index = current.indexWhere((e) => e.id == esim.id);
    final next = [...current];
    if (index < 0) {
      next.insert(0, esim);
    } else {
      next[index] = esim;
    }
    put(next);
  }

  Future<Result<Esim>> bind(Esim esim, {required String deviceName}) async {
    final result = await _repository.bindToDevice(
      esim.id,
      deviceName: deviceName,
    );
    if (result case Success(:final data)) replace(data);
    return result;
  }

  Future<Result<Esim>> detail(String id, {bool refresh = false}) async {
    final session = _session;
    final result = refresh
        ? await _repository.refresh(id)
        : await _repository.get(id);
    if (!isClosed && session == _session) {
      if (result case Success(:final data)) replace(data);
    }
    return result;
  }

  void clear() {
    _session++;
    put(const []);
  }
}
