import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:rick_morty_explorer/src/core/error/failure.dart';
import 'package:rick_morty_explorer/src/features/characters/domain/entities/character.dart';
import 'package:rick_morty_explorer/src/features/characters/domain/usecases/add_favorite.dart';
import 'package:rick_morty_explorer/src/features/characters/domain/usecases/check_if_favorite.dart';
import 'package:rick_morty_explorer/src/features/characters/domain/usecases/get_favorites.dart';
import 'package:rick_morty_explorer/src/features/characters/domain/usecases/remove_favorite.dart';
import 'package:rick_morty_explorer/src/features/characters/presentation/bloc/favorites/favorites_bloc.dart';
import 'package:rick_morty_explorer/src/features/characters/presentation/bloc/favorites/favorites_event.dart';
import 'package:rick_morty_explorer/src/features/characters/presentation/bloc/favorites/favorites_state.dart';

class MockGetFavorites extends Mock implements GetFavorites {}
class MockAddFavorite extends Mock implements AddFavorite {}
class MockRemoveFavorite extends Mock implements RemoveFavorite {}
class MockCheckIfFavorite extends Mock implements CheckIfFavorite {}

void main() {
  late FavoritesBloc bloc;
  late MockGetFavorites mockGetFavorites;
  late MockAddFavorite mockAddFavorite;
  late MockRemoveFavorite mockRemoveFavorite;
  late MockCheckIfFavorite mockCheckIfFavorite;

  setUp(() {
    mockGetFavorites = MockGetFavorites();
    mockAddFavorite = MockAddFavorite();
    mockRemoveFavorite = MockRemoveFavorite();
    mockCheckIfFavorite = MockCheckIfFavorite();

    bloc = FavoritesBloc(
      getFavorites: mockGetFavorites,
      addFavorite: mockAddFavorite,
      removeFavorite: mockRemoveFavorite,
      checkIfFavorite: mockCheckIfFavorite,
    );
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
    image: '',
  );

  group('loadFavorites', () {
    test('emits [loading, loaded] when data is gotten successfully', () async {
      when(() => mockGetFavorites()).thenAnswer((_) => TaskEither.right([tCharacter]));
      
      final expected = [
        const FavoritesState.loading(),
        const FavoritesState.loaded([tCharacter]),
      ];
      
      expectLater(bloc.stream, emitsInOrder(expected));
      bloc.add(const FavoritesEvent.loadFavorites());
    });

    test('emits [loading, error] when getting data fails', () async {
      when(() => mockGetFavorites()).thenAnswer((_) => TaskEither.left(const CacheFailure('Cache Error')));
      
      final expected = [
        const FavoritesState.loading(),
        const FavoritesState.error('Cache Error'),
      ];
      
      expectLater(bloc.stream, emitsInOrder(expected));
      bloc.add(const FavoritesEvent.loadFavorites());
    });
  });

  group('toggleFavorite', () {
    test('removes favorite and reloads when character is already favorite', () async {
      when(() => mockCheckIfFavorite(1)).thenAnswer((_) => TaskEither.right(true));
      when(() => mockRemoveFavorite(1)).thenAnswer((_) => TaskEither.right(unit));
      when(() => mockGetFavorites()).thenAnswer((_) => TaskEither.right([]));
      
      final expected = [
        const FavoritesState.loaded([]),
      ];
      
      expectLater(bloc.stream, emitsInOrder(expected)).then((_) {
        verify(() => mockCheckIfFavorite(1)).called(1);
        verify(() => mockRemoveFavorite(1)).called(1);
        verify(() => mockGetFavorites()).called(1);
        verifyNever(() => mockAddFavorite(1));
      });
      
      bloc.add(const FavoritesEvent.toggleFavorite(1));
    });

    test('adds favorite and reloads when character is not favorite', () async {
      when(() => mockCheckIfFavorite(1)).thenAnswer((_) => TaskEither.right(false));
      when(() => mockAddFavorite(1)).thenAnswer((_) => TaskEither.right(unit));
      when(() => mockGetFavorites()).thenAnswer((_) => TaskEither.right([tCharacter]));
      
      final expected = [
        const FavoritesState.loaded([tCharacter]),
      ];
      
      expectLater(bloc.stream, emitsInOrder(expected)).then((_) {
        verify(() => mockCheckIfFavorite(1)).called(1);
        verify(() => mockAddFavorite(1)).called(1);
        verify(() => mockGetFavorites()).called(1);
        verifyNever(() => mockRemoveFavorite(1));
      });
      
      bloc.add(const FavoritesEvent.toggleFavorite(1));
    });
  });
}
