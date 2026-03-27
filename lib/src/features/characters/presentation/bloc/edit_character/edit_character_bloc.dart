import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/usecases/edit_character.dart';
import 'edit_character_event.dart';
import 'edit_character_state.dart';

class EditCharacterBloc extends Bloc<EditCharacterEvent, EditCharacterState> {
  final EditCharacter _editCharacter;

  EditCharacterBloc({required EditCharacter editCharacter})
      : _editCharacter = editCharacter,
        super(const EditCharacterState.initial()) {
    on<EditCharacterSubmitted>(_onSubmitted);
  }

  Future<void> _onSubmitted(
    EditCharacterSubmitted event,
    Emitter<EditCharacterState> emit,
  ) async {
    emit(const EditCharacterState.saving());
    final result = await _editCharacter(event.character).run();
    result.fold(
      (failure) => emit(EditCharacterState.error(failure.message)),
      (_) => emit(EditCharacterState.success(event.character)),
    );
  }
}
