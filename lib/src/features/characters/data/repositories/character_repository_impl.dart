import 'package:fpdart/fpdart.dart';
import '../../../../core/error/failure.dart';
import '../../domain/entities/character.dart';
import '../../domain/repositories/character_repository.dart';
import '../datasources/characters_api_service.dart';
import '../datasources/characters_local_data_source.dart';
import '../models/character_model.dart';

class CharacterRepositoryImpl implements CharacterRepository {
  final CharactersApiService remoteDataSource;
  final CharactersLocalDataSource localDataSource;

  CharacterRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  TaskEither<Failure, List<Character>> getCharacters(int page) {
    return _fetchFromApiAndCache(page)
        .alt(() => _fetchFromCache(page)) // fallback to cache if API fails
        .flatMap((domainCharacters) => _mergeWithLocalEdits(domainCharacters));
  }

  TaskEither<Failure, List<Character>> _fetchFromApiAndCache(int page) {
    return remoteDataSource.getCharacters(page: page).flatMap((response) {
      final characters = response.results;
      // Using flatMap to run cache update, ignoring error for cache though typically we might want to log it
      return localDataSource.cacheCharacters(page, characters).map((_) {
        return characters.map((model) => model.toDomain()).toList();
      });
    });
  }

  TaskEither<Failure, List<Character>> _fetchFromCache(int page) {
    return localDataSource
        .getCachedCharacters(page)
        .map((models) => models.map((model) => model.toDomain()).toList());
  }

  TaskEither<Failure, List<Character>> _mergeWithLocalEdits(
    List<Character> baseCharacters,
  ) {
    return TaskEither.sequenceList(
      baseCharacters.map((character) {
        return localDataSource.getLocalEdit(character.id).map((optionModel) {
          return optionModel.match(
            () => character,
            (localEditModel) => localEditModel.toDomain(),
          );
        });
      }).toList(),
    );
  }

  @override
  TaskEither<Failure, List<Character>> getFavorites() {
    return localDataSource.getFavorites().map(
      (models) => models.map((model) => model.toDomain()).toList(),
    );
  }

  @override
  TaskEither<Failure, Unit> addFavorite(int id) {
    return localDataSource.addFavorite(id);
  }

  @override
  TaskEither<Failure, Unit> removeFavorite(int id) {
    return localDataSource.removeFavorite(id);
  }

  @override
  TaskEither<Failure, bool> isFavorite(int id) {
    return localDataSource.isFavorite(id);
  }

  @override
  TaskEither<Failure, Unit> editCharacter(Character character) {
    return localDataSource.saveLocalEdit(CharacterModel.fromDomain(character));
  }

  @override
  TaskEither<Failure, List<Character>> getLocalEdits() {
    return localDataSource.getAllLocalEdits().map(
      (models) => models.map((model) => model.toDomain()).toList(),
    );
  }

  @override
  TaskEither<Failure, Unit> resetLocalEdit(int id) {
    return localDataSource.deleteLocalEdit(id);
  }

  @override
  TaskEither<Failure, Unit> resetAllLocalEdits() {
    return localDataSource.deleteAllLocalEdits();
  }

  @override
  TaskEither<Failure, Character> getCharacter(int id) {
    return localDataSource.getCharacter(id).map((model) => model.toDomain());
  }
}
