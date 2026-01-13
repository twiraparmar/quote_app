import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/quote_browse_provider.dart';
import '../../providers/theme_provider.dart';
import '../../providers/favorites_provider.dart';
import '../../models/quote.dart';
import '../../config/constants.dart';
import 'package:share_plus/share_plus.dart';

class BrowseQuotesScreen extends StatefulWidget {
  const BrowseQuotesScreen({super.key});

  @override
  State<BrowseQuotesScreen> createState() => _BrowseQuotesScreenState();
}

class _BrowseQuotesScreenState extends State<BrowseQuotesScreen> {
  final _scrollController = ScrollController();
  final _searchController = TextEditingController();
  bool _showSearch = false;

  @override
  void initState() {
    super.initState();
    final provider = Provider.of<QuoteBrowseProvider>(context, listen: false);
    provider.loadQuotes(refresh: true);
    
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent * 0.9) {
      final provider = Provider.of<QuoteBrowseProvider>(context, listen: false);
      if (!provider.isLoading && provider.hasMore) {
        provider.loadQuotes();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final browseProvider = Provider.of<QuoteBrowseProvider>(context);
    final isDark = themeProvider.isDarkMode;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: isDark
                ? [
                    const Color(0xFF1A1A1A),
                    const Color(0xFF1A1A1A),
                    const Color(0xFF2D1B3D),
                  ]
                : [
                    Colors.white,
                    Colors.white,
                    const Color(0xFFF5F0FF),
                  ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Row(
                  children: [
                    IconButton(
                      icon: Icon(
                        Icons.arrow_back,
                        color: isDark ? Colors.grey[300] : Colors.grey[800],
                      ),
                      onPressed: () => Navigator.pop(context),
                    ),
                    Expanded(
                      child: _showSearch
                          ? TextField(
                              controller: _searchController,
                              autofocus: true,
                              decoration: InputDecoration(
                                hintText: 'Search quotes...',
                                filled: true,
                                fillColor: isDark
                                    ? const Color(0xFF2D2D2D)
                                    : Colors.white,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                suffixIcon: IconButton(
                                  icon: const Icon(Icons.clear),
                                  onPressed: () {
                                    _searchController.clear();
                                    setState(() {
                                      _showSearch = false;
                                    });
                                    browseProvider.clearFilters();
                                    browseProvider.loadQuotes(refresh: true);
                                  },
                                ),
                              ),
                              onSubmitted: (value) {
                                if (value.isNotEmpty) {
                                  browseProvider.searchQuotes(value);
                                }
                              },
                            )
                          : Text(
                              AppStrings.browseQuotes,
                              style: TextStyle(
                                color: isDark ? Colors.white : Colors.black87,
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                    ),
                    IconButton(
                      icon: Icon(
                        _showSearch ? Icons.close : Icons.search,
                        color: isDark ? Colors.grey[300] : Colors.grey[800],
                      ),
                      onPressed: () {
                        setState(() {
                          _showSearch = !_showSearch;
                          if (!_showSearch) {
                            _searchController.clear();
                            browseProvider.clearFilters();
                            browseProvider.loadQuotes(refresh: true);
                          }
                        });
                      },
                    ),
                  ],
                ),
              ),
              // Content
              Expanded(
                child: RefreshIndicator(
                  onRefresh: () => browseProvider.refresh(),
                  color: const Color(0xFF6C5CE7),
                  child: browseProvider.isLoading && browseProvider.quotes.isEmpty
                      ? const Center(
                          child: CircularProgressIndicator(
                            color: Color(0xFF6C5CE7),
                          ),
                        )
                      : browseProvider.quotes.isEmpty
                          ? Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.search_off,
                                    size: 64,
                                    color: isDark ? Colors.grey[400] : Colors.grey[600],
                                  ),
                                  const SizedBox(height: 16),
                                  Text(
                                    AppStrings.noQuotesFound,
                                    style: TextStyle(
                                      fontSize: 18,
                                      color: isDark ? Colors.grey[400] : Colors.grey[600],
                                    ),
                                  ),
                                ],
                              ),
                            )
                          : ListView.builder(
                              controller: _scrollController,
                              padding: const EdgeInsets.all(16),
                              itemCount: browseProvider.quotes.length +
                                  (browseProvider.isLoading ? 1 : 0),
                              itemBuilder: (context, index) {
                                if (index >= browseProvider.quotes.length) {
                                  return const Center(
                                    child: Padding(
                                      padding: EdgeInsets.all(16.0),
                                      child: CircularProgressIndicator(
                                        color: Color(0xFF6C5CE7),
                                      ),
                                    ),
                                  );
                                }

                                final quote = browseProvider.quotes[index];
                                return _buildQuoteCard(context, quote, isDark);
                              },
                            ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildQuoteCard(BuildContext context, Quote quote, bool isDark) {
    final favoritesProvider = Provider.of<FavoritesProvider>(context, listen: false);
    
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF2D2D2D) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: isDark
                ? Colors.black.withOpacity(0.5)
                : Colors.black.withOpacity(0.08),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Quote text
            Text(
              quote.content,
              style: TextStyle(
                fontSize: 18,
                fontStyle: FontStyle.italic,
                height: 1.6,
                color: isDark ? Colors.grey[300] : Colors.grey[800],
              ),
            ),
            const SizedBox(height: 16),
            // Author
            Text(
              '— ${quote.author}',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: isDark
                    ? const Color(0xFF6C5CE7)
                    : Colors.deepPurple.shade700,
              ),
            ),
            const SizedBox(height: 16),
            // Action buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                IconButton(
                  icon: const Icon(Icons.share),
                  color: isDark ? Colors.grey[400] : Colors.grey[600],
                  onPressed: () => Share.share(quote.shareText),
                ),
                IconButton(
                  icon: FutureBuilder<bool>(
                    future: favoritesProvider.isFavorite(quote),
                    builder: (context, snapshot) {
                      final isFav = snapshot.data ?? false;
                      return Icon(
                        isFav ? Icons.favorite : Icons.favorite_border,
                        color: isFav ? Colors.red : (isDark ? Colors.grey[400] : Colors.grey[600]),
                      );
                    },
                  ),
                  onPressed: () async {
                    final isFav = await favoritesProvider.isFavorite(quote);
                    if (isFav) {
                      await favoritesProvider.removeFavorite(quote);
                    } else {
                      await favoritesProvider.addFavorite(quote);
                    }
                    setState(() {});
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
