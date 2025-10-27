import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../../../core/error/exceptions.dart';
import '../models/omdb_model.dart';

abstract class OmdbRemoteDataSource {
  Future<OmdbModel> getOmdbInfo(String title);
}

class OmdbRemoteDataSourceImpl implements OmdbRemoteDataSource {
  final http.Client client;
  final String apiKey;

  OmdbRemoteDataSourceImpl(this.client, this.apiKey);

  @override
  Future<OmdbModel> getOmdbInfo(String title) async {
    final uri = Uri.parse(
        'https://www.omdbapi.com/?apikey=$apiKey&t=${Uri.encodeComponent(title)}&plot=short');
    final response = await client.get(uri);
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      if (data['Response'] == 'True') {
        return OmdbModel.fromJson(data);
      } else {
        throw ServerException();
      }
    } else {
      throw ServerException();
    }
  }
}
