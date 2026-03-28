import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:fpdart/fpdart.dart';
import 'package:rick_morty_explorer/src/core/error/failure.dart';
import 'package:rick_morty_explorer/src/features/characters/domain/entities/character.dart';
import 'package:rick_morty_explorer/src/features/characters/domain/usecases/get_characters.dart';
import 'package:rick_morty_explorer/src/features/characters/domain/usecases/get_character.dart';
import 'package:rick_morty_explorer/src/features/characters/presentation/bloc/character_list/character_list_bloc.dart';
import 'package:rick_morty_explorer/src/features/characters/presentation/bloc/character_list/character_list_event.dart';
import 'package:rick_morty_explorer/src/features/characters/presentation/bloc/character_list/character_list_state.dart';

class MockGetCharacters extends Mock implements GetCharacters {}

class MockGetCharacter extends Mock implements GetCharacter {}

void main() {
  late CharacterListBloc bloc;
  late MockGetCharacters mockGetCharacters;
  late MockGetCharacter mockGetCharacter;

  setUp(() {
    mockGetCharacters = MockGetCharacters();
    mockGetCharacter = MockGetCharacter();
    bloc = CharacterListBloc(
      getCharacters: mockGetCharacters,
      getCharacter: mockGetCharacter,
    );
  });

  tearDown(() {
    bloc.close();
  });

  const tCharacter = Character(
    id: 1,
    name: 'Rick Sanchez',
    status: 'Alive',
    species: 'Human',
    type: '',
    gender: 'Male',
    originName: 'Earth',
    locationName: 'Earth',
    image: 'image_url',
  );

  final tCharacterList = [tCharacter];

  test('initial state should be initial', () {
    expect(bloc.state, const CharacterListState.initial());
  });

  test('emits [loading, loaded] when FetchInitialCharacters is successful', () async {
    when(() => mockGetCharacters(1))
        .thenReturn(TaskEither.right(tCharacterList));

    final expectedStates = [
      const CharacterListState.loading(),
      CharacterListState.loaded(
        characters: tCharacterList,
        currentPage: 1,
        hasReachedMax: false,
        isFetchingNextPage: false,
      ),
    ];

    expectLater(bloc.stream, emitsInOrder(expectedStates));

    bloc.add(const FetchInitialCharacters());
  });

  test('emits [loading, error] when FetchInitialCharacters fails', () async {
    when(() => mockGetCharacters(1))
        .thenReturn(TaskEither.left(const ServerFailure('Server Error')));

    final expectedStates = [
      const CharacterListState.loading(),
      const CharacterListState.error('Server Error'),
    ];

    expectLater(bloc.stream, emitsInOrder(expectedStates));

    bloc.add(const FetchInitialCharacters());
  });

  test('emits state with new characters when FetchNextPage is successful', () async {
    when(() => mockGetCharacters(2))
        .thenReturn(TaskEither.right([tCharacter]));

    // First load some initial data
    when(() => mockGetCharacters(1))
        .thenReturn(TaskEither.right(tCharacterList));
        
    bloc.add(const FetchInitialCharacters());
    await Future.delayed(Duration.zero); // wait for initial fetch to finish

    final expectedStates = [
      CharacterListState.loaded(
        characters: [tCharacter],
        currentPage: 1,
        hasReachedMax: false,
        isFetchingNextPage: true,
      ),
      CharacterListState.loaded(
        characters: [tCharacter, tCharacter],
        currentPage: 2,
        hasReachedMax: false,
        isFetchingNextPage: false,
      ),
    ];

    expectLater(bloc.stream, emitsInOrder(expectedStates));

    bloc.add(const FetchNextPage());
  });

  test('sets hasReachedMax to true when FetchNextPage returns empty list', () async {
    when(() => mockGetCharacters(2))
        .thenReturn(TaskEither.right(const []));

    // First load some initial data
    when(() => mockGetCharacters(1))
        .thenReturn(TaskEither.right(tCharacterList));
        
    bloc.add(const FetchInitialCharacters());
    await Future.delayed(Duration.zero); // wait for initial fetch to finish

    final expectedStates = [
      CharacterListState.loaded(
        characters: [tCharacter],
        currentPage: 1,
        hasReachedMax: false,
        isFetchingNextPage: true,
      ),
      CharacterListState.loaded(
        characters: [tCharacter],
        currentPage: 1,
        hasReachedMax: true,
        isFetchingNextPage: false,
      ),
    ];

    expectLater(bloc.stream, emitsInOrder(expectedStates));

    bloc.add(const FetchNextPage());
  });
}
