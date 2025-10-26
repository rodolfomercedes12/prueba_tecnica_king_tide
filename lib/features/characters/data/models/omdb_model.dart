import '../../domain/entities/omdb_info.dart';

class OmdbModel extends OmdbInfo {
  OmdbModel({
    required super.title,
    required super.year,
    required super.poster,
    required super.plot,
  });

  factory OmdbModel.fromJson(Map<String, dynamic> json) {
    return OmdbModel(
      title: json['Title'] ?? '',
      year: json['Year'] ?? '',
      poster: json['Poster'] ?? '',
      plot: json['Plot'] ?? '',
    );
  }
}
