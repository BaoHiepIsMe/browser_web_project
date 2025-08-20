import 'package:browser_web_project/features/container_tab/data/model/tab_model.dart';

abstract class TabDatasource {
  Future<List<TabModel>> getAllTab();
  Future<void> addTab();
  Future<void> closeTab(int id);
  Future<void> closeAllTab();
}