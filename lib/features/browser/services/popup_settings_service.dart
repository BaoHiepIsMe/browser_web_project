import 'package:shared_preferences/shared_preferences.dart';

class PopupSettingsService {
  static const String _allowPopupsKey = 'browser_allow_popups';

  // Singleton pattern
  static PopupSettingsService? _instance;
  static PopupSettingsService get instance {
    _instance ??= PopupSettingsService._();
    return _instance!;
  }
  PopupSettingsService._();

  /// Get allow popups setting
  Future<bool> getAllowPopups() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_allowPopupsKey) ?? true; // Default: allow popups
  }

  /// Set allow popups setting
  Future<void> setAllowPopups(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_allowPopupsKey, value);
  }
}
