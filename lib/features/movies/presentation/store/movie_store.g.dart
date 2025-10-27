// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'movie_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$MovieStore on _MovieStore, Store {
  late final _$moviesAtom = Atom(name: '_MovieStore.movies', context: context);

  @override
  ObservableList<Movie> get movies {
    _$moviesAtom.reportRead();
    return super.movies;
  }

  @override
  set movies(ObservableList<Movie> value) {
    _$moviesAtom.reportWrite(value, super.movies, () {
      super.movies = value;
    });
  }

  late final _$isLoadingAtom =
      Atom(name: '_MovieStore.isLoading', context: context);

  @override
  bool get isLoading {
    _$isLoadingAtom.reportRead();
    return super.isLoading;
  }

  @override
  set isLoading(bool value) {
    _$isLoadingAtom.reportWrite(value, super.isLoading, () {
      super.isLoading = value;
    });
  }

  late final _$errorMessageAtom =
      Atom(name: '_MovieStore.errorMessage', context: context);

  @override
  String get errorMessage {
    _$errorMessageAtom.reportRead();
    return super.errorMessage;
  }

  @override
  set errorMessage(String value) {
    _$errorMessageAtom.reportWrite(value, super.errorMessage, () {
      super.errorMessage = value;
    });
  }

  late final _$searchQueryAtom =
      Atom(name: '_MovieStore.searchQuery', context: context);

  @override
  String get searchQuery {
    _$searchQueryAtom.reportRead();
    return super.searchQuery;
  }

  @override
  set searchQuery(String value) {
    _$searchQueryAtom.reportWrite(value, super.searchQuery, () {
      super.searchQuery = value;
    });
  }

  late final _$selectedMovieAtom =
      Atom(name: '_MovieStore.selectedMovie', context: context);

  @override
  MovieDetail? get selectedMovie {
    _$selectedMovieAtom.reportRead();
    return super.selectedMovie;
  }

  @override
  set selectedMovie(MovieDetail? value) {
    _$selectedMovieAtom.reportWrite(value, super.selectedMovie, () {
      super.selectedMovie = value;
    });
  }

  late final _$isDetailLoadingAtom =
      Atom(name: '_MovieStore.isDetailLoading', context: context);

  @override
  bool get isDetailLoading {
    _$isDetailLoadingAtom.reportRead();
    return super.isDetailLoading;
  }

  @override
  set isDetailLoading(bool value) {
    _$isDetailLoadingAtom.reportWrite(value, super.isDetailLoading, () {
      super.isDetailLoading = value;
    });
  }

  late final _$detailErrorMessageAtom =
      Atom(name: '_MovieStore.detailErrorMessage', context: context);

  @override
  String get detailErrorMessage {
    _$detailErrorMessageAtom.reportRead();
    return super.detailErrorMessage;
  }

  @override
  set detailErrorMessage(String value) {
    _$detailErrorMessageAtom.reportWrite(value, super.detailErrorMessage, () {
      super.detailErrorMessage = value;
    });
  }

  late final _$searchMoviesAsyncAction =
      AsyncAction('_MovieStore.searchMovies', context: context);

  @override
  Future<void> searchMovies(String query) {
    return _$searchMoviesAsyncAction.run(() => super.searchMovies(query));
  }

  late final _$fetchMovieDetailAsyncAction =
      AsyncAction('_MovieStore.fetchMovieDetail', context: context);

  @override
  Future<void> fetchMovieDetail(String imdbID) {
    return _$fetchMovieDetailAsyncAction
        .run(() => super.fetchMovieDetail(imdbID));
  }

  late final _$_MovieStoreActionController =
      ActionController(name: '_MovieStore', context: context);

  @override
  void setSearchQuery(String value) {
    final _$actionInfo = _$_MovieStoreActionController.startAction(
        name: '_MovieStore.setSearchQuery');
    try {
      return super.setSearchQuery(value);
    } finally {
      _$_MovieStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
movies: ${movies},
isLoading: ${isLoading},
errorMessage: ${errorMessage},
searchQuery: ${searchQuery},
selectedMovie: ${selectedMovie},
isDetailLoading: ${isDetailLoading},
detailErrorMessage: ${detailErrorMessage}
    ''';
  }
}
