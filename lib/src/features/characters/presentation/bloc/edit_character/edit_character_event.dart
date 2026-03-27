import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../domain/entities/character.dart';

part 'edit_character_event.freezed.dart';

@freezed
class EditCharacterEvent with _$EditCharacterEvent {
  const factory EditCharacterEvent.submitted(Character character) = EditCharacterSubmitted;
}
