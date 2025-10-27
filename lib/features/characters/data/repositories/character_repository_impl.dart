import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/character.dart';
import '../../domain/entities/omdb_info.dart';
import '../../domain/repositories/character_repository.dart';
import '../datasources/futurama_remote_data_source.dart';
import '../datasources/omdb_remote_data_source.dart';

class CharacterRepositoryImpl implements CharacterRepository {
  final FuturamaRemoteDataSource futuramaSource;
  final OmdbRemoteDataSource omdbSource;

  CharacterRepositoryImpl({
    required this.futuramaSource,
    required this.omdbSource,
  });

  @override
  Future<List<Character>> getCharacters() async {
    try {
      return await futuramaSource.getCharacters();
    } on ServerException {
      throw ServerFailure();
    }
  }

  @override
  Future<OmdbInfo> getOmdbInfo(String title) async {
    try {
      return await omdbSource.getOmdbInfo(title);
    } on ServerException {
      throw ServerFailure();
    }
  }
}
