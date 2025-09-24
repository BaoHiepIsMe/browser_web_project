import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/browser_entity.dart';
import '../../domain/usecases/get_browser_info_usecase.dart';
import '../../domain/usecases/set_zoom_level_usecase.dart';
import '../../domain/usecases/update_browser_state_usecase.dart';
import '../../domain/usecases/navigate_to_url_usecase.dart';

part 'browser_state.dart';
part 'browser_cubit.freezed.dart';

class BrowserCubit extends Cubit<BrowserState> {
  final GetBrowserInfoUseCase getBrowserInfo;
  final SetZoomLevelUseCase setZoomLevel;
  final UpdateBrowserStateUseCase updateBrowserState;
  final NavigateToUrlUseCase navigateToUrl;

  BrowserCubit({
    required this.getBrowserInfo,
    required this.setZoomLevel,
    required this.updateBrowserState,
    required this.navigateToUrl,
  }) : super(const BrowserState.initial());

  Future<void> loadBrowserInfo() async {
    emit(const BrowserState.loading());
    try {
      final browserEntity = await getBrowserInfo();
      emit(BrowserState.loaded(browserEntity));
    } catch (e) {
      emit(BrowserState.error(e.toString()));
    }
  }

  Future<void> updateZoomLevel(double zoomLevel) async {
    try {
      await setZoomLevel(zoomLevel);
      final currentState = state;
      if (currentState is _Loaded) {
        final updatedEntity = currentState.browserEntity.copyWith(
          zoomLevel: zoomLevel,
        );
        emit(BrowserState.loaded(updatedEntity));
        await updateBrowserState(updatedEntity);
      }
    } catch (e) {
      emit(BrowserState.error(e.toString()));
    }
  }

  Future<void> navigateToUrlAction(String url) async {
    try {
      await navigateToUrl(url);
      final currentState = state;
      if (currentState is _Loaded) {
        final updatedEntity = currentState.browserEntity.copyWith(
          url: url.startsWith("http") ? url : "https://$url",
          isLoading: true,
          progress: 0,
        );
        emit(BrowserState.loaded(updatedEntity));
        await updateBrowserState(updatedEntity);
      }
    } catch (e) {
      emit(BrowserState.error(e.toString()));
    }
  }

  Future<void> updateUrl(String url) async {
    try {
      final currentState = state;
      if (currentState is _Loaded) {
        final updatedEntity = currentState.browserEntity.copyWith(url: url);
        emit(BrowserState.loaded(updatedEntity));
        await updateBrowserState(updatedEntity);
      }
    } catch (e) {
      emit(BrowserState.error(e.toString()));
    }
  }

  Future<void> updateTitle(String title) async {
    try {
      final currentState = state;
      if (currentState is _Loaded) {
        final updatedEntity = currentState.browserEntity.copyWith(title: title);
        emit(BrowserState.loaded(updatedEntity));
        await updateBrowserState(updatedEntity);
      }
    } catch (e) {
      emit(BrowserState.error(e.toString()));
    }
  }

  Future<void> updateLoading(bool isLoading) async {
    try {
      final currentState = state;
      if (currentState is _Loaded) {
        final updatedEntity = currentState.browserEntity.copyWith(
          isLoading: isLoading,
        );
        emit(BrowserState.loaded(updatedEntity));
        await updateBrowserState(updatedEntity);
      }
    } catch (e) {
      emit(BrowserState.error(e.toString()));
    }
  }

  Future<void> updateProgress(int progress) async {
    try {
      final currentState = state;
      if (currentState is _Loaded) {
        final updatedEntity = currentState.browserEntity.copyWith(
          progress: progress,
        );
        emit(BrowserState.loaded(updatedEntity));
        await updateBrowserState(updatedEntity);
      }
    } catch (e) {
      emit(BrowserState.error(e.toString()));
    }
  }

  Future<void> updateCanGoBack(bool canGoBack) async {
    try {
      final currentState = state;
      if (currentState is _Loaded) {
        final updatedEntity = currentState.browserEntity.copyWith(
          canGoBack: canGoBack,
        );
        emit(BrowserState.loaded(updatedEntity));
        await updateBrowserState(updatedEntity);
      }
    } catch (e) {
      emit(BrowserState.error(e.toString()));
    }
  }

  Future<void> updateCanGoForward(bool canGoForward) async {
    try {
      final currentState = state;
      if (currentState is _Loaded) {
        final updatedEntity = currentState.browserEntity.copyWith(
          canGoForward: canGoForward,
        );
        emit(BrowserState.loaded(updatedEntity));
        await updateBrowserState(updatedEntity);
      }
    } catch (e) {
      emit(BrowserState.error(e.toString()));
    }
  }

  Future<void> toggleFullScreen() async {
    try {
      final currentState = state;
      if (currentState is _Loaded) {
        final updatedEntity = currentState.browserEntity.copyWith(
          isFullScreen: !currentState.browserEntity.isFullScreen,
        );
        emit(BrowserState.loaded(updatedEntity));
        await updateBrowserState(updatedEntity);
      }
    } catch (e) {
      emit(BrowserState.error(e.toString()));
    }
  }

  Future<void> goHome() async {
    const homeUrl = 'https://www.google.com';
    await navigateToUrlAction(homeUrl);
  }
}
