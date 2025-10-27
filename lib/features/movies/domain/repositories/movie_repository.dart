
import '../entities/movie.dart';

abstract class MovieRepository {
  Future<List<Movie>> getMovies(String query);
  Future<MovieDetail> getMovieDetail(String imdbID);
}
