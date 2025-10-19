import 'dart:convert';
import 'dart:typed_data';
import 'package:browser_web_project/features/container_tab/data/datasource/tab_datasource.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../model/tab_model.dart';

class TabLocalDatasource implements TabDatasource {
  static const String keyTabs = "tabs_key";
  static const String keyPinnedMode = "tabs_pinned";    
  static const String keyActiveTabId = "active_tab_id";

  @override
  Future<List<TabModel>> getAllTabs() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(keyTabs);

    if (jsonString == null) return [];

    final List<dynamic> jsonList = json.decode(jsonString);
    return jsonList.map((e) => TabModel.fromJson(e)).toList();
  }

  @override
  Future<void> _saveTabs(List<TabModel> tabs) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonList = tabs.map((e) => e.toJson()).toList();
    await prefs.setString(keyTabs, json.encode(jsonList));
  }

  @override
  Future<void> addTab(TabModel tab) async {
    final tabs = await getAllTabs();
    tabs.add(tab);
    await _saveTabs(tabs);
  }

  @override
  Future<void> closeTab(int id) async {
    final tabs = await getAllTabs();
    final index = tabs.indexWhere((t) => t.id == id);
    if (index != -1) {
      final current = tabs[index];
      tabs[index] = TabModel(
        id: current.id,
        thumbnail: Uint8List(0),
        url: '',
        title: '',
        isLocked: current.isLocked,
      );
      await _saveTabs(tabs);
    }
  }

  @override
  Future<void> closeAllTabs() async {
    final tabs = await getAllTabs();
    final resetTabs =
        tabs
            .map(
              (t) => TabModel(
                id: t.id,
                thumbnail: Uint8List(0),
                url: '',
                title: '',
                isLocked: t.isLocked,
              ),
            )
            .toList();
    await _saveTabs(resetTabs);
  }

  @override
  Future<void> toggleLock(int id) async {
    final tabs = await getAllTabs();
    final index = tabs.indexWhere((t) => t.id == id);
    if (index != -1) {
      final current = tabs[index];
      tabs[index] = TabModel(
        id: current.id,
        thumbnail: current.thumbnail,
        url: current.url,
        title: current.title,
        isLocked: !current.isLocked,
      );
      await _saveTabs(tabs);
    }
  }

  @override
  Future<void> updateTabCurrent(
    int id, {
    required Uint8List thumbnail,
    required String url,
    required String title,
  }) async {
    final tabs = await getAllTabs();
    final index = tabs.indexWhere((t) => t.id == id);
    if (index != -1) {
      final current = tabs[index];
      tabs[index] = TabModel(
        id: current.id,
        thumbnail: thumbnail,
        url: url,
        title: title,
        isLocked: current.isLocked, // giữ nguyên
      );
      await _saveTabs(tabs);
    }
  }
  @override
  Future<void> setPinnedMode(bool isPinned) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(keyPinnedMode, isPinned);
  }
  @override
  Future<void> setCurrentTab(int id) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(keyActiveTabId, id);
  }
  @override
   Future<bool> getPinnedMode() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(keyPinnedMode) ?? false;
  }
  @override
  Future<int?> getCurrentTabId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(keyActiveTabId) ?? 1;
  }
}
