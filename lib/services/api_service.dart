import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/movie.dart';

class ApiService {
  final String apiKey = "e41e42bf";

  Future<List<Movie>> fetchMovies() async {
    final url =
        "http://www.omdbapi.com/?apikey=$apiKey&s=Super";

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);

      if (data['Response'] == "True") {
        List movies = data['Search'];
        return movies.map((e) => Movie.fromJson(e)).toList();
      } else {
        return [];
      }
    } else {
      throw Exception("API Error");
    }
  }

  Future<List<Movie>> searchMovies(String query) async {
    final url =
        "http://www.omdbapi.com/?apikey=$apiKey&s=$query";

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);

      if (data['Response'] == "True") {
        List movies = data['Search'];
        return movies.map((e) => Movie.fromJson(e)).toList();
      } else {
        return [];
      }
    } else {
      throw Exception("Search Error");
    }
  }
}