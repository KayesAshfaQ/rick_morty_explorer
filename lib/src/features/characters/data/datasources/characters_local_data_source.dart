import 'dart:convert';
import 'package:fpdart/fpdart.dart';
import 'package:hive/hive.dart';
import '../../../../core/error/failure.dart';
import '../models/character_model.dart';

abstract class CharactersLocalDataSource {
  /// Gets the cached version of characters for a specific page.
  TaskEither<Failure, List<CharacterModel>> getCachedCharacters(int page);

  /// Caches characters for a specific page.
  TaskEither<Failure, Unit> cacheCharacters(
    int page,
    List<CharacterModel> charactersToCache,
  );

  /// Retrieves a single character by its id, merging local edits if they exist.
  TaskEither<Failure, CharacterModel> getCharacter(int id);

  /// Retrieves a local edit of a character by its id.
  TaskEither<Failure, Option<CharacterModel>> getLocalEdit(int id);

  /// Retrieves all favorited characters.
  TaskEither<Failure, List<CharacterModel>> getFavorites();

  /// Adds a character to favorites.
  TaskEither<Failure, Unit> addFavorite(int id);

  /// Removes a character from favorites.
  TaskEither<Failure, Unit> removeFavorite(int id);

  /// Checks if a character is favorited.
  TaskEither<Failure, bool> isFavorite(int id);

  /// Saves a locally edited character.
  TaskEither<Failure, Unit> saveLocalEdit(CharacterModel character);

  /// Retrieves all locally edited characters.
  TaskEither<Failure, List<CharacterModel>> getAllLocalEdits();

  /// Deletes a local edit.
  TaskEither<Failure, Unit> deleteLocalEdit(int id);

  /// Deletes all local edits.
  TaskEither<Failure, Unit> deleteAllLocalEdits();
}

class CharactersLocalDataSourceImpl implements CharactersLocalDataSource {
  final Box apiCacheBox;
  final Box<CharacterModel> localEditsBox;
  final Box<int> favoritesBox;

  CharactersLocalDataSourceImpl({
    required this.apiCacheBox,
    required this.localEditsBox,
    required this.favoritesBox,
  });

  @override
  TaskEither<Failure, List<CharacterModel>> getCachedCharacters(int page) {
    return TaskEither.tryCatch(() async {
      final cachedData = apiCacheBox.get('character_page_$page');
      if (cachedData != null) {
        if (cachedData is List) {
          return cachedData.cast<CharacterModel>();
        } else if (cachedData is String) {
          final List decodedJson = json.decode(cachedData);
          return decodedJson
              .map<CharacterModel>(
                (json) =>
                    CharacterModel.fromJson(Map<String, dynamic>.from(json)),
              )
              .toList();
        }
      }
      throw Exception('No cached data found for page $page');
    }, (error, stackTrace) => CacheFailure('Failed to fetch cache: $error'));
  }

  @override
  TaskEither<Failure, Unit> cacheCharacters(
    int page,
    List<CharacterModel> charactersToCache,
  ) {
    return TaskEither.tryCatch(() async {
      await apiCacheBox.put('character_page_$page', charactersToCache);
      return unit;
    }, (error, stackTrace) => CacheFailure('Failed to cache data: $error'));
  }

  @override
  TaskEither<Failure, Option<CharacterModel>> getLocalEdit(int id) {
    return TaskEither.tryCatch(
      () async {
        final model = localEditsBox.get(id);
        return optionOf(model);
      },
      (error, stackTrace) => CacheFailure('Failed to fetch local edit: $error'),
    );
  }

  @override
  TaskEither<Failure, List<CharacterModel>> getFavorites() {
    return TaskEither.tryCatch(() async {
      final favoriteIds = favoritesBox.values.toList();
      final List<CharacterModel> results = [];

      for (final id in favoriteIds) {
        // Check local edits first
        final localEdit = localEditsBox.get(id);
        if (localEdit != null) {
          results.add(localEdit);
          continue;
        }
        // Search api cache pages
        CharacterModel? found;
        for (final key in apiCacheBox.keys) {
          final data = apiCacheBox.get(key);
          if (data is List) {
            for (final item in data) {
              if (item is CharacterModel && item.id == id) {
                found = item;
                break;
              }
            }
          }
          if (found != null) break;
        }
        if (found != null) results.add(found);
      }

      return results;
    }, (error, stackTrace) => CacheFailure('Failed to get favorites: $error'));
  }

  @override
  TaskEither<Failure, Unit> addFavorite(int id) {
    return TaskEither.tryCatch(() async {
      await favoritesBox.put(id, id);
      return unit;
    }, (error, stackTrace) => CacheFailure('Failed to add favorite: $error'));
  }

  @override
  TaskEither<Failure, Unit> removeFavorite(int id) {
    return TaskEither.tryCatch(() async {
      await favoritesBox.delete(id);
      return unit;
    }, (error, stackTrace) => CacheFailure('Failed to remove favorite: $error'));
  }

  @override
  TaskEither<Failure, bool> isFavorite(int id) {
    return TaskEither.tryCatch(
      () async => favoritesBox.containsKey(id),
      (error, stackTrace) => CacheFailure('Failed to check favorite: $error'),
    );
  }

  @override
  TaskEither<Failure, Unit> saveLocalEdit(CharacterModel character) {
    return TaskEither.tryCatch(() async {
      await localEditsBox.put(character.id, character);
      return unit;
    }, (error, stackTrace) => CacheFailure('Failed to save local edit: $error'));
  }

  @override
  TaskEither<Failure, List<CharacterModel>> getAllLocalEdits() {
    return TaskEither.tryCatch(
      () async => localEditsBox.values.toList(),
      (error, stackTrace) => CacheFailure('Failed to get local edits: $error'),
    );
  }

  @override
  TaskEither<Failure, Unit> deleteLocalEdit(int id) {
    return TaskEither.tryCatch(() async {
      await localEditsBox.delete(id);
      return unit;
    }, (error, stackTrace) => CacheFailure('Failed to delete local edit: $error'));
  }

  @override
  TaskEither<Failure, Unit> deleteAllLocalEdits() {
    return TaskEither.tryCatch(() async {
      await localEditsBox.clear();
      return unit;
    }, (error, stackTrace) => CacheFailure('Failed to clear local edits: $error'));
  }

  @override
  TaskEither<Failure, CharacterModel> getCharacter(int id) {
    return TaskEither.tryCatch(() async {
      // 1. Check local edits first
      final localEdit = localEditsBox.get(id);
      if (localEdit != null) {
        return localEdit;
      }

      // 2. Search API cache boxes for the character
      CharacterModel? found;
      for (final key in apiCacheBox.keys) {
        final data = apiCacheBox.get(key);
        if (data is List) {
          for (final item in data) {
            if (item is CharacterModel && item.id == id) {
              found = item;
              break;
            }
          }
        }
        if (found != null) break;
      }

      if (found != null) {
        return found;
      }

      throw Exception('Character with ID $id not found in local cache');
    }, (error, stackTrace) => CacheFailure('Failed to get character: $error'));
  }
}
