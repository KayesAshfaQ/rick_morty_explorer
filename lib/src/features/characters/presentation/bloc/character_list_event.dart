import 'package:freezed_annotation/freezed_annotation.dart';

part 'character_list_event.freezed.dart';

@freezed
class CharacterListEvent with _$CharacterListEvent {
  const factory CharacterListEvent.fetchInitialCharacters() = FetchInitialCharacters;
  const factory CharacterListEvent.fetchNextPage() = FetchNextPage;
  const factory CharacterListEvent.refreshCharacters() = RefreshCharacters;
}
