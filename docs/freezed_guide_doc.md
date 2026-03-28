# Understanding Freezed in Our Project: A Guide for Junior Developers

In this project, we heavily rely on the `freezed` package. Dart is a great language, but by default, it lacks two major features out-of-the-box:
1.  **Robust Immutability**: Automatically generating data classes that can't be mutated.
2.  **Union Types (Sealed Classes)**: The ability to easily define states (like *Loading*, *Loaded*, *Error*) and strictly pattern-match against them without forgetting a state.

`freezed` solves both of these problems via code generation!

Below is a breakdown of how we use `freezed` across different layers of our architecture.

---

## 1. Using Freezed for Data Models (Data Layer)

When dealing with Data Models (the objects that parse JSON from the Rick & Morty API), we want them to be strictly immutable. We also don't want to type out boilerplate methods like `.copyWith()`, `.toString()`, or `operator ==`.

We pair `@freezed` with `json_serializable` to get fully featured and safe DTOs (Data Transfer Objects).

### Let's look at `CharacterModel`
*(Found in `lib/src/features/characters/data/models/character_model.dart`)*

```dart
import 'package:freezed_annotation/freezed_annotation.dart';

// 1. You MUST declare these part files. The generator creates them for you!
part 'character_model.freezed.dart';
part 'character_model.g.dart'; 

// 2. Annotate the class with @freezed
@freezed
class CharacterModel with _$CharacterModel {
  
  // 3. Add a private constructor ONLY if you need custom methods inside this class
  // (We need it here because we have the toDomain() method below).
  const CharacterModel._();

  // 4. Define the factory constructor containing your required fields
  const factory CharacterModel({
    required int id,
    required String name,
    required String status,
    required String species,
  }) = _CharacterModel;

  // 5. Connect the generated JSON serialization logic
  factory CharacterModel.fromJson(Map<String, dynamic> json) =>
      _$CharacterModelFromJson(json);

  // 6. Custom method: Easily map this external model to our pure Domain Entity
  Character toDomain() {
    return Character(id: id, name: name, status: status, species: species);
  }
}
```

### Why is this great?
- **Immutability**: Once `CharacterModel` is created, its fields cannot be changed (no setters). This prevents hidden bugs.
- **Copying**: If you need a modified version, Freezed automatically generated a method so you can do: 
  `final updatedCharacter = character.copyWith(status: 'Dead');`

---

## 2. Using Freezed for BLoC States & Events (Presentation Layer)

State management with BLoC usually involves creating separate classes for every event and every state. `freezed` introduces **Union Types** which allows us to bundle these cleanly into one file and, more importantly, ensures we *never* forget to handle a UI state.

### BLoC States
*(Found in `lib/src/features/characters/presentation/bloc/character_list_state.dart`)*

Notice how we define distinct states for our Character List screen. 

```dart
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/character.dart';

part 'character_list_state.freezed.dart';

@freezed
class CharacterListState with _$CharacterListState {
  // Represents perfectly unique UI configurations
  const factory CharacterListState.initial() = _Initial;
  
  const factory CharacterListState.loading() = _Loading;

  // Notice how 'loaded' has its own unique payload! 
  // You don't have to define a nullable List<Character> on the other states.
  const factory CharacterListState.loaded({
    required List<Character> characters,
    required int currentPage,
    required bool hasReachedMax,
    required bool isFetchingNextPage,
  }) = _Loaded;

  const factory CharacterListState.error(String message) = _Error;
}
```

### BLoC Events
*(Found in `lib/src/features/characters/presentation/bloc/character_list_event.dart`)*

Events define the actions that a user or the system takes. They are perfectly bundled using Freezed factories.

```dart
import 'package:freezed_annotation/freezed_annotation.dart';

part 'character_list_event.freezed.dart';

@freezed
class CharacterListEvent with _$CharacterListEvent {
  // Each factory defines a distinct action that the BLoC can receive.
  const factory CharacterListEvent.fetchInitialCharacters() = FetchInitialCharacters;
  
  const factory CharacterListEvent.fetchNextPage() = FetchNextPage;
  
  // If we wanted to add a search event, we would just add:
  // const factory CharacterListEvent.search(String query) = Search;
}
```

### Why is this great? "Exhaustive Pattern Matching"
Because we defined our states via Freezed Union Types, the Dart compiler forces us to handle **every single outcome** when building UI. 

Instead of messy `if (state is Loading)` statements, you will use generated methods like `.when()` in your widgets:

```dart
// Inside your UI Widget (e.g., CharacterListPage)
state.when(
  initial: () => Container(),
  loading: () => const CircularProgressIndicator(),
  loaded: (characters, page, max, fetching) => ListView.builder(...),
  error: (msg) => Text('Ups! Something broke: $msg'),
);
```

**If you ever add a new state later down the road (like `empty()`), the compiler will throw an error everywhere `.when()` is used until you fix it. This prevents massive UI bugs!**

---

## 📋 Summary Checklist for Juniors
1.  **Remember to generate the code**: Every time you add or update a `@freezed` file, you must run the build runner script in the terminal:
    ```sh
    dart run build_runner build --delete-conflicting-outputs
    ```
2.  **Part directive mismatch**: Ensure `part 'your_file_name.freezed.dart';` matches the exact name of your Dart file.
3.  **Union matching**: Always prefer `.when()` or `.map()` in your UI files to guarantee "exhaustive" UI state coverage.
