import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;

import 'features/characters/data/datasources/futurama_remote_data_source.dart';
import 'features/characters/data/datasources/omdb_remote_data_source.dart';
import 'features/characters/data/repositories/character_repository_impl.dart';
import 'features/characters/domain/repositories/character_repository.dart';
import 'features/characters/domain/usecases/get_characters.dart';
import 'features/characters/domain/usecases/get_omdb_info.dart';
import 'features/characters/presentation/store/character_store.dart';


final sl = GetIt.instance;

Future<void> initDependencies() async {
  sl.registerLazySingleton(() => http.Client());

  sl.registerLazySingleton<FuturamaRemoteDataSource>(
    () => FuturamaRemoteDataSourceImpl(sl()),
  );

  const String omdbApiKey = 'f5de627a';

  sl.registerLazySingleton<OmdbRemoteDataSource>(
    () => OmdbRemoteDataSourceImpl(sl(), omdbApiKey),
  );

  sl.registerLazySingleton<CharacterRepository>(
    () => CharacterRepositoryImpl(
      futuramaSource: sl(),
      omdbSource: sl(),
    ),
  );

  sl.registerLazySingleton(() => GetCharacters(sl()));
  sl.registerLazySingleton(() => GetOmdbInfo(sl()));

  sl.registerFactory(() => CharacterStore(sl(), sl()));

}
