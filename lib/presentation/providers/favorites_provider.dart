import 'package:flutter/foundation.dart';
import '../../data/models/character_model.dart';
import '../../data/repositories/character_repository.dart';

enum SortOption { name, status, species }

class FavoritesProvider with ChangeNotifier {
  final CharacterRepository _repository;
  
  List<Character> _favorites = [];
  SortOption _sortOption = SortOption.name;

  FavoritesProvider({required CharacterRepository repository})
      : _repository = repository;

  List<Character> get favorites => _favorites;
  SortOption get sortOption => _sortOption;

  void loadFavorites() {
    _favorites = _repository.getFavoriteCharacters();
    _sortFavorites();
    notifyListeners();
  }

  void setSortOption(SortOption option) {
    if (_sortOption == option) return;
    _sortOption = option;
    _sortFavorites();
    notifyListeners();
  }

  void _sortFavorites() {
    switch (_sortOption) {
      case SortOption.name:
        _favorites.sort((a, b) => a.name.compareTo(b.name));
        break;
      case SortOption.status:
        _favorites.sort((a, b) => a.status.compareTo(b.status));
        break;
      case SortOption.species:
        _favorites.sort((a, b) => a.species.compareTo(b.species));
        break;
    }
  }

  Future<void> removeFromFavorites(int characterId) async {
    await _repository.removeFromFavorites(characterId);
    _favorites.removeWhere((c) => c.id == characterId);
    notifyListeners();
  }

  void refresh() {
    loadFavorites();
  }
}
