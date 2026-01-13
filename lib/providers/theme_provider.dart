import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../config/constants.dart';

class ThemeProvider with ChangeNotifier {
  bool _isDarkMode = false;
  String _selectedTheme = 'Purple';
  double _fontSize = AppConstants.defaultFontSize;

  bool get isDarkMode => _isDarkMode;
  ThemeMode get themeMode => _isDarkMode ? ThemeMode.dark : ThemeMode.light;
  String get selectedTheme => _selectedTheme;
  double get fontSize => _fontSize;

  ThemeProvider() {
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    _isDarkMode = prefs.getBool('isDarkMode') ?? false;
    _selectedTheme = prefs.getString(AppConstants.selectedThemeKey) ?? 'Purple';
    _fontSize = prefs.getDouble(AppConstants.fontSizeKey) ?? AppConstants.defaultFontSize;
    notifyListeners();
  }

  Future<void> _saveSettings() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isDarkMode', _isDarkMode);
    await prefs.setString(AppConstants.selectedThemeKey, _selectedTheme);
    await prefs.setDouble(AppConstants.fontSizeKey, _fontSize);
  }

  void toggleTheme() {
    _isDarkMode = !_isDarkMode;
    _saveSettings();
    notifyListeners();
  }

  void setTheme(bool isDark) {
    _isDarkMode = isDark;
    _saveSettings();
    notifyListeners();
  }

  void setSelectedTheme(String theme) {
    _selectedTheme = theme;
    _saveSettings();
    notifyListeners();
  }

  void setFontSize(double size) {
    _fontSize = size.clamp(AppConstants.minFontSize, AppConstants.maxFontSize);
    _saveSettings();
    notifyListeners();
  }

  Color get primaryColor {
    switch (_selectedTheme) {
      case 'Purple':
        return const Color(0xFF6C5CE7);
      case 'Blue':
        return Colors.blue;
      case 'Green':
        return Colors.green;
      case 'Orange':
        return Colors.orange;
      case 'Pink':
        return Colors.pink;
      default:
        return const Color(0xFF6C5CE7);
    }
  }

  static const List<String> availableThemes = [
    'Purple',
    'Blue',
    'Green',
    'Orange',
    'Pink',
  ];
}
