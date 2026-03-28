import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../domain/entities/character.dart';

part 'character_list_event.freezed.dart';

@freezed
class CharacterListEvent with _$CharacterListEvent {
  const factory CharacterListEvent.fetchInitialCharacters() =
      FetchInitialCharacters;
  const factory CharacterListEvent.fetchNextPage() = FetchNextPage;
  const factory CharacterListEvent.refreshCharacters() = RefreshCharacters;
  const factory CharacterListEvent.refreshCharacter(int id) = RefreshCharacter;
  const factory CharacterListEvent.characterUpdated(Character character) =
      CharacterUpdated;
}
