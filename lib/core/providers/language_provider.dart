import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LanguageProvider extends ChangeNotifier {
  Locale _currentLocale = const Locale('en'); // Default to English
  String _currentLanguageName = 'English';

  Locale get currentLocale => _currentLocale;
  String get currentLanguageName => _currentLanguageName;

  // Supported languages
  static const Map<String, Map<String, String>> supportedLanguages = {
    'en': {
      'name': 'English',
      'nativeName': 'English',
      'flag': '🇬🇧',
    },
    'vi': {
      'name': 'Vietnamese',
      'nativeName': 'Tiếng Việt',
      'flag': '🇻🇳',
    },
  };

  LanguageProvider() {
    _loadSavedLanguage();
  }

  Future<void> setLanguage(String languageCode) async {
    if (supportedLanguages.containsKey(languageCode)) {
      _currentLocale = Locale(languageCode);
      _currentLanguageName = supportedLanguages[languageCode]!['name']!;
      await _saveLanguage(languageCode);
      notifyListeners();
    }
  }

  Future<void> _loadSavedLanguage() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final savedLanguageCode = prefs.getString('selected_language') ?? 'en';
      
      if (supportedLanguages.containsKey(savedLanguageCode)) {
        _currentLocale = Locale(savedLanguageCode);
        _currentLanguageName = supportedLanguages[savedLanguageCode]!['name']!;
        notifyListeners();
      }
    } catch (e) {
      debugPrint('Error loading language: $e');
    }
  }

  Future<void> _saveLanguage(String languageCode) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('selected_language', languageCode);
    } catch (e) {
      debugPrint('Error saving language: $e');
    }
  }

  // Helper method to get language info
  Map<String, String> getLanguageInfo(String languageCode) {
    return supportedLanguages[languageCode] ?? supportedLanguages['en']!;
  }
}
