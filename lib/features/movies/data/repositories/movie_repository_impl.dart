
import '../../domain/entities/movie.dart';
import '../../domain/repositories/movie_repository.dart';
import '../datasources/movie_remote_datasource.dart';

class MovieRepositoryImpl implements MovieRepository {
  final MovieRemoteDataSource remoteDataSource;

  MovieRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<Movie>> getMovies(String query) {
    return remoteDataSource.getMovies(query);
  }
  
   @override
  Future<MovieDetail> getMovieDetail(String imdbID) {
    return remoteDataSource.getMovieDetail(imdbID);
  }
}
