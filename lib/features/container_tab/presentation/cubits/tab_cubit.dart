import 'package:browser_web_project/features/container_tab/container_tab.dart';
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
  final SetPinnedMode setPinnedModeUsecase;
  final GetPinnedModeUsecase getPinnedModeUsecase;
  final SetCurrentTab setCurrentTabUsecase;
  final GetCurrentTabId getCurrentTabIdUsecase;  

  TabCubit({
    required this.addTabUsecase,
    required this.closeTabUsecase,
    required this.closeAllTabsUsecase,
    required this.getTabsUsecase,
    required this.toggleLockUsecase,
    required this.updateTabCurrentUsecase,
    required this.setPinnedModeUsecase,
    required this.getPinnedModeUsecase,
    required this.setCurrentTabUsecase,
    required this.getCurrentTabIdUsecase,
  }) : super(const TabState.initial());
  //load all tabs
  Future<void> loadTabs() async {
    emit(const TabState.loading());
    try {
      final tabs = await getTabsUsecase();
      emit(TabState.success(tabs));
    } catch (e) {
      emit(TabState.failure(e.toString()));
    }
  }

  // Add a new tab
  Future<void> addTab(TabEntity tab) async {
    emit(const TabState.loading());
    try {
      await addTabUsecase(tab);
      final tabs = await getTabsUsecase();
      emit(TabState.success(tabs));
    } catch (e) {
      emit(TabState.failure(e.toString()));
    }
  }

  // Close a tab by id
  Future<void> closeTab(int id) async {
    emit(const TabState.loading());
    try {
      await closeTabUsecase(id);
      final tabs = await getTabsUsecase();
      emit(TabState.success(tabs));
    } catch (e) {
      emit(TabState.failure(e.toString()));
    }
  }

  // Close all tabs
  Future<void> closeAllTabs() async {
    emit(const TabState.loading());
    try {
      await closeAllTabsUsecase();
      final tabs = await getTabsUsecase();
      emit(TabState.success(tabs));
    } catch (e) {
      emit(TabState.failure(e.toString()));
    }
  }

  // check create tab
  // Future<void> initTabs(int grid) async {
  //   emit(const TabState.loading());
  //   try {
  //     final maxTabs = grid * grid;
  //     final currentTabs = await getTabsUsecase();
  //     final tabs = <TabEntity>[];

  //     for (int i = 1; i <= maxTabs; i++) {
  //       final oldTab = currentTabs.firstWhereOrNull((t) => t.id == i);
  //       if (oldTab != null) {
  //         // Nếu đã có thì giữ nguyên (không ép lock/unlock)
  //         tabs.add(oldTab);
  //       } else {
  //         // Nếu chưa có thì tạo mới với isLocked = false
  //         final tab = TabEntity(
  //           id: i,
  //           thumbnail: Uint8List(0),
  //           url: "",
  //           title: "",
  //           isLocked: false,
  //         );
  //         addTabUsecase(tab);
  //         tabs.add(tab);
  //       }
  //     }

  //     emit(TabState.success(tabs));
  //   } catch (e) {
  //     emit(TabState.failure("Error $e"));
  //   }
  // }
  //switch grid 
  Future<void> initTabs(int grid) async {
    emit(const TabState.loading());
    try {
      final maxTabs = grid * grid;

      // Lấy tất cả tab hiện có
      final currentTabs = await getTabsUsecase();
      final Map<int, TabEntity> mapById = {
        for (final t in currentTabs) t.id: t,
      };

      final List<TabEntity> ordered = <TabEntity>[];

      for (int id = 1; id <= maxTabs; id++) {
        final existing = mapById[id];
        if (existing != null) {
          // Chuẩn hóa: luôn bỏ khóa
          ordered.add(existing.copyWith(isLocked: false));
        } else {
          final placeholder = TabEntity(
            id: id,
            thumbnail: Uint8List(0),
            url: '',
            title: '',
            isLocked: false,
          );
          await addTabUsecase(placeholder);
          ordered.add(placeholder);
        }
      }
      emit(TabState.success(ordered));
    } catch (e) {
      emit(TabState.failure("Error $e"));
    }
  }

  Future<void> setGrid(int newGrid, {int? currentSelectedId}) async {
    try {
      final maxTabs = newGrid * newGrid;

      // nếu UI đang chọn tab có id > maxTabs -> báo cho UI và yêu cầu đóng tab
      if (currentSelectedId != null && currentSelectedId > maxTabs) {
        emit(
          TabState.failure(
            'Grid ${newGrid}x$newGrid chỉ cho phép $maxTabs tabs. Bạn đang ở tab #$currentSelectedId. Vui lòng đóng ít nhất 1 tab hoặc chuyển sang tab có id ≤ $maxTabs trước khi giảm kích thước.',
          ),
        );
        return;
      }
      await initTabs(newGrid);
    } catch (e) {
      emit(TabState.failure("Error $e"));
    }
  }
  //update to Tabs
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
  //switch tab to new tab
  Future<void> switchToTab(int tabId) async {
  await selectTab(tabId); 
  final tabs = await getTabsUsecase();
  emit(TabState.success(tabs));
}

  int? _currentTabId;
  int? get currentTabId => _currentTabId;
  void setCurrentTab(int id) => _currentTabId = id;
  void clearCurrentTab() => _currentTabId = null;
  //restore tabs
  Future<void> togglePinnedMode(bool value) async {
  await setPinnedModeUsecase(value);
      debugPrint("🔍 isPinned value: $value");

}
//load true ?? false
Future<bool> loadPinnedMode() async {
  return await getPinnedModeUsecase();
}
//save id current tabs
Future<void> selectTab(int id) async {
  await setCurrentTabUsecase(id);
  _currentTabId = id;
}
// Lấy tab ID đã lưu từ SharedPreferences
Future<int?> loadSavedTabId() async {
  _currentTabId = await getCurrentTabIdUsecase();
  return _currentTabId;
}

// Lấy URL được lưu theo ID tab từ danh sách tabs trong SharedPreferences
Future<String?> loadUrl(int id) async {
  emit(const TabState.loading());
  try {
    // Lấy danh sách tab từ storage (SharedPreferences)
    final tabs = await getTabsUsecase();
    
    // Tìm tab có id trùng khớp
    final foundTab = tabs.firstWhereOrNull((t) => t.id == id);

    if (foundTab != null && foundTab.url.isNotEmpty) {
      emit(TabState.success(tabs));
      return foundTab.url;  // ✅ Trả về URL đã lưu
    } else {
      emit(const TabState.failure("Không tìm thấy URL của tab này!"));
      return "https://www.google.com";
    }
  } catch (e) {
    emit(TabState.failure(e.toString()));
    return null;
  }
}

}
