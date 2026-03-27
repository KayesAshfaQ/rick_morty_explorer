import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../domain/entities/character.dart';

part 'edit_character_state.freezed.dart';

@freezed
class EditCharacterState with _$EditCharacterState {
  const factory EditCharacterState.initial() = _Initial;
  const factory EditCharacterState.saving() = _Saving;
  const factory EditCharacterState.success(Character character) = _Success;
  const factory EditCharacterState.error(String message) = _Error;
}
