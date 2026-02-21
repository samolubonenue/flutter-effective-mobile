import '../datasources/local/character_local_datasource.dart';
import '../datasources/remote/character_remote_datasource.dart';
import '../models/character_model.dart';

class CharacterRepository {
  final CharacterRemoteDataSource _remoteDataSource;
  final CharacterLocalDataSource _localDataSource;

  CharacterRepository({
    CharacterRemoteDataSource? remoteDataSource,
    CharacterLocalDataSource? localDataSource,
  })  : _remoteDataSource = remoteDataSource ?? CharacterRemoteDataSource(),
        _localDataSource = localDataSource ?? CharacterLocalDataSource();

  CharacterLocalDataSource get localDataSource => _localDataSource;

  Future<void> init() async {
    await _localDataSource.init();
  }

  Future<CharactersResponse> getCharacters({
    int page = 1,
    bool forceRefresh = false,
  }) async {
    try {
      final response = await _remoteDataSource.getCharacters(page: page);
      await _localDataSource.cacheCharacters(response.characters);
      return response;
    } on NetworkException {
      if (page == 1) {
        final cachedCharacters = _localDataSource.getCachedCharacters();
        if (cachedCharacters.isNotEmpty) {
          return CharactersResponse(
            characters: cachedCharacters,
            totalPages: 1,
            nextPage: null,
          );
        }
      }
      rethrow;
    }
  }

  Future<void> addToFavorites(int characterId) async {
    await _localDataSource.addToFavorites(characterId);
  }

  Future<void> removeFromFavorites(int characterId) async {
    await _localDataSource.removeFromFavorites(characterId);
  }

  Set<int> getFavoriteIds() {
    return _localDataSource.getFavoriteIds();
  }

  bool isFavorite(int characterId) {
    return _localDataSource.isFavorite(characterId);
  }

  List<Character> getFavoriteCharacters() {
    final favoriteIds = _localDataSource.getFavoriteIds();
    final allCharacters = _localDataSource.getCachedCharacters();
    return allCharacters.where((c) => favoriteIds.contains(c.id)).toList();
  }

  Future<void> setThemeMode(bool isDark) async {
    await _localDataSource.setThemeMode(isDark);
  }

  bool getThemeMode() {
    return _localDataSource.getThemeMode();
  }
}
