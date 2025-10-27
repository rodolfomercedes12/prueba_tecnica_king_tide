// lib/features/movies/data/datasources/movie_remote_datasource.dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/movie_model.dart';

abstract class MovieRemoteDataSource {
  Future<List<MovieModel>> getMovies(String query);
  Future<MovieDetailModel> getMovieDetail(String imdbID);
}

class MovieRemoteDataSourceImpl implements MovieRemoteDataSource {
  final http.Client client;
  final String apiKey = 'f5de627a';
  final i = "tt3896198";

  MovieRemoteDataSourceImpl({required this.client});

  @override
  Future<List<MovieModel>> getMovies(String query) async {
    final response = await client.get(
      Uri.parse('http://www.omdbapi.com/?apikey=$apiKey&i=$i&s=$query'),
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
      Uri.parse('https://www.omdbapi.com/?apikey=$apiKey&i=$imdbID&plot=full'),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return MovieDetailModel.fromJson(data);
    } else {
      throw Exception('Error fetching movie detail');
    }
  }
}
