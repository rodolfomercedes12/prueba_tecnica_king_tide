import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;

import 'features/characters/data/datasources/futurama_remote_data_source.dart';
import 'features/characters/data/repositories/character_repository_impl.dart';
import 'features/characters/domain/repositories/character_repository.dart';
import 'features/characters/domain/usecases/get_characters.dart';
import 'features/characters/presentation/store/character_store.dart';
import 'features/movies/data/datasources/movie_remote_datasource.dart';
import 'features/movies/data/repositories/movie_repository_impl.dart';
import 'features/movies/domain/repositories/movie_repository.dart';
import 'features/movies/domain/usecases/get_movie_detail_usecase.dart';
import 'features/movies/domain/usecases/get_movies_usecase.dart';
import 'features/movies/presentation/store/movie_store.dart';

final sl = GetIt.instance;

Future<void> initDependencies() async {
  sl.registerLazySingleton(() => http.Client());



  sl.registerLazySingleton<FuturamaRemoteDataSource>(
    () => FuturamaRemoteDataSourceImpl(sl()),
  );

 

  sl.registerLazySingleton<CharacterRepository>(
    () => CharacterRepositoryImpl(
      futuramaSource: sl(),
    ),
  );

  sl.registerLazySingleton(() => GetCharacters(sl()));

  sl.registerFactory(() => CharacterStore(sl(),));



  sl.registerLazySingleton<MovieRemoteDataSource>(
    () => MovieRemoteDataSourceImpl(client: sl()),
  );

  sl.registerLazySingleton<MovieRepository>(
    () => MovieRepositoryImpl(remoteDataSource: sl()),
  );

  sl.registerLazySingleton(() => GetMoviesUseCase(sl()));
  sl.registerLazySingleton(() => GetMovieDetailUseCase(sl()));

  sl.registerLazySingleton(() => MovieStore(sl()));
}
