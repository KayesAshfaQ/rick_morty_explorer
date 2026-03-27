import 'package:fpdart/fpdart.dart';
import '../../../../core/error/failure.dart';
import '../repositories/character_repository.dart';

class ResetLocalEdit {
  final CharacterRepository repository;

  ResetLocalEdit(this.repository);

  TaskEither<Failure, Unit> call(int id) {
    return repository.resetLocalEdit(id);
  }
}
