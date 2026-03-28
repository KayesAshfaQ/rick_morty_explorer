# Project Structure Conventions

This document defines the target project layout and naming rules for a BLoC + Clean Architecture Flutter codebase.

## Layer Dependency Rule

Presentation -> Domain <- Data
Core can be imported by all layers.

- `domain` must not import Flutter, data sources, or DI.
- `data` must not import presentation.
- `presentation` must not import data.

## Feature-First Layout

All new work should live under:

- `lib/src/features/<feature_name>/domain`
- `lib/src/features/<feature_name>/data`
- `lib/src/features/<feature_name>/presentation`

## BLoC Folder Rule

Every BLoC must use this structure:

- `presentation/bloc/<bloc_name>/<bloc_name>_bloc.dart`
- `presentation/bloc/<bloc_name>/<bloc_name>_event.dart`
- `presentation/bloc/<bloc_name>/<bloc_name>_state.dart`

Do not place BLoC files directly in `presentation/bloc/`.

## Barrel Export Rule

Expose public APIs with `index.dart` at:

- Feature root (`features/<feature_name>/index.dart`)
- Layer folders where imports become deep/repetitive

## Test Mirroring Rule

Tests should mirror source structure 1:1, for example:

- `lib/src/features/characters/domain/usecases/get_characters.dart`
- `test/src/features/characters/domain/usecases/get_characters_test.dart`

## Migration Status

- `CharacterList` BLoC moved into `presentation/bloc/character_list/`.
- `presentation/bloc/index.dart` added for clean imports.
- `features/characters/index.dart` added for feature-level exports.

Next steps are adding missing domain/data tests and extracting reusable shared presentation widgets.
