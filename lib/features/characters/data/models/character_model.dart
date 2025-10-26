import '../../domain/entities/character.dart';


class CharacterModel extends Character {
CharacterModel({
required super.name,
required super.species,
required super.gender,
required super.image,
required super.episodes,
});


factory CharacterModel.fromJson(Map<String, dynamic> json) {
// Ajusta campos según el JSON real de sampleapis/futurama
String name;
if (json['name'] is Map) {
final first = json['name']['first'] ?? '';
final last = json['name']['last'] ?? '';
name = ('$first $last').trim();
} else {
name = json['name'] ?? '';
}


return CharacterModel(
name: name,
species: json['species'] ?? json['speciesName'] ?? 'Unknown',
gender: json['gender'] ?? 'Unknown',
image: json['images'] != null ? (json['images']['main'] ?? '') : (json['image'] ?? ''),
episodes: List<String>.from(json['episodes'] ?? []),
);
}
}