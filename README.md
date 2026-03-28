# Rick and Morty Explorer

A Flutter application that explores characters from the Rick and Morty API with offline support, favorites, and local character edits.

## Overview

This project was built to demonstrate:

- API integration with pagination
- Clean Architecture with feature-first structure
- BLoC state management
- Local persistence and offline fallback
- Functional error handling with `fpdart`

Core objective source: [`docs/task.md`](docs/task.md).

## Feature Highlights

- Infinite-scroll character grid from `https://rickandmortyapi.com/api/character`
- Character detail page with image, metadata, and status badge
- Add/remove favorites with local persistence
- Local edit support (no API write-back) for character fields
- Runtime merge of API data and local edits
- Offline fallback to cached API pages
- Search over loaded characters using fuzzy matching
- Loading, empty, and error states across tabs

## Tech Stack

- Flutter (Material 3)
- Dart SDK `^3.11.1`
- State management: `flutter_bloc`
- Dependency injection: `get_it`
- Networking: `dio` via custom `ApiClient`
- Local persistence: `hive` + `hive_flutter`
- Functional error handling: `fpdart` (`TaskEither`)
- Serialization/codegen: `freezed`, `json_serializable`, `hive_generator`, `build_runner`
- UI helpers: `cached_network_image`, `shimmer`, `fuzzy_bolt`

Dependency source: [`pubspec.yaml`](pubspec.yaml).

## Architecture

The app follows a Clean Architecture flow:

`Presentation -> Domain <- Data`

Shared/core modules are in `lib/src/core`.

### Project Structure

```text
lib/
	main.dart
	src/
		core/
			constants/
			di/
			error/
			network/
			storage/
		features/
			characters/
				data/
				domain/
				presentation/
```

Conventions source: [`docs/project_structure_conventions.md`](docs/project_structure_conventions.md).

### State Management Choice (and Why)

This project uses `flutter_bloc` because it:

- Enforces clear event -> state transitions for async pagination/edit/favorite flows
- Keeps business logic out of UI widgets
- Works well with immutable state (`freezed`) and DI (`get_it`)

App-level BLoCs are provided in [`lib/main.dart`](lib/main.dart) through `MultiBlocProvider`.

### Storage Approach

Hive is used for three local data concerns:

- `api_cache_box`: cached API pages for offline fallback
- `favorites_box`: persisted favorite IDs
- `local_edits_box`: local character overrides

Registration/opening source: [`lib/src/core/di/injection_container.dart`](lib/src/core/di/injection_container.dart).

### Data Merge Strategy

The repository combines remote/base data with local override data before returning entities to presentation.

High-level behavior:

1. Try API and cache result.
2. If API fails, use cached data.
3. Merge each character with local edit (if present).

Implementation source: [`lib/src/features/characters/data/repositories/character_repository_impl.dart`](lib/src/features/characters/data/repositories/character_repository_impl.dart).

### Offline Behavior

When network calls fail, the app falls back to cached character pages. Favorites and local edits remain fully available because they are locally stored in Hive.

## Screens

- Characters: paginated grid, pull-to-refresh, search
- Favorites: persisted favorite characters
- My Edits: list of locally edited characters with reset options
- Character Detail: rich detail view with edit and favorite actions

Main shell and tabs source: [`lib/main.dart`](lib/main.dart).

## Getting Started

### Prerequisites

- Flutter SDK (latest stable recommended)
- Dart SDK compatible with `^3.11.1`
- Android Studio / Xcode / VS Code (any Flutter-capable setup)

### Installation

```bash
git clone <your-repo-url>
cd rick_morty_explorer
flutter pub get
```

### Generate Code

Run after changing `freezed`, `json_serializable`, or Hive model classes:

```bash
dart run build_runner build --delete-conflicting-outputs
```

### Run the App

```bash
flutter run
```

## Development Commands

```bash
# Static analysis
flutter analyze

# Run tests
flutter test

# Build artifacts
flutter build apk
flutter build ios
flutter build web
```

## Testing

Current tests focus on BLoC behavior in `characters` presentation logic.

Existing test files:

- [`test/src/features/characters/presentation/bloc/character_list/character_list_bloc_test.dart`](test/src/features/characters/presentation/bloc/character_list/character_list_bloc_test.dart)
- [`test/src/features/characters/presentation/bloc/favorites_bloc_test.dart`](test/src/features/characters/presentation/bloc/favorites_bloc_test.dart)
- [`test/src/features/characters/presentation/bloc/local_edits_bloc_test.dart`](test/src/features/characters/presentation/bloc/local_edits_bloc_test.dart)
- [`test/src/features/characters/presentation/bloc/edit_character_bloc_test.dart`](test/src/features/characters/presentation/bloc/edit_character_bloc_test.dart)

Run all tests:

```bash
flutter test
```

## Error Handling Strategy

The project uses functional error handling with `TaskEither<Failure, T>` rather than throwing exceptions through layers. Failures are mapped and propagated explicitly.

Reference: [`docs/functional_programming_doc.md`](docs/functional_programming_doc.md).

## Key Decisions

- Read-only public API; all user edits are local only
- Avoid over-engineering; focus on correctness and clear architecture boundaries
- Keep UI responsive with skeleton loading and non-blocking pagination

## Known Limitations

- Search currently operates on the in-memory loaded list, not the full remote dataset
- No server-side synchronization for favorites or edits (intentionally local)
- Test coverage currently emphasizes presentation/BLoC layer more than domain/data layers
- No CI pipeline configuration is included in this repository yet

## Suggested Next Improvements

- Add filter controls (status/species) and combined search + filter UX
- Expand domain/data unit tests and add widget/integration tests
- Add CI workflow for analyze, test, and code generation validation
- Add explicit architecture diagram image in `docs/`

## Contribution Notes

When adding features:

- Keep Clean Architecture boundaries strict
- Use snake_case for files/folders, PascalCase for classes, camelCase for methods/variables
- Keep API endpoints centralized in core constants
- Prefer `TaskEither` return types in data/repository layers

Project-specific guidance:

- [`docs/project_structure_conventions.md`](docs/project_structure_conventions.md)
- [`docs/functional_programming_doc.md`](docs/functional_programming_doc.md)
- [`.github/copilot-instructions.md`](.github/copilot-instructions.md)

## Demo Video

Assignment deliverables include a short walkthrough video. Add your link here:

- YouTube: `<add-video-url>`
