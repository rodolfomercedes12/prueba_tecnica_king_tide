import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/character.dart';
import '../../domain/repositories/character_repository.dart';
import '../datasources/futurama_remote_data_source.dart';


class CharacterRepositoryImpl implements CharacterRepository {
  final FuturamaRemoteDataSource futuramaSource;


  CharacterRepositoryImpl({
    required this.futuramaSource,
  });

  @override
  Future<List<Character>> getCharacters() async {
    try {
      return await futuramaSource.getCharacters();
    } on ServerException {
      throw ServerFailure();
    }
  }

}
