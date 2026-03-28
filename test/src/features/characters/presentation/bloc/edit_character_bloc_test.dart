import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:rick_morty_explorer/src/core/error/failure.dart';
import 'package:rick_morty_explorer/src/features/characters/domain/entities/character.dart';
import 'package:rick_morty_explorer/src/features/characters/domain/usecases/edit_character.dart';
import 'package:rick_morty_explorer/src/features/characters/presentation/bloc/edit_character/edit_character_bloc.dart';
import 'package:rick_morty_explorer/src/features/characters/presentation/bloc/edit_character/edit_character_event.dart';
import 'package:rick_morty_explorer/src/features/characters/presentation/bloc/edit_character/edit_character_state.dart';

class MockEditCharacter extends Mock implements EditCharacter {}

void main() {
  late EditCharacterBloc bloc;
  late MockEditCharacter mockEditCharacter;

  const tCharacter = Character(
    id: 1,
    name: 'Edited Rick',
    status: 'Alive',
    species: 'Human',
    type: '',
    gender: 'Male',
    originName: 'Earth C-137',
    locationName: 'Earth C-137',
    image: 'image_url',
  );

  setUp(() {
    mockEditCharacter = MockEditCharacter();
    bloc = EditCharacterBloc(editCharacter: mockEditCharacter);
  });

  tearDown(() => bloc.close());

  test('initial state is initial', () {
    expect(bloc.state, const EditCharacterState.initial());
  });

  group('EditCharacterSubmitted', () {
    test('emits [saving, success] when EditCharacter succeeds', () async {
      when(() => mockEditCharacter(tCharacter))
          .thenReturn(TaskEither.right(unit));

      final expected = [
        const EditCharacterState.saving(),
        const EditCharacterState.success(tCharacter),
      ];

      expectLater(bloc.stream, emitsInOrder(expected));

      bloc.add(const EditCharacterEvent.submitted(tCharacter));
    });

    test('emits [saving, error] when EditCharacter fails', () async {
      when(() => mockEditCharacter(tCharacter)).thenReturn(
        TaskEither.left(const CacheFailure('Write error')),
      );

      final expected = [
        const EditCharacterState.saving(),
        const EditCharacterState.error('Write error'),
      ];

      expectLater(bloc.stream, emitsInOrder(expected));

      bloc.add(const EditCharacterEvent.submitted(tCharacter));
    });
  });
}
