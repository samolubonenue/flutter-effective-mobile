import 'package:flutter/foundation.dart';
import '../../data/models/character_model.dart';
import '../../data/repositories/character_repository.dart';
import '../../data/datasources/remote/character_remote_datasource.dart';

enum LoadingState { initial, loading, loaded, error }

class CharactersProvider with ChangeNotifier {
  final CharacterRepository _repository;
  
  List<Character> _characters = [];
  LoadingState _state = LoadingState.initial;
  String? _errorMessage;
  int _currentPage = 1;
  int? _nextPage;
  bool _hasMore = true;

  CharactersProvider({CharacterRepository? repository})
      : _repository = repository ?? CharacterRepository();

  List<Character> get characters => _characters;
  LoadingState get state => _state;
  String? get errorMessage => _errorMessage;
  bool get hasMore => _hasMore;
  bool get isLoading => _state == LoadingState.loading;
  CharacterRepository get repository => _repository;

  Future<void> init() async {
    await _repository.init();
  }

  Future<void> loadCharacters({bool refresh = false}) async {
    if (_state == LoadingState.loading) return;
    
    if (refresh) {
      _currentPage = 1;
      _characters = [];
      _hasMore = true;
    }

    _state = LoadingState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await _repository.getCharacters(page: _currentPage);
      _characters = response.characters;
      _nextPage = response.nextPage;
      _hasMore = response.nextPage != null;
      _state = LoadingState.loaded;
    } on NetworkException catch (e) {
      _errorMessage = e.message;
      _state = _characters.isEmpty ? LoadingState.error : LoadingState.loaded;
    } catch (e) {
      _errorMessage = 'An unexpected error occurred';
      _state = _characters.isEmpty ? LoadingState.error : LoadingState.loaded;
    }

    notifyListeners();
  }

  Future<void> loadMore() async {
    if (_state == LoadingState.loading || !_hasMore || _nextPage == null) return;

    _state = LoadingState.loading;
    notifyListeners();

    try {
      final response = await _repository.getCharacters(page: _nextPage!);
      _characters.addAll(response.characters);
      _currentPage = _nextPage!;
      _nextPage = response.nextPage;
      _hasMore = response.nextPage != null;
      _state = LoadingState.loaded;
    } on NetworkException catch (e) {
      _errorMessage = e.message;
      _state = LoadingState.loaded;
    } catch (e) {
      _errorMessage = 'Failed to load more characters';
      _state = LoadingState.loaded;
    }

    notifyListeners();
  }

  Set<int> getFavoriteIds() {
    return _repository.getFavoriteIds();
  }

  bool isFavorite(int characterId) {
    return _repository.isFavorite(characterId);
  }

  Future<void> toggleFavorite(int characterId) async {
    if (_repository.isFavorite(characterId)) {
      await _repository.removeFromFavorites(characterId);
    } else {
      await _repository.addToFavorites(characterId);
    }
    notifyListeners();
  }

  void refresh() {
    notifyListeners();
  }
}
