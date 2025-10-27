import '../../../../core/usecase/usecase.dart';
import '../entities/character.dart';
import '../repositories/character_repository.dart';


class GetCharacters implements UseCase<List<Character>, NoParams> {
final CharacterRepository repository;
GetCharacters(this.repository);


@override
Future<List<Character>> call(NoParams params) async {
return await repository.getCharacters();
}
}