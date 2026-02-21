import 'package:flutter/material.dart';
import '../../data/repositories/character_repository.dart';

class ThemeProvider with ChangeNotifier {
  final CharacterRepository _repository;
  bool _isDarkMode = false;

  ThemeProvider({required CharacterRepository repository})
      : _repository = repository {
    _isDarkMode = _repository.getThemeMode();
  }

  bool get isDarkMode => _isDarkMode;
  
  ThemeMode get themeMode => _isDarkMode ? ThemeMode.dark : ThemeMode.light;

  Future<void> toggleTheme() async {
    _isDarkMode = !_isDarkMode;
    await _repository.setThemeMode(_isDarkMode);
    notifyListeners();
  }

  Future<void> setTheme(bool isDark) async {
    if (_isDarkMode == isDark) return;
    _isDarkMode = isDark;
    await _repository.setThemeMode(_isDarkMode);
    notifyListeners();
  }
}
