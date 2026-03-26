import 'package:fpdart/fpdart.dart';
import '../../../../core/error/failure.dart';
import '../entities/character.dart';

abstract class CharacterRepository {
  /// Fetches paginated characters from the API.
  TaskEither<Failure, List<Character>> getCharacters(int page);
}
