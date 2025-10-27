import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../../../core/error/exceptions.dart';
import '../models/character_model.dart';

abstract class FuturamaRemoteDataSource {
  Future<List<CharacterModel>> getCharacters();
}

class FuturamaRemoteDataSourceImpl implements FuturamaRemoteDataSource {
  final http.Client client;
  FuturamaRemoteDataSourceImpl(this.client);

  @override
  Future<List<CharacterModel>> getCharacters() async {
    final response = await client
        .get(Uri.parse('https://api.sampleapis.com/futurama/characters'));
    if (response.statusCode == 200) {
      final List decoded = json.decode(response.body);
      return decoded.map((e) => CharacterModel.fromJson(e)).toList();
    } else {
      throw ServerException();
    }
  }
}
