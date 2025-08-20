import '../../domain/repositories/tab_repository.dart';
import '../../domain/entities/tab_entity.dart';

class TabRepositoryImpl implements TabRepository {
  final List<TabEntity> _tabs = [];
  int _gridCount = 2;

  @override
  List<TabEntity> getTabs() => List.unmodifiable(_tabs);

  @override
  void addTab(TabEntity tab) {
    _tabs.add(tab);
  }

  @override
  void closeTab(int id) {
    _tabs.removeWhere((tab) => tab.id == id);
  }

  @override
  void closeAll() {
    _tabs.clear();
  }

  @override
  void toggleLock(int id) {
    final index = _tabs.indexWhere((tab) => tab.id == id);
    if (index != -1) {
      final tab = _tabs[index];
      _tabs[index] = tab.copyWith(isLocked: !tab.isLocked);
    }
  }

  // Grid Layout
  @override
  int getGridCount() => _gridCount;

  @override
  void setGridCount(int count) {
    _gridCount = count;
  }
}
