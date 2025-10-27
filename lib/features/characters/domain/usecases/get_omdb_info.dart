import '../../../../core/usecase/usecase.dart';
import '../entities/omdb_info.dart';
import '../repositories/character_repository.dart';

class GetOmdbInfo implements UseCase<OmdbInfo, String> {
  final CharacterRepository repository;
  GetOmdbInfo(this.repository);

  @override
  Future<OmdbInfo> call(String title) async {
    return await repository.getOmdbInfo(title);
  }
}
