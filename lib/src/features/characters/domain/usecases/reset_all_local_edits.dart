import 'package:fpdart/fpdart.dart';
import '../../../../core/error/failure.dart';
import '../repositories/character_repository.dart';

class ResetAllLocalEdits {
  final CharacterRepository repository;

  ResetAllLocalEdits(this.repository);

  TaskEither<Failure, Unit> call() {
    return repository.resetAllLocalEdits();
  }
}
