import 'package:fpdart/fpdart.dart';
import '../../../../core/error/failure.dart';
import '../repositories/character_repository.dart';

class CheckIfFavorite {
  final CharacterRepository repository;

  CheckIfFavorite(this.repository);

  TaskEither<Failure, bool> call(int id) {
    return repository.isFavorite(id);
  }
}
