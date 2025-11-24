import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LanguageProvider extends ChangeNotifier {
  Locale _currentLocale = const Locale('en'); // Default to English
  String _currentLanguageName = 'English';

  Locale get currentLocale => _currentLocale;
  String get currentLanguageName => _currentLanguageName;

  // Supported languages - Top 10 most popular languages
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
    'zh': {
      'name': 'Chinese (Simplified)',
      'nativeName': '简体中文',
      'flag': '🇨🇳',
    },
    'es': {
      'name': 'Spanish',
      'nativeName': 'Español',
      'flag': '🇪🇸',
    },
    'fr': {
      'name': 'French',
      'nativeName': 'Français',
      'flag': '🇫🇷',
    },
    'de': {
      'name': 'German',
      'nativeName': 'Deutsch',
      'flag': '🇩🇪',
    },
    'ja': {
      'name': 'Japanese',
      'nativeName': '日本語',
      'flag': '🇯🇵',
    },
    'ko': {
      'name': 'Korean',
      'nativeName': '한국어',
      'flag': '🇰🇷',
    },
    'ru': {
      'name': 'Russian',
      'nativeName': 'Русский',
      'flag': '🇷🇺',
    },
    'pt': {
      'name': 'Portuguese',
      'nativeName': 'Português',
      'flag': '🇵🇹',
    },
  };

  LanguageProvider() {
    _loadSavedLanguage();
  }

  Future<void> setLanguage(String languageCode) async {
    debugPrint('🌐 Setting language to: $languageCode');
    if (supportedLanguages.containsKey(languageCode)) {
      // Handle special locale codes like zh_TW
      if (languageCode.contains('_')) {
        final parts = languageCode.split('_');
        _currentLocale = Locale(parts[0], parts[1]);
      } else {
        _currentLocale = Locale(languageCode);
      }
      _currentLanguageName = supportedLanguages[languageCode]!['name']!;
      await _saveLanguage(languageCode);
      debugPrint('🌐 Language changed to: $_currentLanguageName ($_currentLocale)');
      notifyListeners();
    } else {
      debugPrint('🌐 Language $languageCode not supported');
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
