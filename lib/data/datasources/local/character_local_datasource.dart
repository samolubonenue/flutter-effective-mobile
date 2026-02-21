import 'package:hive/hive.dart';
import '../../models/character_model.dart';

class CharacterLocalDataSource {
  static const String _charactersBoxName = 'characters';
  static const String _favoritesBoxName = 'favorites';
  static const String _settingsBoxName = 'settings';

  Box<Character>? _charactersBox;
  Box<int>? _favoritesBox;
  Box<dynamic>? _settingsBox;

  Future<void> init() async {
    _charactersBox = await Hive.openBox<Character>(_charactersBoxName);
    _favoritesBox = await Hive.openBox<int>(_favoritesBoxName);
    _settingsBox = await Hive.openBox(_settingsBoxName);
  }

  Future<void> cacheCharacters(List<Character> characters) async {
    final box = _charactersBox;
    if (box == null) return;
    
    for (final character in characters) {
      await box.put(character.id, character);
    }
  }

  List<Character> getCachedCharacters() {
    return _charactersBox?.values.toList() ?? [];
  }

  Future<void> clearCache() async {
    await _charactersBox?.clear();
  }

  Future<void> addToFavorites(int characterId) async {
    await _favoritesBox?.put(characterId, characterId);
  }

  Future<void> removeFromFavorites(int characterId) async {
    await _favoritesBox?.delete(characterId);
  }

  Set<int> getFavoriteIds() {
    return _favoritesBox?.values.toSet() ?? {};
  }

  bool isFavorite(int characterId) {
    return _favoritesBox?.containsKey(characterId) ?? false;
  }

  Future<void> setThemeMode(bool isDark) async {
    await _settingsBox?.put('isDarkMode', isDark);
  }

  bool getThemeMode() {
    return _settingsBox?.get('isDarkMode', defaultValue: false) ?? false;
  }
}
