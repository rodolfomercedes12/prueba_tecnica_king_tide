import '../entities/character.dart';
import '../entities/omdb_info.dart';


abstract class CharacterRepository {
Future<List<Character>> getCharacters();

}