// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'character_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$CharacterStore on _CharacterStoreBase, Store {
  late final _$charactersAtom =
      Atom(name: '_CharacterStoreBase.characters', context: context);

  @override
  ObservableList<Character> get characters {
    _$charactersAtom.reportRead();
    return super.characters;
  }

  @override
  set characters(ObservableList<Character> value) {
    _$charactersAtom.reportWrite(value, super.characters, () {
      super.characters = value;
    });
  }

  late final _$omdbInfoAtom =
      Atom(name: '_CharacterStoreBase.omdbInfo', context: context);

  @override
  OmdbInfo? get omdbInfo {
    _$omdbInfoAtom.reportRead();
    return super.omdbInfo;
  }

  @override
  set omdbInfo(OmdbInfo? value) {
    _$omdbInfoAtom.reportWrite(value, super.omdbInfo, () {
      super.omdbInfo = value;
    });
  }

  late final _$isLoadingAtom =
      Atom(name: '_CharacterStoreBase.isLoading', context: context);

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
      Atom(name: '_CharacterStoreBase.errorMessage', context: context);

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

  late final _$fetchCharactersAsyncAction =
      AsyncAction('_CharacterStoreBase.fetchCharacters', context: context);

  @override
  Future<void> fetchCharacters() {
    return _$fetchCharactersAsyncAction.run(() => super.fetchCharacters());
  }

  late final _$fetchOmdbAsyncAction =
      AsyncAction('_CharacterStoreBase.fetchOmdb', context: context);

  @override
  Future<void> fetchOmdb(String title) {
    return _$fetchOmdbAsyncAction.run(() => super.fetchOmdb(title));
  }

  @override
  String toString() {
    return '''
characters: ${characters},
omdbInfo: ${omdbInfo},
isLoading: ${isLoading},
errorMessage: ${errorMessage}
    ''';
  }
}
