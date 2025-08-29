import 'package:browser_web_project/features/container_tab/domain/entities/tab_entity.dart';
import 'package:browser_web_project/features/container_tab/domain/usecases/add_tab_usecase.dart';
import 'package:browser_web_project/features/container_tab/domain/usecases/close_all_tab_usecase.dart';
import 'package:browser_web_project/features/container_tab/domain/usecases/close_tab_usecase.dart';
import 'package:browser_web_project/features/container_tab/domain/usecases/get_tab_usecase.dart';
import 'package:browser_web_project/features/container_tab/domain/usecases/toggle_lock.dart';
import 'package:browser_web_project/features/container_tab/domain/usecases/update_tab_current_usecase.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:collection/collection.dart';

part 'tab_cubit.freezed.dart';
part 'tab_state.dart';

class TabCubit extends Cubit<TabState> {
  final AddTab addTabUsecase;
  final CloseTab closeTabUsecase;
  final CloseAllTabs closeAllTabsUsecase;
  final GetTabs getTabsUsecase;
  final ToggleLock toggleLockUsecase;
  final UpdateTabCurrentUsecase updateTabCurrentUsecase;

  TabCubit({
    required this.addTabUsecase,
    required this.closeTabUsecase,
    required this.closeAllTabsUsecase,
    required this.getTabsUsecase,
    required this.toggleLockUsecase,
    required this.updateTabCurrentUsecase,
  }) : super(const TabState.initial());

  Future<void> loadTabs() async {
    emit(const TabState.loading());
    try {
      final tabs = await getTabsUsecase();
      emit(TabState.success(tabs));
    } catch (e) {
      emit(TabState.failure(e.toString()));
    }
  }

  Future<void> addTab(TabEntity tab) async {
    emit(const TabState.loading());
    try {
      addTabUsecase(tab);
      final tabs = await getTabsUsecase();
      emit(TabState.success(tabs));
    } catch (e) {
      emit(TabState.failure(e.toString()));
    }
  }

  Future<void> closeTab(int id) async {
    emit(const TabState.loading());
    try {
      closeTabUsecase(id);
      final tabs = await getTabsUsecase();
      emit(TabState.success(tabs));
    } catch (e) {
      emit(TabState.failure(e.toString()));
    }
  }

  Future<void> closeAllTabs() async {
    emit(const TabState.loading());
    try {
      await closeAllTabsUsecase();
      emit(const TabState.success([]));
    } catch (e) {
      emit(TabState.failure(e.toString()));
    }
  }


  Future<void> initTabs(int grid) async {
    emit(const TabState.loading());
    try {
      final maxTabs = grid * grid;
      final currentTabs = await getTabsUsecase();
      final tabs = <TabEntity>[];

      for (int i = 1; i <= maxTabs; i++) {
        final oldTab = currentTabs.firstWhereOrNull((t) => t.id == i);
        if (oldTab != null) {
          tabs.add(oldTab.copyWith(isLocked: i == 1 ? false : true));
        } else {
          final tab = TabEntity(
            id: i,
            thumbnail: Uint8List(0),
            url: "",
            title: "",
            isLocked: i == 1 ? false : true,
          );
          addTabUsecase(tab);
          tabs.add(tab);
        }
      }

      emit(TabState.success(tabs));
    } catch (e) {
      emit(TabState.failure("Error $e"));
    }
  }
  Future<void> setGrid(int grid) async {
    emit(TabState.setGrid(grid));
  }




  
  Future<void> addOrUpdateTab(
  int id, {
  required Uint8List thumbnail,
  required String url,
  required String title,
  }) async {
    emit(const TabState.loading());
    try {
      final tabs = await getTabsUsecase();
      final existingTab = tabs.firstWhereOrNull((t) => t.id == id);


      if (existingTab == null) {
        // chưa có -> tạo mới nhưng vẫn giữ id cố định
        final newTab = TabEntity(
          id: id,
          thumbnail: thumbnail,
          url: url,
          title: title,
          isLocked: false,
        );
        addTabUsecase(newTab);
      } else {
        // update tab
        await updateTabCurrentUsecase(
          id,
          thumbnail: thumbnail,
          url: url,
          title: title,
        );
      }

      final updatedTabs = await getTabsUsecase();
      emit(TabState.success(updatedTabs));
    } catch (e) {
      emit(TabState.failure(e.toString()));
    }
  }

}
