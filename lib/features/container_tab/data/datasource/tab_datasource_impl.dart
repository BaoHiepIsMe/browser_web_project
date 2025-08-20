import 'package:browser_web_project/features/container_tab/data/datasource/tab_datasource.dart';
import 'package:browser_web_project/features/container_tab/data/model/tab_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TabDatasourceImpl implements TabDatasource{
  static const _key = "tab";
  @override
  Future<void> addTab() async {
    final prefs = await SharedPreferences.getInstance();
    
  }

  @override
  Future<void> closeAllTab() {
    // TODO: implement closeAllTab
    throw UnimplementedError();
  }

  @override
  Future<void> closeTab(int id) {
    // TODO: implement closeTab
    throw UnimplementedError();
  }

  @override
  Future<List<TabModel>> getAllTab() {
    // TODO: implement getAllTab
    throw UnimplementedError();
  }
  
}