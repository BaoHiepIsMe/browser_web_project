import '../entities/tab_entity.dart';

abstract class TabRepository {
  List<TabEntity> getTabs();
  void addTab(TabEntity tab);
  void closeTab(int id);
  void closeAll();
  void toggleLock(int id);

  int getGridCount();
  void setGridCount(int count);
}
