import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';
import 'app.dart';
import 'data/models/character_model.dart';
import 'data/repositories/character_repository.dart';
import 'presentation/providers/characters_provider.dart';
import 'presentation/providers/favorites_provider.dart';
import 'presentation/providers/theme_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  await Hive.initFlutter();
  Hive.registerAdapter(CharacterAdapter());
  
  final repository = CharacterRepository();
  await repository.init();
  
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => CharactersProvider(repository: repository),
        ),
        ChangeNotifierProvider(
          create: (_) => FavoritesProvider(repository: repository),
        ),
        ChangeNotifierProvider(
          create: (_) => ThemeProvider(repository: repository),
        ),
      ],
      child: const RickAndMortyApp(),
    ),
  );
}
