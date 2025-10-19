import 'dart:typed_data';

import 'package:browser_web_project/features/container_tab/data/model/tab_model.dart';

abstract class TabDatasource {
  Future<List<TabModel>> getAllTabs();
  Future<void> addTab(TabModel tab);
  Future<void> closeTab(int id);
  Future<void> closeAllTabs();
  Future<void> toggleLock(int id);
  Future<void> updateTabCurrent(
    int id, {
    required Uint8List thumbnail,
    required String url,
    required String title,
  });
  Future<void> setPinnedMode(bool enable);  
  Future<bool> getPinnedMode();             
  Future<void> setCurrentTab(int id);       
  Future<int?> getCurrentTabId(); 
}
