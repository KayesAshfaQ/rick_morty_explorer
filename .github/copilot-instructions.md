# Project Guidelines

## Code Style
- **Naming Conventions**: 
  - File/Folder names: `snake_case` (e.g., `home_page.dart`)
  - Class/Enum names: `PascalCase` (e.g., `HomePage`)
  - Variables/Methods: `camelCase` (e.g., `fetchData()`)
- **Imports**: Use relative imports for files within the same feature folder. Use absolute (package) imports for core or cross-feature files.
- **Strict Null Safety**: Avoid force-unwrapping (`!`) unless absolutely certain. Revolve around the standard `flutter_lints` rules to maintain consistent styling.

## Architecture
This application strictly follows **Clean Architecture**. Each new feature belongs in its own directory under `lib/features/<feature_name>/` divided into layers:
- **Domain Layer** (`lib/features/.../domain/`): Pure business logic. Contains Entities (no Flutter dependencies), Repositories (interfaces), and Use Cases.
- **Data Layer** (`lib/features/.../data/`): Contains Models (DTOs with `fromJson`/`toJson`), Data Sources (`ApiClient` for remote, `Hive` for local), and concrete Repository Implementations. All data methods should employ functional return types like `TaskEither<Failure, ...>`.
- **Presentation Layer** (`lib/features/.../presentation/`): Features UI (Pages/Widgets) and State Management (events/states). The UI must never contain business logic.
- **Core** (`lib/core/`): App-wide components like network interceptors, constants, theming, routing logic, and `get_it` dependency injection setup.

**State Management & DI**: Primary tool is `flutter_bloc`. Use `freezed` or `equatable` for defining Event/State classes. Provide BLoCs using `BlocProvider` and inject services using `get_it`. Cubit is an acceptable alternative for simple local state that does not need heavy event-driven architecture.

**BLoC Access Patterns**:
- **Use `context.read<T>()`** for BLoCs provided at app-level in `main.dart` (e.g., `CharacterListBloc`, `FavoritesBloc`). These are registered in `MultiBlocProvider` and available to all descendants.
- **Use `di.sl<T>()`** (service locator) for feature-specific BLoCs created on-demand in dialogs, modals, or nested routes. Use this pattern when the widget has a different `BuildContext` scope that doesn't inherit the parent's providers (e.g., `showModalBottomSheet`, `showDialog`, named routes). This avoids `ProviderNotFoundException` errors.
- **Example**: In `showEditCharacterDialog`, use `di.sl<EditCharacterBloc>()` because the bottom sheet builder receives a new context that isn't in the app-level provider tree.

## Build and Test
- **Build/Generators**: The project uses code generation (`freezed`, `json_serializable`, `hive_generator`). Run generator commands actively when adding or modifying models/events/states:
  ```sh
  dart run build_runner build --delete-conflicting-outputs
  ```
- **Tests**:
  Run tests using appropriate flutter commands:
  ```sh
  flutter test
  ```
  Ensure new features include unit tests for Use Cases, BLoCs, and Repositories, and widget tests for key Presentation visuals.

## Conventions
- **Architectural Scaffolding**: Always separate logic from UI widgets.
- **Functional Error Handling (fpdart)**: Use a pure functional programming approach (`fpdart`'s `TaskEither`) across all repository, data access, and network layers.
  - Return `TaskEither<Failure, T>` (or `Either<Failure, T>`) for methods that can fail, completely eliminating manual exceptions.
  - All errors and exceptions must be caught locally via functions like `TaskEither.tryCatch` and mapped to domain-specific `Failure` subclasses (e.g., `ServerFailure`, `CacheFailure`). Do not use traditional `try/catch` followed by `throw`/`rethrow`.
- **Networking**: Use the custom `ApiClient` wrapper for remote requests. This client inherently returns `TaskEither<Failure, Response>`. 
  - All API URLs must be stored functionally in `ApiConstants` (e.g., `lib/src/core/constants/api_constants.dart`). **Do not use hardcoded URL strings.**
- **Local Storage**: Use `Hive` for persistence (caching responses & storing local data edits). Methods interacting with Hive should also wrap operations using `TaskEither<Failure, T>`.
- **Project Specific Requirements**:
  - **Data Merging Strategy**: Maintain base data (read-only from API) and override data (user edits). Merge them seamlessly at runtime before presenting. 
  - **Offline Support**: Cache API responses (`Hive`) and gracefully fallback to cached data when offline.
  - **State Handling**: Extensively handle Loading, Error, and Empty states in UI.
  - **Read-Only API**: Do not introduce POST/PUT/PATCH methods for Rick & Morty API. All edits are local.
  - **UX Expectations**: Provide paginated generic lists with infinite scrolling, robust error reporting, and empty visual indicators.
  - **Avoid Over-engineering**: Keep solutions focused on correctness, clarity, and fulfilling requirements efficiently.
- **External Dependencies**: If external dependencies are required to achieve a feature goal, propose them formally rather than implicitly adding them to `pubspec.yaml` right away.
- **Refactoring**: Verify current architectures before initiating major refactors.
