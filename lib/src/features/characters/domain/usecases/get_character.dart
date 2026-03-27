import 'package:fpdart/fpdart.dart';
import '../../../../core/error/failure.dart';
import '../entities/character.dart';
import '../repositories/character_repository.dart';

class GetCharacter {
  final CharacterRepository repository;

  GetCharacter(this.repository);

  TaskEither<Failure, Character> call(int id) {
    return repository.getCharacter(id);
  }
}
