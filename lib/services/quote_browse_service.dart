import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/quote.dart';
import '../config/supabase_config.dart';
import '../config/constants.dart';
import 'supabase_service.dart';
import 'quote_service.dart';

class QuoteBrowseService {
  SupabaseClient? get _supabase {
    if (!SupabaseService.isInitialized) {
      return null;
    }
    try {
      return SupabaseService.client;
    } catch (e) {
      return null;
    }
  }
  
  final _zenQuotesService = QuoteService();
  
  // Fetch quotes from Supabase with pagination
  Future<List<Quote>> getQuotes({
    int page = 0,
    int pageSize = 20,
    String? category,
    String? searchQuery,
    String? author,
  }) async {
    try {
      if (!SupabaseService.isInitialized) {
        // Fallback to ZenQuotes if Supabase not configured
        return await _getFallbackQuotes();
      }

      if (_supabase == null) {
        return await _getFallbackQuotes();
      }
      
      var query = _supabase!
          .from(SupabaseConfig.quotesTable)
          .select('*, categories(name)');

      // Apply filters
      if (category != null) {
        query = query.eq('category_id', category);
      }
      if (searchQuery != null && searchQuery.isNotEmpty) {
        query = query.ilike('content', '%$searchQuery%');
      }
      if (author != null && author.isNotEmpty) {
        query = query.ilike('author', '%$author%');
      }

      // Apply ordering and pagination
      final response = await query
          .order('created_at', ascending: false)
          .range(page * pageSize, (page + 1) * pageSize - 1);
      
      return (response as List).map((json) {
        final categoryName = json['categories'] != null 
            ? json['categories']['name'] 
            : null;
        return Quote(
          id: json['id'] ?? '',
          content: json['content'] ?? '',
          author: json['author'] ?? 'Unknown',
          tags: categoryName != null ? [categoryName] : [],
        );
      }).toList();
    } catch (e) {
      // Fallback to ZenQuotes
      return await _getFallbackQuotes();
    }
  }

  // Get quotes by category
  Future<List<Quote>> getQuotesByCategory(String category, {int page = 0}) async {
    return getQuotes(category: category, page: page);
  }

  // Search quotes
  Future<List<Quote>> searchQuotes(String query, {int page = 0}) async {
    return getQuotes(searchQuery: query, page: page);
  }

  // Search by author
  Future<List<Quote>> searchByAuthor(String author, {int page = 0}) async {
    return getQuotes(author: author, page: page);
  }

  // Get categories
  Future<List<Map<String, dynamic>>> getCategories() async {
    try {
      if (!SupabaseService.isInitialized) {
        return AppConstants.categories.map((name) => {'name': name, 'id': name}).toList();
      }

      if (_supabase == null) {
        return AppConstants.categories.map((name) => {'name': name, 'id': name}).toList();
      }
      
      final response = await _supabase!
          .from(SupabaseConfig.categoriesTable)
          .select()
          .order('name');

      return (response as List).cast<Map<String, dynamic>>();
    } catch (e) {
      return AppConstants.categories.map((name) => {'name': name}).toList();
    }
  }

  // Fallback: Get quotes from ZenQuotes
  Future<List<Quote>> _getFallbackQuotes() async {
    // Fetch multiple random quotes as fallback
    final quotes = <Quote>[];
    for (int i = 0; i < 10; i++) {
      try {
        final quote = await _zenQuotesService.getRandomQuote();
        quotes.add(quote);
      } catch (e) {
        break;
      }
    }
    return quotes;
  }
}
