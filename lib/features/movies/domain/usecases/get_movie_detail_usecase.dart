import '../entities/movie.dart';
import '../repositories/movie_repository.dart';

class GetMovieDetailUseCase {
  final MovieRepository repository;

  GetMovieDetailUseCase(this.repository);

  Future<MovieDetail> call(String imdbID) {
    return repository.getMovieDetail(imdbID);
  }
}
