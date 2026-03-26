import 'package:fpdart/fpdart.dart';
import '../../../../core/error/failure.dart';
import '../entities/character.dart';

abstract class CharacterRepository {
  /// Fetches paginated characters from the API.
  TaskEither<Failure, List<Character>> getCharacters(int page);

  /// Retrieves the list of favorite characters.
  TaskEither<Failure, List<Character>> getFavorites();

  /// Adds a character to the favorites list.
  TaskEither<Failure, Unit> addFavorite(int id);

  /// Removes a character from the favorites list.
  TaskEither<Failure, Unit> removeFavorite(int id);

  /// Checks whether a character is marked as a favorite.
  TaskEither<Failure, bool> isFavorite(int id);

  /// Saves local edits made to a character.
  TaskEither<Failure, Unit> editCharacter(Character character);
}
