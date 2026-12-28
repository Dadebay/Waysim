import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/utils/result.dart';
import '../../domain/entities/friends_entities.dart';
import '../../domain/repositories/friends_repository.dart';

class AddFriendState extends Equatable {
  const AddFriendState({this.busy = false, this.found, this.failure});

  final bool busy;
  final FoundPerson? found;
  final Failure? failure;

  bool get notFound =>
      failure is NotFoundFailure || failure?.code == 'not_found';

  @override
  List<Object?> get props => [busy, found, failure];
}

class AddFriendCubit extends Cubit<AddFriendState> {
  AddFriendCubit(this._repository) : super(const AddFriendState());

  final FriendsRepository _repository;
  int _generation = 0;

  Future<void> search(String id) async {
    final value = id.trim().toUpperCase();
    if (value.isEmpty) return reset();
    await _run(() => _repository.search(value), null);
  }

  Future<void> send() async {
    final found = state.found;
    if (found == null || state.busy) return;
    await _run(() => _repository.sendRequest(found.person.id), found);
  }

  /// The typed id changed: drop the old answer.
  void reset() {
    _generation++;
    emit(const AddFriendState());
  }

  Future<void> _run(
    Future<Result<FoundPerson>> Function() request,
    FoundPerson? keep,
  ) async {
    final generation = ++_generation;
    emit(AddFriendState(busy: true, found: keep));
    final result = await request();
    if (isClosed || generation != _generation) return;
    emit(
      result.fold(
        (found) => AddFriendState(found: found),
        (failure) => AddFriendState(found: keep, failure: failure),
      ),
    );
  }
}
