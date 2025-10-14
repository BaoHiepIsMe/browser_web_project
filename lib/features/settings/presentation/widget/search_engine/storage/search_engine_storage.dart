import 'package:shared_preferences/shared_preferences.dart';

class SearchEngineStorage {
  static const _prefsKey = "search_engine";

  Future<String?> loadEngine() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_prefsKey);
  }

  Future<void> saveEngine(String url) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_prefsKey, url);
  }

  Future<void> clearEngine() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_prefsKey);
  }
}