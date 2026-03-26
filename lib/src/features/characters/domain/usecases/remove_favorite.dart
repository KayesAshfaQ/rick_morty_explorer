import 'package:fpdart/fpdart.dart';
import '../../../../core/error/failure.dart';
import '../repositories/character_repository.dart';

class RemoveFavorite {
  final CharacterRepository repository;

  RemoveFavorite(this.repository);

  TaskEither<Failure, Unit> call(int id) {
    return repository.removeFavorite(id);
  }
}
