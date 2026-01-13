import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/quote.dart';

class QuoteService {
  static const String _baseUrl = 'https://zenquotes.io/api';

  Future<Quote> getRandomQuote() async {
    try {
      // ZenQuotes API returns an array with one quote object
      final response = await http.get(
        Uri.parse('$_baseUrl/random'),
        headers: {
          'Cache-Control': 'no-cache',
        },
      );
      
      if (response.statusCode == 200) {
        final List<dynamic> jsonData = json.decode(response.body);
        if (jsonData.isNotEmpty) {
          // ZenQuotes format: { "q": "quote text", "a": "author", "h": "html" }
          final quoteData = jsonData[0];
          return Quote.fromZenQuotesJson(quoteData);
        } else {
          throw Exception('No quote found in response');
        }
      } else {
        throw Exception('Failed to load quote: ${response.statusCode}');
      }
    } catch (e) {
      // Fallback quote in case of network error
      return Quote(
        id: 'fallback-${DateTime.now().millisecondsSinceEpoch}',
        content: 'The only way to do great work is to love what you do.',
        author: 'Steve Jobs',
        tags: ['inspiration'],
      );
    }
  }
}
