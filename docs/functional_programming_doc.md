# Functional Error Handling with `fpdart`: A Guide for Junior Developers

In this project, we strictly use functional programming (via the `fpdart` package) to manage state, handle side effects, and replace traditional `try/catch` exception throwing. By preventing functions from silently throwing exceptions, we make our code's behavior predictable, safer, and much easier to test.

Below is a breakdown of how the `fpdart` package is utilized across the three main architectural layers: **Domain**, **Data**, and **Presentation**.

## 1. Domain Layer: Contracts and Use Cases
The Domain Layer is the core business logic of the app. It does not know *how* data is fetched, only *what* is expected. We represent asynchronous calls that might fail using `TaskEither<Failure, T>`.

### Key Concept: `TaskEither`
A `TaskEither<L, R>` represents an asynchronous operation (`Task`) that will eventually resolve to either an Error (`L`, mostly a subclass of `Failure`) or a Success (`R`, representing a domain entity).

**Usage in Repository Interfaces & Use Cases:**
Functions in our use cases implicitly declare that they will never throw an exception. Unhandled errors are fully eliminated.
```dart
abstract class CharacterRepository {
  // Good: It's crystal clear this returns a List of Characters or a Failure.
  TaskEither<Failure, List<Character>> getCharacters(int page);
}

class GetCharacters {
  // UseCases match the exact contract of the Repositories
  TaskEither<Failure, List<Character>> call(int page) {
    return repository.getCharacters(page);
  }
}
```

## 2. Data Layer: Data Sources and Implementation
The Data Layer is where side effects happen (HTTP calls via Dio, local caching via Hive). Since external libraries naturally throw exceptions, this is where we *tame* those exceptions into predictable `Failure` objects using `fpdart`.

### Wrapping Side Effects: `TaskEither.tryCatch`
To convert exception-throwing Dart code into predictable FP streams, we wrap API accesses and Database boxes utilizing `TaskEither.tryCatch()`.

```dart
  TaskEither<Failure, Response> get(String path) {
    return TaskEither.tryCatch(
      () => _dio.get(path), // The dangerous block that might throw an exception
      (error, stackTrace) => ServerFailure('API Error: $error'), // The mapper to our L (Failure)
    );
  }
```

### Transforming Streams: `.map()` and `.flatMap()`
When we need to transform the data on the right (Success) side, or chain multiple asynchronous steps that each return a `TaskEither`, we map them.
*   **`map()`**: Modifies the output of a successful task (e.g., converting a Model to a Domain Entity).
*   **`flatMap()`**: Chains another `TaskEither` sequentially (e.g., fetching from the API *then* caching it). If any step fails, the remainder of the chain is skipped.

```dart
TaskEither<Failure, List<Character>> _fetchFromApiAndCache(int page) {
  // flatMap is used because getCharacters and cacheCharacters both return a TaskEither!
  return remoteDataSource.getCharacters(page: page).flatMap((response) {
    final characters = response.results;
    // map is used here to transform Models to Domain Entities
    return localDataSource.cacheCharacters(page, characters).map((_) {
      return characters.map((model) => model.toDomain()).toList(); 
    });
  });
}
```

### Implementing Fallbacks: `.alt()`
Allows us to attempt a primary action, and if it yields a `Left` (Failure), gracefully fallback to another `TaskEither`.
```dart
@override
TaskEither<Failure, List<Character>> getCharacters(int page) {
  return _fetchFromApiAndCache(page)
      .alt(() => _fetchFromCache(page)) // If API fails, seamlessly fallback to Hive Cache!
}
```

### Dealing with Nulls: `Option`
To effectively rule out `null` exceptions, we use `Option<T>` (which acts as a wrapper that is either `Some(value)` or `None()`).
```dart
// optionModel could be None (no local overrides found) or Some (data exists).
optionModel.match(
  () => character, 
  (localEditModel) => localEditModel.toDomain(), 
);
```

## 3. Presentation Layer: State Management 
The Presentation layer (Blocs) executes the Use Cases and translates the functional returned objects (`Either`) into UI states (`Loading`, `Loaded`, `Error`). 

### Execution and `fold` Pattern
To unwrap the `TaskEither` returned from the Use Cases, you first `run()` it to resolve the Future to an `Either`, and then you use the `fold()` function.

*   `run()`: Awaits the execution of the `TaskEither` and yields `Either<Failure, SuccessData>`.
*   `fold()`: Forces you to handle **both** outcomes (Failure and Success) synchronously.

```dart
Future<void> _onFetchInitialCharacters(event, emit) async {
  // 1. Alert the UI to display loaders
  emit(const CharacterListState.loading());
  
  // 2. Invoke the TaskEither by awaiting `.run()`
  final result = await getCharacters(1).run(); // returns Either<Failure, List<Character>>
  
  // 3. Unpack the Left and the Right safely using fold
  result.fold(
    (failure) => emit(CharacterListState.error(failure.message)), // Code path for Left
    (characters) => emit(CharacterListState.loaded(               // Code path for Right
      characters: characters,
      currentPage: 1,
    )),
  );
}
```
