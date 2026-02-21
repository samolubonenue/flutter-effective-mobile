# Rick and Morty Characters App

Мобильное приложение на Flutter, которое загружает список персонажей мультсериала "Рик и Морти" с публичного API. Приложение позволяет добавлять персонажей в избранное и обеспечивает оффлайн-доступ к данным.

## Функциональность

### Главный экран (Список персонажей)
- Отображение списка персонажей в виде карточек
- Карточка содержит: изображение, имя, статус (с цветовым индикатором), вид, локацию
- Кнопка-звездочка для добавления в избранное (с анимацией)
- Пагинация при скролле (бесконечная прокрутка)
- Pull-to-refresh для обновления данных

### Экран "Избранное"
- Список избранных персонажей
- Сортировка по имени, статусу или виду
- Удаление персонажа из избранного

### Дополнительные возможности
- Кеширование данных для оффлайн-режима
- Поддержка светлой и темной темы с переключателем
- Анимации при добавлении/удалении из избранного

## Технологии

- **State Management**: Provider
- **HTTP Client**: Dio
- **Local Database**: Hive
- **Image Caching**: cached_network_image

## Архитектура

```
lib/
├── main.dart                    # Точка входа
├── app.dart                     # MaterialApp
├── core/
│   ├── constants/
│   │   └── api_constants.dart   # API константы
│   └── theme/
│       └── app_theme.dart       # Темы приложения
├── data/
│   ├── datasources/
│   │   ├── local/
│   │   │   └── character_local_datasource.dart
│   │   └── remote/
│   │       └── character_remote_datasource.dart
│   ├── models/
│   │   └── character_model.dart
│   └── repositories/
│       └── character_repository.dart
└── presentation/
    ├── providers/
    │   ├── characters_provider.dart
    │   ├── favorites_provider.dart
    │   └── theme_provider.dart
    ├── screens/
    │   ├── characters_screen.dart
    │   └── favorites_screen.dart
    ├── widgets/
    │   └── character_card.dart
    └── home_screen.dart
```

## Требования

- Flutter SDK: ^3.11.0
- Dart SDK: ^3.11.0

## Зависимости

```yaml
dependencies:
  provider: ^6.1.2
  dio: ^5.4.0
  hive: ^2.2.3
  hive_flutter: ^1.1.0
  cached_network_image: ^3.3.1
```

## Установка и запуск

1. Клонируйте репозиторий:
```bash
git clone <repository-url>
cd rick_and_morty_app
```

2. Установите зависимости:
```bash
flutter pub get
```

3. Запустите приложение:
```bash
flutter run
```

### Запуск на разных платформах

```bash
# iOS (требуется macOS)
flutter run -d ios

# Android
flutter run -d android

# Web
flutter run -d chrome

# macOS
flutter run -d macos
```

## API

Приложение использует [Rick and Morty API](https://rickandmortyapi.com/documentation/) для получения данных о персонажах.

## Скриншоты

Приложение поддерживает светлую и темную тему. Переключение осуществляется нажатием на иконку в AppBar.

## Автор

Тестовое задание Flutter
