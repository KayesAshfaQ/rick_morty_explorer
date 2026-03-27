import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/character.dart';
import '../../domain/usecases/get_characters.dart';
import 'character_list_event.dart';
import 'character_list_state.dart';

class CharacterListBloc extends Bloc<CharacterListEvent, CharacterListState> {
  final GetCharacters getCharacters;

  CharacterListBloc({required this.getCharacters}) : super(const CharacterListState.initial()) {
    on<FetchInitialCharacters>(_onFetchInitialCharacters);
    on<FetchNextPage>(_onFetchNextPage);
    on<RefreshCharacters>(_onRefreshCharacters);
    on<CharacterUpdated>(_onCharacterUpdated);
  }

  Future<void> _onFetchInitialCharacters(
    FetchInitialCharacters event,
    Emitter<CharacterListState> emit,
  ) async {
    emit(const CharacterListState.loading());
    final result = await getCharacters(1).run();
    result.fold(
      (failure) => emit(CharacterListState.error(failure.message)),
      (characters) => emit(CharacterListState.loaded(
        characters: characters,
        currentPage: 1,
        hasReachedMax: characters.isEmpty,
        isFetchingNextPage: false,
      )),
    );
  }

  Future<void> _onFetchNextPage(
    FetchNextPage event,
    Emitter<CharacterListState> emit,
  ) async {
    await state.mapOrNull(
      loaded: (currentState) async {
        if (currentState.hasReachedMax || currentState.isFetchingNextPage) return;

        emit(currentState.copyWith(isFetchingNextPage: true));

        final nextPage = currentState.currentPage + 1;
        final result = await getCharacters(nextPage).run();

        result.fold(
          (failure) {
            // Revert fetching indicator if pagination request fails
            emit(currentState.copyWith(isFetchingNextPage: false));
          },
          (characters) {
            if (characters.isEmpty) {
              emit(currentState.copyWith(
                hasReachedMax: true,
                isFetchingNextPage: false,
              ));
            } else {
              emit(currentState.copyWith(
                characters: List.of(currentState.characters)..addAll(characters),
                currentPage: nextPage,
                isFetchingNextPage: false,
              ));
            }
          },
        );
      },
    );
  }

  Future<void> _onRefreshCharacters(
    RefreshCharacters event,
    Emitter<CharacterListState> emit,
  ) async {
    // Similar to initial fetch, used for pull-to-refresh
    emit(const CharacterListState.loading());
    final result = await getCharacters(1).run();
    result.fold(
      (failure) => emit(CharacterListState.error(failure.message)),
      (characters) => emit(CharacterListState.loaded(
        characters: characters,
        currentPage: 1,
        hasReachedMax: characters.isEmpty,
        isFetchingNextPage: false,
      )),
    );
  }

  void _onCharacterUpdated(
    CharacterUpdated event,
    Emitter<CharacterListState> emit,
  ) {
    state.mapOrNull(
      loaded: (currentState) {
        final updatedList = currentState.characters.map((c) {
          return c.id == event.character.id ? event.character : c;
        }).toList();
        emit(currentState.copyWith(characters: updatedList));
      },
    );
  }
}


