import 'package:flutter/foundation.dart';
import '../models/quote.dart';
import '../services/quote_service.dart';
import '../services/favorites_service.dart';
import '../services/daily_quote_service.dart';

class QuoteProvider with ChangeNotifier {
  final QuoteService _quoteService = QuoteService();
  final FavoritesService _favoritesService = FavoritesService();
  final DailyQuoteService _dailyQuoteService = DailyQuoteService();

  Quote? _currentQuote;
  Quote? _dailyQuote;
  bool _isLoading = false;
  bool _isFavorite = false;
  String? _errorMessage;

  Quote? get currentQuote => _currentQuote;
  Quote? get dailyQuote => _dailyQuote;
  bool get isLoading => _isLoading;
  bool get isFavorite => _isFavorite;
  String? get errorMessage => _errorMessage;

  QuoteProvider() {
    loadDailyQuote();
    loadRandomQuote();
  }

  Future<void> loadDailyQuote() async {
    try {
      // Try to get cached daily quote first
      final cachedQuote = await _dailyQuoteService.getCachedDailyQuote();
      if (cachedQuote != null) {
        _dailyQuote = cachedQuote;
        notifyListeners();
        return;
      }

      // Load new daily quote
      _dailyQuote = await _dailyQuoteService.getDailyQuote();
      notifyListeners();
    } catch (e) {
      // If daily quote fails, just load random quote
      _dailyQuote = null;
    }
  }

  Future<void> loadRandomQuote() async {
    _isLoading = true;
    _errorMessage = null;
    // Clear current quote to show loading state
    _currentQuote = null;
    notifyListeners();

    try {
      final quote = await _quoteService.getRandomQuote();
      final isFav = await _favoritesService.isFavorite(quote);

      _currentQuote = quote;
      _isFavorite = isFav;
      _isLoading = false;
      _errorMessage = null;
      notifyListeners();
    } catch (e) {
      _isLoading = false;
      _errorMessage = 'Error loading quote: $e';
      notifyListeners();
    }
  }

  Future<void> toggleFavorite() async {
    if (_currentQuote == null) return;

    if (_isFavorite) {
      await _favoritesService.removeFavorite(_currentQuote!);
      _isFavorite = false;
    } else {
      await _favoritesService.addFavorite(_currentQuote!);
      _isFavorite = true;
    }
    notifyListeners();
  }

  Future<void> checkFavoriteStatus() async {
    if (_currentQuote == null) return;
    _isFavorite = await _favoritesService.isFavorite(_currentQuote!);
    notifyListeners();
  }
}
