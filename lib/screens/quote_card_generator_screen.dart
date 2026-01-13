import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/quote.dart';
import '../providers/theme_provider.dart';
import '../widgets/quote_card_widget.dart';
import '../services/quote_card_service.dart';
import '../config/constants.dart';

class QuoteCardGeneratorScreen extends StatefulWidget {
  final Quote quote;

  const QuoteCardGeneratorScreen({
    super.key,
    required this.quote,
  });

  @override
  State<QuoteCardGeneratorScreen> createState() =>
      _QuoteCardGeneratorScreenState();
}

class _QuoteCardGeneratorScreenState extends State<QuoteCardGeneratorScreen> {
  String _selectedStyle = AppConstants.cardStyles[0];
  final _cardKey = GlobalKey();
  final _cardService = QuoteCardService();
  bool _isGenerating = false;

  Future<void> _saveAsImage() async {
    setState(() {
      _isGenerating = true;
    });

    try {
      final imagePath = await _cardService.captureWidgetAsImage(
        _cardKey,
        widget.quote,
        _selectedStyle,
      );
      await _cardService.saveAndShareQuoteCard(imagePath);
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Quote card saved and shared!'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error generating card: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isGenerating = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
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
                    Text(
                      'Quote Card',
                      style: TextStyle(
                        color: isDark ? Colors.white : Colors.black87,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              // Card Preview
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: Center(
                    child: QuoteCardWidget(
                      quote: widget.quote,
                      style: _selectedStyle,
                      repaintBoundaryKey: _cardKey,
                    ),
                  ),
                ),
              ),
              // Style Selector and Save Button
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: isDark ? const Color(0xFF2D2D2D) : Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 10,
                      offset: const Offset(0, -5),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    // Style selector
                    Text(
                      'Select Style',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: isDark ? Colors.white : Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      height: 50,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: AppConstants.cardStyles.length,
                        itemBuilder: (context, index) {
                          final style = AppConstants.cardStyles[index];
                          final isSelected = style == _selectedStyle;
                          return GestureDetector(
                            onTap: () {
                              setState(() {
                                _selectedStyle = style;
                              });
                            },
                            child: Container(
                              margin: const EdgeInsets.only(right: 12),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 12,
                              ),
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? const Color(0xFF6C5CE7)
                                    : (isDark
                                        ? Colors.grey[800]
                                        : Colors.grey[200]),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Center(
                                child: Text(
                                  style,
                                  style: TextStyle(
                                    color: isSelected
                                        ? Colors.white
                                        : (isDark
                                            ? Colors.grey[300]
                                            : Colors.black87),
                                    fontWeight: isSelected
                                        ? FontWeight.bold
                                        : FontWeight.normal,
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 20),
                    // Save button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _isGenerating ? null : _saveAsImage,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF6C5CE7),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: _isGenerating
                            ? const SizedBox(
                                height: 20,
                                width: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  valueColor:
                                      AlwaysStoppedAnimation<Color>(Colors.white),
                                ),
                              )
                            : const Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.download),
                                  SizedBox(width: 8),
                                  Text(
                                    'Save & Share',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
