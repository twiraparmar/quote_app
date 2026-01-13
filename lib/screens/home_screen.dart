import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import 'package:provider/provider.dart';
import '../providers/quote_provider.dart';
import '../providers/favorites_provider.dart';
import '../providers/theme_provider.dart';
import '../widgets/menu_drawer.dart';
import 'quote_card_generator_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final quoteProvider = Provider.of<QuoteProvider>(context);
    final favoritesProvider = Provider.of<FavoritesProvider>(context);
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isDark = themeProvider.isDarkMode;

    return Scaffold(
      drawer: const MenuDrawer(),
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
          child: quoteProvider.isLoading
              ? Center(
                  child: CircularProgressIndicator(
                    color: const Color(0xFF6C5CE7),
                  ),
                )
              : quoteProvider.currentQuote == null
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.error_outline,
                            size: 64,
                            color: const Color(0xFF6C5CE7),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            quoteProvider.errorMessage ?? 'No quote available',
                            style: TextStyle(
                              color: isDark ? Colors.grey[300] : Colors.grey[700],
                              fontSize: 18,
                            ),
                          ),
                          const SizedBox(height: 16),
                          ElevatedButton(
                            onPressed: () => quoteProvider.loadRandomQuote(),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF6C5CE7),
                              foregroundColor: Colors.white,
                            ),
                            child: const Text('Retry'),
                          ),
                        ],
                      ),
                    )
                  : SingleChildScrollView(
                      child: Column(
                        children: [
                          // Header
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20.0,
                              vertical: 16.0,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                // Logo and title
                                Row(
                                  children: [
                                    // App icon with sparkle
                                    Container(
                                      width: 40,
                                      height: 40,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        gradient: const LinearGradient(
                                          colors: [
                                            Color(0xFF6C5CE7),
                                            Color(0xFF5A4FCF),
                                          ],
                                        ),
                                      ),
                                      child: const Icon(
                                        Icons.auto_awesome,
                                        color: Colors.white,
                                        size: 24,
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    // Gradient text "Daily Inspiration"
                                    ShaderMask(
                                      shaderCallback: (bounds) => const LinearGradient(
                                        colors: [
                                          Color(0xFF6C5CE7),
                                          Color(0xFF5A4FCF),
                                        ],
                                      ).createShader(bounds),
                                      child: const Text(
                                        'Daily Inspiration',
                                        style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                // Right side icons
                                Row(
                                  children: [
                                    IconButton(
                                      icon: Icon(
                                        isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
                                        color: isDark ? Colors.amber[300] : Colors.grey[600],
                                      ),
                                      onPressed: () {
                                        themeProvider.toggleTheme();
                                      },
                                    ),
                                    Builder(
                                      builder: (context) => IconButton(
                                        icon: Icon(
                                          Icons.menu,
                                          color: isDark ? Colors.grey[300] : Colors.grey[600],
                                        ),
                                        onPressed: () {
                                          Scaffold.of(context).openDrawer();
                                        },
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 20),
                          // Main Title
                          ShaderMask(
                            shaderCallback: (bounds) => const LinearGradient(
                              colors: [
                                Color(0xFF6C5CE7),
                                Color(0xFF5A4FCF),
                              ],
                            ).createShader(bounds),
                            child: const Text(
                              'Daily Inspiration',
                              style: TextStyle(
                                fontSize: 32,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          // Subtitle
                          Text(
                            'Discover wisdom, one quote at a time.',
                            style: TextStyle(
                              fontSize: 16,
                              color: isDark ? Colors.grey[400] : Colors.grey[600],
                            ),
                          ),
                          const SizedBox(height: 40),
                          // Daily Quote Section
                          if (quoteProvider.dailyQuote != null) ...[
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(20.0),
                              margin: const EdgeInsets.only(bottom: 24),
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [
                                    Color(0xFF6C5CE7),
                                    Color(0xFF5A4FCF),
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(20),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.2),
                                    blurRadius: 15,
                                    offset: const Offset(0, 5),
                                  ),
                                ],
                              ),
                              child: Column(
                                children: [
                                  Text(
                                    'Quote of the Day',
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white.withOpacity(0.9),
                                      letterSpacing: 1.2,
                                    ),
                                  ),
                                  const SizedBox(height: 12),
                                  Text(
                                    quoteProvider.dailyQuote!.content,
                                    style: const TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                      height: 1.4,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                  const SizedBox(height: 12),
                                  Text(
                                    '— ${quoteProvider.dailyQuote!.author}',
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: Colors.white.withOpacity(0.9),
                                      fontWeight: FontWeight.w500,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                ],
                              ),
                            ),
                          ],
                          // Quote Card
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20.0),
                            child: Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(28.0),
                              decoration: BoxDecoration(
                                color: isDark ? const Color(0xFF2D2D2D) : Colors.white,
                                borderRadius: BorderRadius.circular(24),
                                boxShadow: [
                                  BoxShadow(
                                    color: isDark
                                        ? Colors.black.withOpacity(0.5)
                                        : Colors.black.withOpacity(0.08),
                                    blurRadius: 20,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: Column(
                                children: [
                                  // Category tag
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 16,
                                      vertical: 6,
                                    ),
                                    decoration: BoxDecoration(
                                      color: isDark ? Colors.grey[800] : Colors.grey[200],
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Text(
                                      quoteProvider.currentQuote!.category,
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: isDark ? Colors.grey[300] : Colors.grey[800],
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 32),
                                  // Quote text
                                  Text(
                                    quoteProvider.currentQuote!.content,
                                    style: TextStyle(
                                      fontSize: 24,
                                      fontWeight: FontWeight.bold,
                                      color: isDark ? Colors.white : Colors.black87,
                                      height: 1.4,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                  const SizedBox(height: 24),
                                  // Author
                                  Text(
                                    '— ${quoteProvider.currentQuote!.author}',
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: isDark ? Colors.grey[400] : Colors.grey[600],
                                      fontWeight: FontWeight.w500,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                  const SizedBox(height: 32),
                                  // Action buttons row (inside card)
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      // Heart icon button
                                      Container(
                                        width: 48,
                                        height: 48,
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          border: Border.all(
                                            color: isDark ? Colors.grey[700]! : Colors.grey[300]!,
                                            width: 1.5,
                                          ),
                                        ),
                                        child: Material(
                                          color: Colors.transparent,
                                          child: InkWell(
                                            onTap: () async {
                                              await quoteProvider.toggleFavorite();
                                              await favoritesProvider.loadFavorites();
                                              if (context.mounted) {
                                                ScaffoldMessenger.of(context).showSnackBar(
                                                  SnackBar(
                                                    content: Text(
                                                      quoteProvider.isFavorite
                                                          ? 'Added to favorites'
                                                          : 'Removed from favorites',
                                                    ),
                                                    duration: const Duration(seconds: 1),
                                                    backgroundColor: const Color(0xFF6C5CE7),
                                                  ),
                                                );
                                              }
                                            },
                                            borderRadius: BorderRadius.circular(24),
                                            child: Icon(
                                              quoteProvider.isFavorite
                                                  ? Icons.favorite
                                                  : Icons.favorite_border,
                                              color: quoteProvider.isFavorite
                                                  ? Colors.red
                                                  : (isDark ? Colors.grey[400] : Colors.grey[600]),
                                              size: 24,
                                            ),
                                          ),
                                        ),
                                      ),
                                      // Share icon button
                                      Container(
                                        width: 48,
                                        height: 48,
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          border: Border.all(
                                            color: isDark ? Colors.grey[700]! : Colors.grey[300]!,
                                            width: 1.5,
                                          ),
                                        ),
                                        child: Material(
                                          color: Colors.transparent,
                                          child: InkWell(
                                            onTap: () async {
                                              if (quoteProvider.currentQuote != null) {
                                                await Share.share(
                                                  quoteProvider.currentQuote!.shareText,
                                                );
                                              }
                                            },
                                            borderRadius: BorderRadius.circular(24),
                                            child: Icon(
                                              Icons.share,
                                              color: isDark ? Colors.grey[400] : Colors.grey[600],
                                              size: 24,
                                            ),
                                          ),
                                        ),
                                      ),
                                      // Quote Card button
                                      Container(
                                        width: 48,
                                        height: 48,
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          border: Border.all(
                                            color: isDark ? Colors.grey[700]! : Colors.grey[300]!,
                                            width: 1.5,
                                          ),
                                        ),
                                        child: Material(
                                          color: Colors.transparent,
                                          child: InkWell(
                                            onTap: () {
                                              if (quoteProvider.currentQuote != null) {
                                                Navigator.push(
                                                  context,
                                                  MaterialPageRoute(
                                                    builder: (_) => QuoteCardGeneratorScreen(
                                                      quote: quoteProvider.currentQuote!,
                                                    ),
                                                  ),
                                                );
                                              }
                                            },
                                            borderRadius: BorderRadius.circular(24),
                                            child: Icon(
                                              Icons.image,
                                              color: isDark ? Colors.grey[400] : Colors.grey[600],
                                              size: 24,
                                            ),
                                          ),
                                        ),
                                      ),
                                      // New Quote button
                                      Container(
                                        decoration: BoxDecoration(
                                          color: isDark ? const Color(0xFF6C5CE7) : const Color(0xFF2D3436),
                                          borderRadius: BorderRadius.circular(12),
                                        ),
                                        child: Material(
                                          color: Colors.transparent,
                                          child: InkWell(
                                            onTap: () => quoteProvider.loadRandomQuote(),
                                            borderRadius: BorderRadius.circular(12),
                                            child: Padding(
                                              padding: const EdgeInsets.symmetric(
                                                horizontal: 20,
                                                vertical: 14,
                                              ),
                                              child: Row(
                                                mainAxisSize: MainAxisSize.min,
                                                children: const [
                                                  Icon(
                                                    Icons.refresh,
                                                    color: Colors.white,
                                                    size: 20,
                                                  ),
                                                  SizedBox(width: 8),
                                                  Text(
                                                    'New Quote',
                                                    style: TextStyle(
                                                      color: Colors.white,
                                                      fontSize: 16,
                                                      fontWeight: FontWeight.w600,
                                                    ),
                                                  ),
                                                ],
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
                          ),
                          const SizedBox(height: 40),
                        ],
                      ),
                    ),
        ),
      ),
    );
  }
}
