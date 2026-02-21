import 'package:hive/hive.dart';

part 'character_model.g.dart';

@HiveType(typeId: 0)
class Character extends HiveObject {
  @HiveField(0)
  final int id;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final String status;

  @HiveField(3)
  final String species;

  @HiveField(4)
  final String type;

  @HiveField(5)
  final String gender;

  @HiveField(6)
  final String image;

  @HiveField(7)
  final String locationName;

  @HiveField(8)
  final String originName;

  Character({
    required this.id,
    required this.name,
    required this.status,
    required this.species,
    required this.type,
    required this.gender,
    required this.image,
    required this.locationName,
    required this.originName,
  });

  factory Character.fromJson(Map<String, dynamic> json) {
    return Character(
      id: json['id'] as int,
      name: json['name'] as String,
      status: json['status'] as String,
      species: json['species'] as String,
      type: json['type'] as String? ?? '',
      gender: json['gender'] as String,
      image: json['image'] as String,
      locationName: (json['location'] as Map<String, dynamic>)['name'] as String,
      originName: (json['origin'] as Map<String, dynamic>)['name'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'status': status,
      'species': species,
      'type': type,
      'gender': gender,
      'image': image,
      'location': {'name': locationName},
      'origin': {'name': originName},
    };
  }

  Character copyWith({
    int? id,
    String? name,
    String? status,
    String? species,
    String? type,
    String? gender,
    String? image,
    String? locationName,
    String? originName,
  }) {
    return Character(
      id: id ?? this.id,
      name: name ?? this.name,
      status: status ?? this.status,
      species: species ?? this.species,
      type: type ?? this.type,
      gender: gender ?? this.gender,
      image: image ?? this.image,
      locationName: locationName ?? this.locationName,
      originName: originName ?? this.originName,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Character && runtimeType == other.runtimeType && id == other.id;

  @override
  int get hashCode => id.hashCode;
}

class CharactersResponse {
  final List<Character> characters;
  final int totalPages;
  final int? nextPage;

  CharactersResponse({
    required this.characters,
    required this.totalPages,
    this.nextPage,
  });

  factory CharactersResponse.fromJson(Map<String, dynamic> json) {
    final info = json['info'] as Map<String, dynamic>;
    final results = json['results'] as List<dynamic>;
    
    final nextUrl = info['next'] as String?;
    int? nextPage;
    if (nextUrl != null) {
      final uri = Uri.parse(nextUrl);
      nextPage = int.tryParse(uri.queryParameters['page'] ?? '');
    }

    return CharactersResponse(
      characters: results.map((e) => Character.fromJson(e as Map<String, dynamic>)).toList(),
      totalPages: info['pages'] as int,
      nextPage: nextPage,
    );
  }
}
