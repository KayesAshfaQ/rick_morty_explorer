import 'package:fpdart/fpdart.dart';
import '../../../../core/error/failure.dart';
import '../entities/character.dart';
import '../repositories/character_repository.dart';

class GetLocalEdits {
  final CharacterRepository repository;

  GetLocalEdits(this.repository);

  TaskEither<Failure, List<Character>> call() {
    return repository.getLocalEdits();
  }
}
