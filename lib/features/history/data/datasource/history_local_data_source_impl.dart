import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:browser_web_project/features/history/data/model/history_model.dart';
import 'package:browser_web_project/features/history/data/datasource/history_local_data_source.dart';

class HistoryLocalDataSourceImpl implements HistoryLocalDataSource {
  static const String _historyKey = 'history';
  static const String _historyEnabledKey = 'history_enabled';
  static const int _maxHistoryItems = 100;

  @override
  Future<void> addHistory(HistoryModel history) async {
    final prefs = await SharedPreferences.getInstance();
    final historyList = await getHistory();
    
    // Remove existing entry with same URL if exists
    historyList.removeWhere((item) => item.url == history.url);
    
    // Add new history at the beginning
    historyList.insert(0, history);
    
    // Keep only the latest 100 items
    if (historyList.length > _maxHistoryItems) {
      historyList.removeRange(_maxHistoryItems, historyList.length);
    }
    
    final historyJsonList = historyList.map((item) => item.toJson()).toList();
    await prefs.setString(_historyKey, jsonEncode(historyJsonList));
  }

  @override
  Future<void> removeHistory(String url) async {
    final prefs = await SharedPreferences.getInstance();
    final historyList = await getHistory();
    
    historyList.removeWhere((item) => item.url == url);
    
    final historyJsonList = historyList.map((item) => item.toJson()).toList();
    await prefs.setString(_historyKey, jsonEncode(historyJsonList));
  }

  @override
  Future<List<HistoryModel>> getHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final historyJson = prefs.getString(_historyKey);
    
    if (historyJson == null) {
      return [];
    }
    
    try {
      final List<dynamic> historyJsonList = jsonDecode(historyJson);
      return historyJsonList
          .map((json) => HistoryModel.fromJson(json))
          .toList();
    } catch (e) {
      return [];
    }
  }

  @override
  Future<void> clearHistory() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_historyKey);
  }

  @override
  Future<bool> isHistoryEnabled() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_historyEnabledKey) ?? true; // Default to enabled
  }

  @override
  Future<void> setHistoryEnabled(bool enabled) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_historyEnabledKey, enabled);
  }
} 