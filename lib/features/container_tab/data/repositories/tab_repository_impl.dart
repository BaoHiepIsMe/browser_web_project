import 'dart:typed_data';

import 'package:browser_web_project/features/container_tab/data/datasource/tab_datasource_impl.dart';
import 'package:browser_web_project/features/container_tab/data/model/tab_model.dart';
import 'package:browser_web_project/features/container_tab/domain/entities/tab_entity.dart';
import 'package:browser_web_project/features/container_tab/domain/repositories/tab_repository.dart';

class TabRepositoryImpl implements TabRepository {
  final TabLocalDatasource datasource;

  TabRepositoryImpl(this.datasource);

  @override
  Future<void> addTab(TabEntity tab) async {
    final model = TabModel(
      id: tab.id,
      thumbnail: tab.thumbnail,
      url: tab.url,
      title: tab.title,
      isLocked: tab.isLocked,
    );
    await datasource.addTab(model);
  }

  @override
  Future<void> closeAllTabs() async {
    await datasource.closeAllTabs();
  }

  @override
  Future<void> closeTab(int id) async {
    await datasource.closeTab(id);
  }

  @override
  Future<List<TabEntity>> getTabs() async {
    return await datasource.getAllTabs();
  }

  @override
  Future<void> toggleLock(int id) async {
    await datasource.toggleLock(id);
  }

  @override
  Future<void> updateTabCurrent(
    int id, {
    required Uint8List thumbnail,
    required String url,
    required String title,
  }) async {
    await datasource.updateTabCurrent(
      id,
      thumbnail: thumbnail,
      url: url,
      title: title,
    );
  }
  
  @override
Future<void> setPinnedMode(bool enable) async {
  return await datasource.setPinnedMode(enable);
}

@override
Future<bool> getPinnedMode() async {
  return await datasource.getPinnedMode();
}

@override
Future<void> setCurrentTab(int id) async {
  return await datasource.setCurrentTab(id);
}

@override
Future<int?> getCurrentTabId() async {
  return await datasource.getCurrentTabId();
}

}
