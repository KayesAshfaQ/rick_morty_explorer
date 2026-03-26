import 'package:hive_flutter/hive_flutter.dart';
import '../../features/characters/data/models/character_model.dart';
import '../../features/characters/data/models/character_location_model.dart';

class HiveSetup {
  static const String apiCacheBox = 'api_cache_box';
  static const String localEditsBox = 'local_edits_box';
  static const String favoritesBox = 'favorites_box';

  static Future<void> init() async {
    await Hive.initFlutter();

    // Register Adapters
    Hive.registerAdapter(CharacterModelAdapter());
    Hive.registerAdapter(CharacterLocationModelAdapter());

    // Open Boxes
    await Hive.openBox(apiCacheBox);
    await Hive.openBox<CharacterModel>(localEditsBox);
    await Hive.openBox<int>(favoritesBox);
  }
}
