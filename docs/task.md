# Assignment: Rick and Morty Character Explorer

# (Flutter)

## 1. Objective

Build a Flutter application that consumes the Rick and Morty API and demonstrates:

- API integration
- Local data persistence
- State management
- Offline-first behavior
- Basic UX decisions

## 2. Core Requirements

## 2.1 Character List

- Fetch characters from: https://rickandmortyapi.com/api/character
- Display a paginated list:
    - Image
    - Name
    - Species
    - Status
- Implement **infinite scroll pagination**

## 2.2 Character Details

- Show full details:
    - Name
    - Status
    - Species
    - Type
    - Gender
    - Origin (name)
    - Location (name)
    - Image

## 2.3 Favorites

- Users can:
    - Add/remove characters to favorites
    - Provide a **Favorites screen**
    - Favorites must persist locally


### 2.4 Local Editing (Key Requirement)

Users should be able to edit character details **locally**.

#### Editable fields:

- Name
- Status
- Species
- Type
- Gender
- Origin name
- Location name

#### Behavior:

- Edits are stored locally (no API write-back)
- Edited values must override API data:
    - In list view
    - In detail view
- Changes must persist after app restart

### 2.5 Offline Support

- Cache API responses locally
- App should:
    - Show cached data when offline
    - Still display:
       - Favorites
       - Edited data

## 3. Data Handling Requirements

You must:

- Store API response locally
- Store:
    - Favorites
    - Local edits (overrides)

### Expected approach (high-level)

- Maintain:
    - **Base data** (API response)
    - **Override data** (user edits)
- Merge them at runtime:


## 4. Technical Constraints

### Required

- Flutter (latest stable)
- Clean project structure
- Proper state management (any of the following):
- Provider
- Riverpod
- Bloc/Cubit
- Equivalent

### Local storage (choose one)

- Hive
- SQLite (sqflite)
- Drift
- SharedPreferences (only if justified)

## 5. UX Expectations

- Loading states (initial + pagination)
- Error handling (API failure)
- Empty states (e.g., no favorites)
- Basic but clean UI

## 6. Optional (Bonus)

- Search characters
- Filter (status/species)
- “Reset to API data” for edited character
- Unit/widget tests

## 7. Evaluation Criteria

### Code Quality

- Folder structure


- Separation of concerns
- Readability

### State Management

- Consistency
- Proper handling of async data

### Data Handling

- Correct merge of:
- API data
- Local edits
- Proper persistence

### UX Handling

- Loading / error states
- Smooth pagination

### Completeness

- All required features implemented
- Works offline (with cached data)

## 8. Deliverables

- Git repository
- README including:
- Setup instructions
- State management choice (with brief reasoning)
- Storage approach explanation
- Known limitations (if any)
- A short youtube video explaining the whole app.

## 9. Expectation

- AI tools are allowed
- Copy-paste solutions without understanding will be penalized

## 10. Important Notes

- The API is **read-only** → no **POST/PUT/PATCH**
- All edits must be handled locally


- Do not over-engineer; focus on correctness and clarity

## Some inspiration of the app’s screen


