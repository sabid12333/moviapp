import 'package:flutter/material.dart';
import '../data/movie_model.dart';

class FavoriteProvider extends ChangeNotifier {
  final List<Movie> _favoriteMovies = [];

  List<Movie> get favoriteMovies => _favoriteMovies;

  // মুভি ফেভারিটে যোগ বা বাদ দেওয়ার লজিক
  void toggleFavorite(Movie movie) {
    if (_favoriteMovies.contains(movie)) {
      _favoriteMovies.remove(movie);
    } else {
      _favoriteMovies.add(movie);
    }
    notifyListeners(); // এটি UI কে আপডেট করতে বলবে
  }

  // মুভিটি কি ফেভারিট লিস্টে আছে?
  bool isFavorite(Movie movie) {
    return _favoriteMovies.contains(movie);
  }
}