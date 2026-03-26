import 'package:fpdart/fpdart.dart';
import '../../../../core/error/failure.dart';
import '../entities/character.dart';
import '../repositories/character_repository.dart';

class EditCharacter {
  final CharacterRepository repository;

  EditCharacter(this.repository);

  TaskEither<Failure, Unit> call(Character character) {
    return repository.editCharacter(character);
  }
}
