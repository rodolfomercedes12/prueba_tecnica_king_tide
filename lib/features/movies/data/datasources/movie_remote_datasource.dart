import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../../../core/environment.dart';
import '../models/movie_model.dart';

abstract class MovieRemoteDataSource {
  Future<List<MovieModel>> getMovies(String query);
  Future<MovieDetailModel> getMovieDetail(String imdbID);
}

class MovieRemoteDataSourceImpl implements MovieRemoteDataSource {
  final http.Client client;

  MovieRemoteDataSourceImpl({required this.client});

  @override
  Future<List<MovieModel>> getMovies(String query) async {
    final response = await client.get(
      Uri.parse(
        '${Environment.baseUrl}?apikey=${Environment.omdbApiKey}&i=${Environment.defaultMovieId}&s=$query',
      ),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      if (data['Search'] != null) {
        return (data['Search'] as List)
            .map((json) => MovieModel.fromJson(json))
            .toList();
      } else {
        return [];
      }
    } else {
      throw Exception('Error al obtener películas');
    }
  }

  @override
  Future<MovieDetailModel> getMovieDetail(String imdbID) async {
    final response = await client.get(
      Uri.parse(
        '${Environment.baseUrl}?apikey=${Environment.omdbApiKey}&i=$imdbID&plot=full',
      ),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return MovieDetailModel.fromJson(data);
    } else {
      throw Exception('Error fetching movie detail');
    }
  }
}
