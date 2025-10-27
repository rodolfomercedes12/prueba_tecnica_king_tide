import 'package:mobx/mobx.dart';
import '../../../../core/usecase/usecase.dart';
import '../../domain/entities/character.dart';
import '../../domain/entities/omdb_info.dart';
import '../../domain/usecases/get_characters.dart';


part 'character_store.g.dart';

class CharacterStore = _CharacterStoreBase with _$CharacterStore;

abstract class _CharacterStoreBase with Store {
  final GetCharacters _getCharacters;


  _CharacterStoreBase(this._getCharacters, );

 
  @observable
  ObservableList<Character> characters = ObservableList<Character>();

  @observable
  OmdbInfo? omdbInfo;

  @observable
  bool isLoading = false;

  @observable
  String errorMessage = '';

 
  @action
  Future<void> fetchCharacters() async {
    isLoading = true;
    errorMessage = '';
    try {
      
      final result = await _getCharacters(NoParams());
      characters = ObservableList.of(result);
    } catch (e) {
      errorMessage = 'Failed to load characters: $e';
    } finally {
      isLoading = false;
    }
  }

  
}
