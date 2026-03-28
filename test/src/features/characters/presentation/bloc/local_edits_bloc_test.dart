import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:rick_morty_explorer/src/core/error/failure.dart';
import 'package:rick_morty_explorer/src/features/characters/domain/entities/character.dart';
import 'package:rick_morty_explorer/src/features/characters/domain/usecases/get_local_edits.dart';
import 'package:rick_morty_explorer/src/features/characters/domain/usecases/reset_all_local_edits.dart';
import 'package:rick_morty_explorer/src/features/characters/domain/usecases/reset_local_edit.dart';
import 'package:rick_morty_explorer/src/features/characters/presentation/bloc/local_edits/local_edits_bloc.dart';
import 'package:rick_morty_explorer/src/features/characters/presentation/bloc/local_edits/local_edits_event.dart';
import 'package:rick_morty_explorer/src/features/characters/presentation/bloc/local_edits/local_edits_state.dart';

class MockGetLocalEdits extends Mock implements GetLocalEdits {}
class MockResetLocalEdit extends Mock implements ResetLocalEdit {}
class MockResetAllLocalEdits extends Mock implements ResetAllLocalEdits {}

void main() {
  late LocalEditsBloc bloc;
  late MockGetLocalEdits mockGetLocalEdits;
  late MockResetLocalEdit mockResetLocalEdit;
  late MockResetAllLocalEdits mockResetAllLocalEdits;

  setUp(() {
    mockGetLocalEdits = MockGetLocalEdits();
    mockResetLocalEdit = MockResetLocalEdit();
    mockResetAllLocalEdits = MockResetAllLocalEdits();

    bloc = LocalEditsBloc(
      getLocalEdits: mockGetLocalEdits,
      resetLocalEdit: mockResetLocalEdit,
      resetAllLocalEdits: mockResetAllLocalEdits,
    );
  });

  const tCharacter = Character(
    id: 1,
    name: 'Rick Sanchez',
    status: 'Alive',
    species: 'Human',
    type: '',
    gender: 'Male',
    originName: 'Earth',
    locationName: 'Earth',
    image: 'image_url',
  );

  group('load', () {
    test('emits [loading, loaded] when data is gotten successfully', () async {
      when(() => mockGetLocalEdits()).thenAnswer((_) => TaskEither.right([tCharacter]));

      final expected = [
        const LocalEditsState.loading(),
        const LocalEditsState.loaded([tCharacter]),
      ];

      expectLater(bloc.stream, emitsInOrder(expected));
      bloc.add(const LocalEditsEvent.load());
    });

    test('emits [loading, error] when getting data fails', () async {
      when(() => mockGetLocalEdits())
          .thenAnswer((_) => TaskEither.left(const CacheFailure('Cache Error')));

      final expected = [
        const LocalEditsState.loading(),
        const LocalEditsState.error('Cache Error'),
      ];

      expectLater(bloc.stream, emitsInOrder(expected));
      bloc.add(const LocalEditsEvent.load());
    });
  });

  group('resetOne', () {
    test('calls resetLocalEdit and reloads on success', () async {
      when(() => mockResetLocalEdit(1)).thenAnswer((_) => TaskEither.right(unit));
      when(() => mockGetLocalEdits()).thenAnswer((_) => TaskEither.right([]));

      final expected = [
        const LocalEditsState.loading(),
        const LocalEditsState.loaded([]),
      ];

      expectLater(bloc.stream, emitsInOrder(expected));
      bloc.add(const LocalEditsEvent.resetOne(1));
    });

    test('emits error when resetLocalEdit fails', () async {
      when(() => mockResetLocalEdit(1))
          .thenAnswer((_) => TaskEither.left(const CacheFailure('Delete Error')));

      final expected = [
        const LocalEditsState.error('Delete Error'),
      ];

      expectLater(bloc.stream, emitsInOrder(expected));
      bloc.add(const LocalEditsEvent.resetOne(1));
    });
  });

  group('resetAll', () {
    test('calls resetAllLocalEdits and reloads on success', () async {
      when(() => mockResetAllLocalEdits()).thenAnswer((_) => TaskEither.right(unit));
      when(() => mockGetLocalEdits()).thenAnswer((_) => TaskEither.right([]));

      final expected = [
        const LocalEditsState.loading(),
        const LocalEditsState.loaded([]),
      ];

      expectLater(bloc.stream, emitsInOrder(expected));
      bloc.add(const LocalEditsEvent.resetAll());
    });

    test('emits error when resetAllLocalEdits fails', () async {
      when(() => mockResetAllLocalEdits())
          .thenAnswer((_) => TaskEither.left(const CacheFailure('Clear Error')));

      final expected = [
        const LocalEditsState.error('Clear Error'),
      ];

      expectLater(bloc.stream, emitsInOrder(expected));
      bloc.add(const LocalEditsEvent.resetAll());
    });
  });
}
