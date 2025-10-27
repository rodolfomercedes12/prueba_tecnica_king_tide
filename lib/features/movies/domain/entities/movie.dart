class Movie {
  final String title;
  final String year;
  final String poster;
  final String imdbID;
  final String type;
  final double rating;

  Movie({
    required this.title,
    required this.year,
    required this.poster,
    required this.imdbID,
    required this.type,
    required this.rating
  });
}

class MovieDetail extends Movie {
  final String genre;
  final String director;
  final String actors;
  final String plot;
  final String imdbID;
  final String runtime;
  final double rating;

  MovieDetail({
    required String title,
    required String year,
    required String poster,
    required String type,
    required this.genre,
    required this.director,
    required this.actors,
    required this.plot,
    required this.imdbID,
    required this.runtime,
    required this.rating
  }) : super(title: title, year: year, poster: poster, imdbID: imdbID, type: type, rating: rating );
}
