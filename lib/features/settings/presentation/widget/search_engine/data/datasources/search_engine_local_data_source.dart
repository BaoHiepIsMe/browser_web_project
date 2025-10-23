import 'package:shared_preferences/shared_preferences.dart';

abstract class SearchEngineLocalDataSource {
  Future<String?> loadEngine();
  Future<void> saveEngine(String url);
  Future<void> clearEngine();
}

class SearchEngineLocalDataSourceImpl implements SearchEngineLocalDataSource {
  static const _prefsKey = "search_engine";

  @override
  Future<String?> loadEngine() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_prefsKey);
  }

  @override
  Future<void> saveEngine(String url) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_prefsKey, url);
  }

  @override
  Future<void> clearEngine() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_prefsKey);
  }
}
