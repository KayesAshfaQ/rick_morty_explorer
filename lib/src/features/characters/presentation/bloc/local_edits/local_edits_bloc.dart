import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/usecases/get_local_edits.dart';
import '../../../domain/usecases/reset_all_local_edits.dart';
import '../../../domain/usecases/reset_local_edit.dart';
import 'local_edits_event.dart';
import 'local_edits_state.dart';

class LocalEditsBloc extends Bloc<LocalEditsEvent, LocalEditsState> {
  final GetLocalEdits _getLocalEdits;
  final ResetLocalEdit _resetLocalEdit;
  final ResetAllLocalEdits _resetAllLocalEdits;

  LocalEditsBloc({
    required GetLocalEdits getLocalEdits,
    required ResetLocalEdit resetLocalEdit,
    required ResetAllLocalEdits resetAllLocalEdits,
  })  : _getLocalEdits = getLocalEdits,
        _resetLocalEdit = resetLocalEdit,
        _resetAllLocalEdits = resetAllLocalEdits,
        super(const LocalEditsState.initial()) {
    on<LocalEditsLoad>(_onLoad);
    on<LocalEditsResetOne>(_onResetOne);
    on<LocalEditsResetAll>(_onResetAll);
  }

  Future<void> _onLoad(
    LocalEditsLoad event,
    Emitter<LocalEditsState> emit,
  ) async {
    emit(const LocalEditsState.loading());
    final result = await _getLocalEdits().run();
    result.fold(
      (failure) => emit(LocalEditsState.error(failure.message)),
      (edits) => emit(LocalEditsState.loaded(edits)),
    );
  }

  Future<void> _onResetOne(
    LocalEditsResetOne event,
    Emitter<LocalEditsState> emit,
  ) async {
    final result = await _resetLocalEdit(event.id).run();
    result.fold(
      (failure) => emit(LocalEditsState.error(failure.message)),
      (_) => add(const LocalEditsEvent.load()),
    );
  }

  Future<void> _onResetAll(
    LocalEditsResetAll event,
    Emitter<LocalEditsState> emit,
  ) async {
    final result = await _resetAllLocalEdits().run();
    result.fold(
      (failure) => emit(LocalEditsState.error(failure.message)),
      (_) => add(const LocalEditsEvent.load()),
    );
  }
}
