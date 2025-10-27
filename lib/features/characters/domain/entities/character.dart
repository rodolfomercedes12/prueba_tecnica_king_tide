class Character {
  final String name;
  final String species;
  final String gender;
  final String image;
  final List<String> sayings;

  Character({
    required this.name,
    required this.species,
    required this.gender,
    required this.image,
    required this.sayings,
  });

  factory Character.fromJson(Map<String, dynamic> json) {
    return Character(
      name: json['name'] ?? '',
      species: json['species'] ?? '',
      gender: json['gender'] ?? '',
      image: json['image'] ?? '',
      sayings:
          json['sayings'] != null ? List<String>.from(json['sayings']) : [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'species': species,
      'gender': gender,
      'image': image,
      'sayings': sayings,
    };
  }
}
