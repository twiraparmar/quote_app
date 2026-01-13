import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import 'package:provider/provider.dart';
import '../providers/favorites_provider.dart';
import '../providers/quote_provider.dart';
import '../providers/theme_provider.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final favoritesProvider = Provider.of<FavoritesProvider>(context);
    final quoteProvider = Provider.of<QuoteProvider>(context, listen: false);
    final themeProvider = Provider.of<ThemeProvider>(context);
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
                    const Color(0xFF2D1B3D), // Dark purple
                  ]
                : [
                    Colors.white,
                    Colors.white,
                    const Color(0xFFF5F0FF), // Very light purple
                  ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Custom App Bar
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    IconButton(
                      icon: Icon(
                        Icons.arrow_back,
                        color: isDark ? Colors.grey[300] : Colors.grey[800],
                      ),
                      onPressed: () => Navigator.pop(context),
                    ),
                    Text(
                      'Favorites',
                      style: TextStyle(
                        color: isDark ? Colors.white : Colors.black87,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Spacer(),
                    if (favoritesProvider.favorites.isNotEmpty)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: isDark
                              ? Colors.white.withOpacity(0.2)
                              : const Color(0xFF6C5CE7).withOpacity(0.2),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          '${favoritesProvider.favoritesCount}',
                          style: TextStyle(
                            color: isDark ? Colors.white : const Color(0xFF6C5CE7),
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              // Content
              Expanded(
                child: favoritesProvider.isLoading
                    ? Center(
                        child: CircularProgressIndicator(
                          color: const Color(0xFF6C5CE7),
                        ),
                      )
                    : favoritesProvider.favorites.isEmpty
                        ? Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(24),
                                  decoration: BoxDecoration(
                                    color: isDark
                                        ? Colors.white.withOpacity(0.1)
                                        : const Color(0xFF6C5CE7).withOpacity(0.1),
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    Icons.favorite_border,
                                    size: 64,
                                    color: isDark ? Colors.grey[400] : const Color(0xFF6C5CE7),
                                  ),
                                ),
                                const SizedBox(height: 24),
                                Text(
                                  'No favorites yet',
                                  style: TextStyle(
                                    color: isDark ? Colors.white : Colors.black87,
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  'Tap the heart icon to save quotes',
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: isDark ? Colors.grey[400] : Colors.grey[600],
                                  ),
                                ),
                              ],
                            ),
                          )
                        : RefreshIndicator(
                            onRefresh: () => favoritesProvider.loadFavorites(),
                            color: const Color(0xFF6C5CE7),
                            backgroundColor: isDark ? Colors.grey[800] : Colors.white,
                            child: ListView.builder(
                              padding: const EdgeInsets.all(16),
                              itemCount: favoritesProvider.favorites.length,
                              itemBuilder: (context, index) {
                                final quote = favoritesProvider.favorites[index];
                                return Container(
                                  margin: const EdgeInsets.only(bottom: 16),
                                  decoration: BoxDecoration(
                                    color: isDark ? const Color(0xFF2D2D2D) : Colors.white,
                                    borderRadius: BorderRadius.circular(20),
                                    boxShadow: [
                                      BoxShadow(
                                        color: isDark
                                            ? Colors.black.withOpacity(0.5)
                                            : Colors.black.withOpacity(0.1),
                                        blurRadius: 10,
                                        offset: const Offset(0, 5),
                                      ),
                                    ],
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(20.0),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        // Quote icon and text
                                        Row(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Icon(
                                              Icons.format_quote,
                                              size: 32,
                                              color: isDark
                                                  ? const Color(0xFF6C5CE7)
                                                  : Colors.deepPurple.shade300,
                                            ),
                                            const SizedBox(width: 12),
                                            Expanded(
                                              child: Text(
                                                quote.content,
                                                style: TextStyle(
                                                  fontSize: 18,
                                                  fontStyle: FontStyle.italic,
                                                  height: 1.6,
                                                  color: isDark
                                                      ? Colors.grey[300]
                                                      : Colors.grey.shade800,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 16),
                                        // Author
                                        Padding(
                                          padding: const EdgeInsets.only(left: 44),
                                          child: Text(
                                            '— ${quote.author}',
                                            style: TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight.bold,
                                              color: isDark
                                                  ? const Color(0xFF6C5CE7)
                                                  : Colors.deepPurple.shade700,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(height: 16),
                                        // Divider
                                        Container(
                                          height: 1,
                                          decoration: BoxDecoration(
                                            gradient: LinearGradient(
                                              colors: [
                                                Colors.transparent,
                                                isDark
                                                    ? Colors.grey[700]!
                                                    : Colors.grey.shade300,
                                                Colors.transparent,
                                              ],
                                            ),
                                          ),
                                        ),
                                        const SizedBox(height: 12),
                                        // Action buttons
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.end,
                                          children: [
                                            Container(
                                              decoration: BoxDecoration(
                                                color: isDark
                                                    ? Colors.grey[800]
                                                    : Colors.deepPurple.shade50,
                                                borderRadius: BorderRadius.circular(12),
                                              ),
                                              child: Material(
                                                color: Colors.transparent,
                                                child: InkWell(
                                                  onTap: () => Share.share(quote.shareText),
                                                  borderRadius: BorderRadius.circular(12),
                                                  child: Padding(
                                                    padding: const EdgeInsets.all(10),
                                                    child: Icon(
                                                      Icons.share,
                                                      color: isDark
                                                          ? Colors.grey[300]
                                                          : Colors.deepPurple.shade700,
                                                      size: 20,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                            const SizedBox(width: 12),
                                            Container(
                                              decoration: BoxDecoration(
                                                color: isDark
                                                    ? Colors.grey[800]
                                                    : Colors.red.shade50,
                                                borderRadius: BorderRadius.circular(12),
                                              ),
                                              child: Material(
                                                color: Colors.transparent,
                                                child: InkWell(
                                                  onTap: () async {
                                                    await favoritesProvider.removeFavorite(quote);
                                                    // Update quote provider favorite status if it's the current quote
                                                    if (quoteProvider.currentQuote?.id == quote.id) {
                                                      quoteProvider.checkFavoriteStatus();
                                                    }
                                                    if (context.mounted) {
                                                      ScaffoldMessenger.of(context).showSnackBar(
                                                        const SnackBar(
                                                          content: Text('Removed from favorites'),
                                                          duration: Duration(seconds: 1),
                                                        ),
                                                      );
                                                    }
                                                  },
                                                  borderRadius: BorderRadius.circular(12),
                                                  child: Padding(
                                                    padding: const EdgeInsets.all(10),
                                                    child: Icon(
                                                      Icons.favorite,
                                                      color: Colors.red.shade700,
                                                      size: 20,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                );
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
}
