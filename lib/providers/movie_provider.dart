import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/movie.dart';
import '../services/api_service.dart';

class MovieProvider with ChangeNotifier {
  List<Movie> movies = [];
  List<Movie> filtered = [];
  bool isLoading = false;

  Future<void> getMovies() async {
    isLoading = true;
    notifyListeners();

    try {
      movies = await ApiService().fetchMovies();
      filtered = movies;

      final prefs = await SharedPreferences.getInstance();
      prefs.setString(
        'cache',
        jsonEncode(movies.map((e) => e.toJson()).toList()),
      );
    } catch (e) {
      final prefs = await SharedPreferences.getInstance();
      String? cache = prefs.getString('cache');

      if (cache != null) {
        List data = jsonDecode(cache);
        movies = data.map((e) => Movie.fromJson(e)).toList();
        filtered = movies;
      }
    }

    isLoading = false;
    notifyListeners();
  }

  Future<void> search(String query) async {
    isLoading = true;
    notifyListeners();

    filtered = await ApiService().searchMovies(query);

    isLoading = false;
    notifyListeners();
  }
}