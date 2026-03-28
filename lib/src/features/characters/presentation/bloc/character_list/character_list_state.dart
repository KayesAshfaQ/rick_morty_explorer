import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../domain/entities/character.dart';

part 'character_list_state.freezed.dart';

@freezed
class CharacterListState with _$CharacterListState {
  const factory CharacterListState.initial() = _Initial;

  const factory CharacterListState.loading() = _Loading;

  const factory CharacterListState.loaded({
    required List<Character> characters,
    required int currentPage,
    required bool hasReachedMax,
    required bool isFetchingNextPage,
  }) = _Loaded;

  const factory CharacterListState.error(String message) = _Error;
}
