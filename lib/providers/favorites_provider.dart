import 'package:flutter/foundation.dart';
import '../models/quote.dart';
import '../services/favorites_service.dart';

class FavoritesProvider with ChangeNotifier {
  final FavoritesService _favoritesService = FavoritesService();

  List<Quote> _favorites = [];
  bool _isLoading = false;

  List<Quote> get favorites => _favorites;
  bool get isLoading => _isLoading;
  int get favoritesCount => _favorites.length;

  FavoritesProvider() {
    loadFavorites();
  }

  Future<void> loadFavorites() async {
    _isLoading = true;
    notifyListeners();

    try {
      _favorites = await _favoritesService.getFavorites();
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> removeFavorite(Quote quote) async {
    await _favoritesService.removeFavorite(quote);
    await loadFavorites();
  }

  Future<void> addFavorite(Quote quote) async {
    await _favoritesService.addFavorite(quote);
    await loadFavorites();
  }

  Future<bool> isFavorite(Quote quote) async {
    return await _favoritesService.isFavorite(quote);
  }
}
