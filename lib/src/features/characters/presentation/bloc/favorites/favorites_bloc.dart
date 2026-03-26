import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/usecases/add_favorite.dart';
import '../../../domain/usecases/check_if_favorite.dart';
import '../../../domain/usecases/get_favorites.dart';
import '../../../domain/usecases/remove_favorite.dart';
import 'favorites_event.dart';
import 'favorites_state.dart';

class FavoritesBloc extends Bloc<FavoritesEvent, FavoritesState> {
  final GetFavorites _getFavorites;
  final AddFavorite _addFavorite;
  final RemoveFavorite _removeFavorite;
  final CheckIfFavorite _checkIfFavorite;

  FavoritesBloc({
    required GetFavorites getFavorites,
    required AddFavorite addFavorite,
    required RemoveFavorite removeFavorite,
    required CheckIfFavorite checkIfFavorite,
  })  : _getFavorites = getFavorites,
        _addFavorite = addFavorite,
        _removeFavorite = removeFavorite,
        _checkIfFavorite = checkIfFavorite,
        super(const FavoritesState.initial()) {
    on<FavoritesEvent>((event, emit) async {
      await event.map(
        loadFavorites: (_) => _onLoadFavorites(emit),
        toggleFavorite: (e) => _onToggleFavorite(e.id, emit),
      );
    });
  }

  Future<void> _onLoadFavorites(Emitter<FavoritesState> emit) async {
    emit(const FavoritesState.loading());
    final result = await _getFavorites().run();
    result.fold(
      (failure) => emit(FavoritesState.error(failure.message)),
      (favorites) => emit(FavoritesState.loaded(favorites)),
    );
  }

  Future<void> _onToggleFavorite(int id, Emitter<FavoritesState> emit) async {
    // Keep the current favorites if we're in loaded state
    // Wait for the result
    
    // Check if it's already a favorite
    final isFavoriteResult = await _checkIfFavorite(id).run();
    
    await isFavoriteResult.fold(
      (failure) async => emit(FavoritesState.error(failure.message)),
      (isFavorite) async {
        if (isFavorite) {
          final removeResult = await _removeFavorite(id).run();
          removeResult.fold(
            (failure) => emit(FavoritesState.error(failure.message)),
            (_) {},
          );
        } else {
          final addResult = await _addFavorite(id).run();
          addResult.fold(
            (failure) => emit(FavoritesState.error(failure.message)),
            (_) {},
          );
        }
        
        // After toggle, reload favorites.
        // If we want to be more optimistic, we could manipulate the list directly, 
        // but reloading ensures consistency with the local storage.
        if (!state.maybeWhen(error: (_) => true, orElse: () => false)) {
          final getResult = await _getFavorites().run();
          getResult.fold(
            (failure) => emit(FavoritesState.error(failure.message)),
            (favorites) => emit(FavoritesState.loaded(favorites)),
          );
        }
      },
    );
  }
}
