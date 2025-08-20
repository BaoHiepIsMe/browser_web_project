import 'package:browser_web_project/features/container_tab/domain/entities/tab_entity.dart';
import 'package:browser_web_project/features/container_tab/domain/usecases/add_tab_usecase.dart';
import 'package:browser_web_project/features/container_tab/domain/usecases/close_all_tab_usecase.dart';
import 'package:browser_web_project/features/container_tab/domain/usecases/close_tab.dart';
import 'package:browser_web_project/features/container_tab/domain/usecases/getTab.dart';
import 'package:browser_web_project/features/container_tab/domain/usecases/get_grid_layout.dart';
import 'package:browser_web_project/features/container_tab/domain/usecases/set_grid_layout.dart';
import 'package:browser_web_project/features/container_tab/domain/usecases/toggle_lock.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'tab_state.dart';

class TabCubit extends Cubit<TabState> {
  final GetTabs getTabs;
  final AddTab addTab;
  final CloseTab closeTab;
  final CloseAllTabUsecase closeAll;
  final ToggleLock toggleLock;
  final GetGridLayout getGridLayout;
  final SetGridLayout setGridLayout;

  TabCubit({
    required this.getTabs,
    required this.addTab,
    required this.closeTab,
    required this.closeAll,
    required this.toggleLock,
    required this.getGridLayout,
    required this.setGridLayout,
  }) : super(TabInitial()) {
    loadTabs();
  }

  void loadTabs() {
    emit(TabLoaded(
      tabs: getTabs(),
      gridCount: getGridLayout(),
    ));
  }

  void add(TabEntity tab) {
    addTab(tab);
    _refresh();
  }

  void remove(int id) {
    closeTab(id);
    _refresh();
  }

  void removeAll() {
    closeAll();
    _refresh();
  }

  void lock(int id) {
    toggleLock(id);
    _refresh();
  }

  void changeGrid(int count) {
    setGridLayout(count);
    _refresh();
  }

  void _refresh() {
    emit(TabLoaded(
      tabs: getTabs(),
      gridCount: getGridLayout(),
    ));
  }
}
