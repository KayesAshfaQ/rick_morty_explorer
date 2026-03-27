import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../../features/characters/data/datasources/characters_api_service.dart';
import '../../features/characters/data/datasources/characters_local_data_source.dart';
import '../../features/characters/data/models/character_location_model.dart';
import '../../features/characters/data/models/character_model.dart';
import '../../features/characters/data/repositories/character_repository_impl.dart';
import '../../features/characters/domain/repositories/character_repository.dart';
import '../../features/characters/domain/usecases/add_favorite.dart';
import '../../features/characters/domain/usecases/check_if_favorite.dart';
import '../../features/characters/domain/usecases/get_characters.dart';
import '../../features/characters/domain/usecases/get_character.dart';
import '../../features/characters/domain/usecases/get_favorites.dart';
import '../../features/characters/domain/usecases/edit_character.dart';
import '../../features/characters/domain/usecases/get_local_edits.dart';
import '../../features/characters/domain/usecases/reset_all_local_edits.dart';
import '../../features/characters/domain/usecases/reset_local_edit.dart';
import '../../features/characters/domain/usecases/remove_favorite.dart';
import '../../features/characters/presentation/bloc/character_list_bloc.dart';
import '../../features/characters/presentation/bloc/edit_character/edit_character_bloc.dart';
import '../../features/characters/presentation/bloc/favorites/favorites_bloc.dart';
import '../../features/characters/presentation/bloc/local_edits/local_edits_bloc.dart';
import '../network/api_client.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // Hive Registration
  Hive.registerAdapter(CharacterModelAdapter());
  Hive.registerAdapter(CharacterLocationModelAdapter());

  // Open Boxes
  final localEditsBox = await Hive.openBox<CharacterModel>('local_edits_box');
  final apiCacheBox = await Hive.openBox('api_cache_box');
  final favoritesBox = await Hive.openBox<int>('favorites_box');

  // Bloc
  sl.registerFactory(
    () => CharacterListBloc(getCharacters: sl(), getCharacter: sl()),
  );
  sl.registerFactory(
    () => FavoritesBloc(
      getFavorites: sl(),
      addFavorite: sl(),
      removeFavorite: sl(),
      checkIfFavorite: sl(),
    ),
  );
  sl.registerFactory(
    () => EditCharacterBloc(editCharacter: sl()),
  );
  sl.registerFactory(
    () => LocalEditsBloc(
      getLocalEdits: sl(),
      resetLocalEdit: sl(),
      resetAllLocalEdits: sl(),
    ),
  );

  // Use cases
  sl.registerLazySingleton(() => GetCharacters(sl()));
  sl.registerLazySingleton(() => GetCharacter(sl()));
  sl.registerLazySingleton(() => GetFavorites(sl()));
  sl.registerLazySingleton(() => AddFavorite(sl()));
  sl.registerLazySingleton(() => RemoveFavorite(sl()));
  sl.registerLazySingleton(() => CheckIfFavorite(sl()));
  sl.registerLazySingleton(() => EditCharacter(sl()));
  sl.registerLazySingleton(() => GetLocalEdits(sl()));
  sl.registerLazySingleton(() => ResetLocalEdit(sl()));
  sl.registerLazySingleton(() => ResetAllLocalEdits(sl()));

  // Repository
  sl.registerLazySingleton<CharacterRepository>(
    () => CharacterRepositoryImpl(
      remoteDataSource: sl(),
      localDataSource: sl(),
    ),
  );

  // Data sources
  sl.registerLazySingleton<CharactersLocalDataSource>(
    () => CharactersLocalDataSourceImpl(
      apiCacheBox: apiCacheBox,
      localEditsBox: localEditsBox,
      favoritesBox: favoritesBox,
    ),
  );
  sl.registerLazySingleton<CharactersApiService>(
    () => CharactersApiServiceImpl(apiClient: sl()),
  );

  // Core
  sl.registerLazySingleton(() => Dio());
  sl.registerLazySingleton(() => ApiClient(dio: sl()));
}
