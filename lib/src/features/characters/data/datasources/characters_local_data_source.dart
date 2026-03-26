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

  /// Retrieves a local edit of a character by its id.
  TaskEither<Failure, Option<CharacterModel>> getLocalEdit(int id);
}

class CharactersLocalDataSourceImpl implements CharactersLocalDataSource {
  final Box apiCacheBox;
  final Box<CharacterModel> localEditsBox;

  CharactersLocalDataSourceImpl({
    required this.apiCacheBox,
    required this.localEditsBox,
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
}
