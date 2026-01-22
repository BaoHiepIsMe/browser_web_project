import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppThemeProvider extends ChangeNotifier {
  Color _selectedColor = Colors.blue; // Default theme color
  String _selectedThemeName = 'Blue';
  bool _isSolidTheme = false; // Tracks if current theme is solid

  Color get selectedColor => _selectedColor;
  String get selectedThemeName => _selectedThemeName;
  bool get isSolidTheme => _isSolidTheme;

  // Predefined theme colors
  static const Map<String, Color> themeColors = {
    'Blue': CupertinoColors.activeBlue,
    'Orange': CupertinoColors.activeOrange,
    'Green': CupertinoColors.activeGreen,
    'Purple': CupertinoColors.systemPurple,
    'Red': CupertinoColors.systemRed,
    'Teal': CupertinoColors.systemTeal,
    'Indigo': CupertinoColors.systemIndigo,
    'Yellow': CupertinoColors.systemYellow,
    'Pink': CupertinoColors.systemPink,
    'Spring': Colors.lightGreen,
  };

  AppThemeProvider() {
    _loadSavedTheme();
  }

  void setTheme(String themeName, Color color, {bool isSolid = false}) {
    _selectedColor = color;
    _selectedThemeName = themeName;
    _isSolidTheme = isSolid;
    _saveTheme();
    notifyListeners();
  }

  Future<void> _loadSavedTheme() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final savedThemeName = prefs.getString('selected_theme') ?? 'Blue';
      final savedIsSolid = prefs.getBool('is_solid_theme') ?? false;

      if (themeColors.containsKey(savedThemeName)) {
        _selectedThemeName = savedThemeName;
        _selectedColor = themeColors[savedThemeName]!;
        _isSolidTheme = savedIsSolid;
        notifyListeners();
      }
    } catch (e) {
      // Handle error silently, use default theme
    }
  }

  Future<void> _saveTheme() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('selected_theme', _selectedThemeName);
      await prefs.setBool('is_solid_theme', _isSolidTheme);
    } catch (e) {
      // Handle error silently
    }
  }

  // Get theme data for MaterialApp
  ThemeData getThemeData(Brightness brightness) {
    return ThemeData(
      brightness: brightness,
      primarySwatch: _createMaterialColor(_selectedColor),
      primaryColor: _selectedColor,
      colorScheme: ColorScheme.fromSeed(
        seedColor: _selectedColor,
        brightness: brightness,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor:
            brightness == Brightness.dark
                ? const Color(0xFF181A20)
                : Colors.white,
        foregroundColor:
            brightness == Brightness.dark ? Colors.white : Colors.black,
      ),
    );
  }

  MaterialColor _createMaterialColor(Color color) {
    List strengths = <double>[.05];
    Map<int, Color> swatch = {};
    final int r = color.red, g = color.green, b = color.blue;

    for (int i = 1; i < 10; i++) {
      strengths.add(0.1 * i);
    }
    for (var strength in strengths) {
      final double ds = 0.5 - strength;
      swatch[(strength * 1000).round()] = Color.fromRGBO(
        r + ((ds < 0 ? r : (255 - r)) * ds).round(),
        g + ((ds < 0 ? g : (255 - g)) * ds).round(),
        b + ((ds < 0 ? b : (255 - b)) * ds).round(),
        1,
      );
    }
    return MaterialColor(color.value, swatch);
  }

  // Helper methods for solid theme colors
  Color getSearchBarColor(bool isDarkMode) {
    if (_isSolidTheme) {
      // Return a darker shade of the selected color for solid themes
      return _getDarkerColor(_selectedColor, 0.9);
    }
    return isDarkMode
        ? const Color.fromRGBO(49, 49, 50, 1)
        : Color.fromRGBO(232, 232, 233, 1);
  }

  Color getToolbarColor(bool isDarkMode) {
    if (_isSolidTheme) {
      return _selectedColor;
    }
    return isDarkMode ? const Color(0xFF23262F) : Colors.white;
  }

  Color getZoomControlColor(bool isDarkMode) {
    if (_isSolidTheme) {
      return _selectedColor;
    }
    return isDarkMode
        ? const Color.fromRGBO(28, 27, 29, 1)
        : Color.fromRGBO(246, 245, 248, 1);
  }

  Color getOptionColor(bool isDarkMode) {
    if (_isSolidTheme) {
      return _selectedColor;
    }
    return isDarkMode
        ? const Color.fromRGBO(49, 49, 50, 1)
        : Color.fromRGBO(232, 232, 233, 1);
  }

  Color getFloatingActionButtonColor(bool isDarkMode) {
    if (_isSolidTheme) {
      return _selectedColor;
    }
    // Fallback to what BrowserColors.getAccentColor would usually return or just _selectedColor
    // Since we don't import BrowserColors here, we can use _selectedColor or a default accent
    return _selectedColor;
  }

  Color getIconColor(bool isDarkMode) {
    if (_isSolidTheme) {
      return Colors.white;
    }
    return _selectedColor;
  }

  Color getTextColor(bool isDarkMode) {
    if (_isSolidTheme) {
      return Colors.white;
    }
    return isDarkMode
        ? Color.fromRGBO(246, 245, 248, 1)
        : const Color.fromRGBO(28, 27, 29, 1);
  }

  // Helper method to create a darker shade of a color
  Color _getDarkerColor(Color color, double factor) {
    return Color.fromRGBO(
      (color.red * factor).round().clamp(0, 255),
      (color.green * factor).round().clamp(0, 255),
      (color.blue * factor).round().clamp(0, 255),
      color.opacity,
    );
  }

  // Alternative method for lighter shade if needed
  Color _getLighterColor(Color color, double factor) {
    return Color.fromRGBO(
      (color.red + (255 - color.red) * factor).round().clamp(0, 255),
      (color.green + (255 - color.green) * factor).round().clamp(0, 255),
      (color.blue + (255 - color.blue) * factor).round().clamp(0, 255),
      color.opacity,
    );
  }
}
