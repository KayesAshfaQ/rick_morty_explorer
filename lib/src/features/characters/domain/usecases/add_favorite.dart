import 'package:fpdart/fpdart.dart';
import '../../../../core/error/failure.dart';
import '../repositories/character_repository.dart';

class AddFavorite {
  final CharacterRepository repository;

  AddFavorite(this.repository);

  TaskEither<Failure, Unit> call(int id) {
    return repository.addFavorite(id);
  }
}
