import '../../domain/entities/movie.dart';

class MovieModel extends Movie {
  MovieModel(
      {required super.title,
      required super.year,
      required super.poster,
      required super.imdbID,
      required super.type,
      required super.rating});

  factory MovieModel.fromJson(Map<String, dynamic> json) {
    return MovieModel(
      title: json['Title'] ?? 'Unknown',
      year: json['Year'] ?? 'Unknown',
      poster: json['Poster'] ?? '',
      imdbID: json['imdbID'] ?? '',
      type: json['Type'] ?? '',
      rating: double.tryParse(json['imdbRating']?.toString() ?? '') ?? 5.0,
    );
  }
}

class MovieDetailModel extends MovieDetail {
  MovieDetailModel(
      {required super.title,
      required super.year,
      required super.poster,
      required super.genre,
      required super.director,
      required super.actors,
      required super.plot,
      required super.imdbID,
      required super.runtime,
      required super.type,
      required super.rating});

  factory MovieDetailModel.fromJson(Map<String, dynamic> json) {
    return MovieDetailModel(
      title: json['Title'] ?? 'Unknown',
      year: json['Year'] ?? 'Unknown',
      poster: json['Poster'] ?? '',
      type: json['Type'] ?? '',
      genre: json['Genre'] ?? 'Unknown',
      director: json['Director'] ?? 'Unknown',
      actors: json['Actors'] ?? 'Unknown',
      plot: json['Plot'] ?? 'No plot available',
      imdbID: json['imdbID'] ?? '',
      runtime: json['Runtime'] ?? 'Unknown',
      rating: double.tryParse(json['imdbRating']?.toString() ?? '') ?? 5.0,
    );
  }
}
