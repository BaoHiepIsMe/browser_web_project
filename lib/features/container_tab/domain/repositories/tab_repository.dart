import 'dart:typed_data';

import '../entities/tab_entity.dart';

abstract class TabRepository {
  Future<void> addTab(TabEntity tab);
  Future<void> closeTab(int id);
  Future<void> toggleLock(int id);
  Future<void> closeAllTabs();
  Future<List<TabEntity>> getTabs();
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
