import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/quote.dart';

class FavoritesService {
  static const String _favoritesKey = 'favorite_quotes';

  Future<List<Quote>> getFavorites() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final favoritesJson = prefs.getStringList(_favoritesKey) ?? [];
      
      return favoritesJson
          .map((jsonString) => Quote.fromJson(json.decode(jsonString)))
          .toList();
    } catch (e) {
      return [];
    }
  }

  Future<bool> addFavorite(Quote quote) async {
    try {
      final favorites = await getFavorites();
      
      // Check if already favorited
      if (favorites.any((q) => q.id == quote.id)) {
        return false;
      }

      favorites.add(quote);
      return await _saveFavorites(favorites);
    } catch (e) {
      return false;
    }
  }

  Future<bool> removeFavorite(Quote quote) async {
    try {
      final favorites = await getFavorites();
      favorites.removeWhere((q) => q.id == quote.id);
      return await _saveFavorites(favorites);
    } catch (e) {
      return false;
    }
  }

  Future<bool> isFavorite(Quote quote) async {
    try {
      final favorites = await getFavorites();
      return favorites.any((q) => q.id == quote.id);
    } catch (e) {
      return false;
    }
  }

  Future<bool> _saveFavorites(List<Quote> favorites) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final favoritesJson = favorites
          .map((quote) => json.encode(quote.toJson()))
          .toList();
      return await prefs.setStringList(_favoritesKey, favoritesJson);
    } catch (e) {
      return false;
    }
  }
}
