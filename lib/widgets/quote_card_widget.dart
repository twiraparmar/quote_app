import 'package:flutter/material.dart';
import '../models/quote.dart';

class QuoteCardWidget extends StatelessWidget {
  final Quote quote;
  final String style;
  final GlobalKey? repaintBoundaryKey;

  const QuoteCardWidget({
    super.key,
    required this.quote,
    required this.style,
    this.repaintBoundaryKey,
  });

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      key: repaintBoundaryKey,
      child: Container(
        width: 800,
        height: 1200,
        decoration: _getDecoration(),
        padding: const EdgeInsets.all(60),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Quote icon
            Icon(
              Icons.format_quote,
              size: 60,
              color: _getIconColor(),
            ),
            const SizedBox(height: 40),
            // Quote text
            Text(
              quote.content,
              style: TextStyle(
                fontSize: 36,
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.italic,
                color: _getTextColor(),
                height: 1.5,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 40),
            // Divider
            Container(
              height: 3,
              width: 100,
              decoration: BoxDecoration(
                gradient: _getDividerGradient(),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 40),
            // Author
            Text(
              '— ${quote.author}',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: _getAuthorColor(),
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  BoxDecoration _getDecoration() {
    switch (style) {
      case 'Classic':
        return BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
        );
      case 'Modern':
        return BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.white,
              const Color(0xFFF5F0FF),
            ],
          ),
          borderRadius: BorderRadius.circular(20),
        );
      case 'Minimalist':
        return BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(0),
        );
      case 'Gradient':
        return BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              const Color(0xFF6C5CE7),
              const Color(0xFF5A4FCF),
              const Color(0xFF4A3FBF),
            ],
          ),
          borderRadius: BorderRadius.circular(20),
        );
      case 'Dark':
        return BoxDecoration(
          color: const Color(0xFF1A1A1A),
          borderRadius: BorderRadius.circular(20),
        );
      default:
        return BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
        );
    }
  }

  Color _getIconColor() {
    switch (style) {
      case 'Gradient':
      case 'Dark':
        return Colors.white;
      default:
        return const Color(0xFF6C5CE7);
    }
  }

  Color _getTextColor() {
    switch (style) {
      case 'Gradient':
      case 'Dark':
        return Colors.white;
      default:
        return Colors.black87;
    }
  }

  Color _getAuthorColor() {
    switch (style) {
      case 'Gradient':
        return Colors.white;
      case 'Dark':
        return const Color(0xFF6C5CE7);
      default:
        return const Color(0xFF6C5CE7);
    }
  }

  Gradient _getDividerGradient() {
    switch (style) {
      case 'Gradient':
      case 'Dark':
        return const LinearGradient(
          colors: [Colors.white, Colors.white70],
        );
      default:
        return const LinearGradient(
          colors: [
            Color(0xFF6C5CE7),
            Color(0xFF5A4FCF),
          ],
        );
    }
  }
}
