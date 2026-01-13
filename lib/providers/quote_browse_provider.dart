import 'package:flutter/foundation.dart';
import '../models/quote.dart';
import '../services/quote_browse_service.dart';

class QuoteBrowseProvider with ChangeNotifier {
  final QuoteBrowseService _service = QuoteBrowseService();

  List<Quote> _quotes = [];
  bool _isLoading = false;
  bool _hasMore = true;
  int _currentPage = 0;
  String? _currentCategory;
  String? _searchQuery;
  String? _authorFilter;
  String? _errorMessage;

  List<Quote> get quotes => _quotes;
  bool get isLoading => _isLoading;
  bool get hasMore => _hasMore;
  String? get errorMessage => _errorMessage;
  String? get currentCategory => _currentCategory;
  String? get searchQuery => _searchQuery;
  String? get authorFilter => _authorFilter;

  Future<void> loadQuotes({
    bool refresh = false,
    String? category,
    String? searchQuery,
    String? author,
  }) async {
    if (refresh) {
      _currentPage = 0;
      _quotes = [];
      _hasMore = true;
    }

    if (!_hasMore && !refresh) return;

    _isLoading = true;
    _errorMessage = null;
    _currentCategory = category;
    _searchQuery = searchQuery;
    _authorFilter = author;
    notifyListeners();

    try {
      final newQuotes = await _service.getQuotes(
        page: _currentPage,
        category: category,
        searchQuery: searchQuery,
        author: author,
      );

      if (refresh) {
        _quotes = newQuotes;
      } else {
        _quotes.addAll(newQuotes);
      }

      _hasMore = newQuotes.length >= 20; // Assuming page size is 20
      _currentPage++;
      _isLoading = false;
      _errorMessage = null;
      notifyListeners();
    } catch (e) {
      _isLoading = false;
      _errorMessage = 'Error loading quotes: $e';
      notifyListeners();
    }
  }

  Future<void> loadQuotesByCategory(String category) async {
    await loadQuotes(refresh: true, category: category);
  }

  Future<void> searchQuotes(String query) async {
    await loadQuotes(refresh: true, searchQuery: query);
  }

  Future<void> searchByAuthor(String author) async {
    await loadQuotes(refresh: true, author: author);
  }

  Future<void> refresh() async {
    await loadQuotes(refresh: true);
  }

  void clearFilters() {
    _currentCategory = null;
    _searchQuery = null;
    _authorFilter = null;
    _currentPage = 0;
    _quotes = [];
    _hasMore = true;
    notifyListeners();
  }
}
