import 'dart:async';
import 'package:mobx/mobx.dart';
import '../../../../injection_container.dart';
import '../../domain/entities/movie.dart';
import '../../domain/usecases/get_movie_detail_usecase.dart';
import '../../domain/usecases/get_movies_usecase.dart';

part 'movie_store.g.dart';

class MovieStore = _MovieStore with _$MovieStore;

abstract class _MovieStore with Store {
  final GetMoviesUseCase getMoviesUseCase;

  _MovieStore(this.getMoviesUseCase) {
    reaction<String>(
      (_) => searchQuery,
      (query) {
        _debounceSearch(query);
      },
    );
  }

  Timer? _debounceTimer;

  void _debounceSearch(String query) {
    _debounceTimer?.cancel();
    _debounceTimer = Timer(const Duration(milliseconds: 500), () {
      searchMovies(query);
    });
  }

  @observable
  ObservableList<Movie> movies = ObservableList<Movie>();

  @observable
  bool isLoading = false;

  @observable
  String errorMessage = '';

  @observable
  String searchQuery = '';

  @action
  void setSearchQuery(String value) {
    searchQuery = value;
  }

  @action
  Future<void> searchMovies(String query) async {
    if (query.isEmpty) {
      movies.clear();
      return;
    }

    try {
      isLoading = true;
      errorMessage = '';
      final result = await getMoviesUseCase(query);
      movies
        ..clear()
        ..addAll(result);
    } catch (e) {
      errorMessage = 'Error loading movies: $e';
    } finally {
      isLoading = false;
    }
  }



  @observable
  MovieDetail? selectedMovie;

  @observable
  bool isDetailLoading = false;

  @observable
  String detailErrorMessage = '';

  final GetMovieDetailUseCase getMovieDetailUseCase =
      sl<GetMovieDetailUseCase>();

  @action
  Future<void> fetchMovieDetail(String imdbID) async {
    try {
      isDetailLoading = true;
      detailErrorMessage = '';
      selectedMovie = await getMovieDetailUseCase(imdbID);
    } catch (e) {
      detailErrorMessage = 'Failed to load movie detail: $e';
    } finally {
      isDetailLoading = false;
    }
  }



  Future<MovieDetail> getMovieDetailById(String imdbID) async {
  try {
    return await getMovieDetailUseCase(imdbID);
  } catch (e) {
    throw Exception('Failed to load movie detail: $e');
  }
}

}
