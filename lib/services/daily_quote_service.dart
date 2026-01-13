import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/quote.dart';
import '../config/constants.dart';
import 'quote_service.dart';
import 'quote_browse_service.dart';
import 'supabase_service.dart';

class DailyQuoteService {
  final QuoteService _zenQuotesService = QuoteService();
  final QuoteBrowseService _browseService = QuoteBrowseService();

  Future<Quote> getDailyQuote() async {
    final prefs = await SharedPreferences.getInstance();
    final lastDate = prefs.getString(AppConstants.lastDailyQuoteDateKey);
    final today = DateTime.now().toIso8601String().split('T')[0];
    
    // Check if we already have today's quote
    if (lastDate == today) {
      final savedQuoteId = prefs.getString(AppConstants.dailyQuoteIdKey);
      if (savedQuoteId != null) {
        // Try to get the saved quote (would need to fetch from Supabase or cache)
        // For now, we'll just get a new one if date changed
      }
    }

    // Get a new quote for today
    Quote dailyQuote;
    
    // Try to get from Supabase first (if available)
    if (SupabaseService.isInitialized) {
      try {
        final quotes = await _browseService.getQuotes(page: 0, pageSize: 1);
        if (quotes.isNotEmpty) {
          dailyQuote = quotes[0];
        } else {
          dailyQuote = await _zenQuotesService.getRandomQuote();
        }
      } catch (e) {
        dailyQuote = await _zenQuotesService.getRandomQuote();
      }
    } else {
      dailyQuote = await _zenQuotesService.getRandomQuote();
    }

    // Save today's quote
    await prefs.setString(AppConstants.lastDailyQuoteDateKey, today);
    await prefs.setString(AppConstants.dailyQuoteIdKey, dailyQuote.id);
    await prefs.setString('daily_quote_content', json.encode(dailyQuote.toJson()));

    return dailyQuote;
  }

  Future<Quote?> getCachedDailyQuote() async {
    final prefs = await SharedPreferences.getInstance();
    final lastDate = prefs.getString(AppConstants.lastDailyQuoteDateKey);
    final today = DateTime.now().toIso8601String().split('T')[0];
    
    if (lastDate == today) {
      final quoteJson = prefs.getString('daily_quote_content');
      if (quoteJson != null) {
        return Quote.fromJson(json.decode(quoteJson));
      }
    }
    
    return null;
  }
}
