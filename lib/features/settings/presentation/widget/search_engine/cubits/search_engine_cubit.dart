import 'package:browser_web_project/features/settings/presentation/widget/search_engine/cubits/search_engine_state.dart';
import 'package:browser_web_project/features/settings/presentation/widget/search_engine/storage/search_engine_storage.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SearchEngineCubit extends Cubit<SearchEngineState> {
  SearchEngineCubit() : super(SearchEngineState.initial());

  static const String _defaultEngineUrl = "https://www.google.com/search?q=%s";
  final storage = SearchEngineStorage();

  List<SearchEngine> _buildDefaultEngines() {
    return [
      SearchEngine(name: "Google", url: _defaultEngineUrl),
      SearchEngine(name: "Bing", url: "https://www.bing.com/search?q=%s"),
      SearchEngine(name: "DuckDuckGo", url: "https://duckduckgo.com/?q=%s"),
      SearchEngine(name: "Yahoo", url: "https://search.yahoo.com/search?p=%s"),
      SearchEngine(name: "Baidu", url: "https://www.baidu.com/s?wd=%s"),
      SearchEngine(name: "Ecosia", url: "https://www.ecosia.org/search?q=%s"),
    ];
  }

  Future<void> loadSearchEngines() async {
    emit(state.copyWith(isLoading: true, error: null));
    try {
      final engines = _buildDefaultEngines();

      // Giữ current hiện tại hoặc khôi phục từ storage nếu chưa có
      SearchEngine? current = state.currentEngine;
      if (current == null) {
        final storedUrl = await storage.loadEngine();
        final resolvedUrl = storedUrl ?? _defaultEngineUrl;
        current = engines.firstWhere(
          (e) => e.url == resolvedUrl,
          orElse: () => SearchEngine(name: "Custom", url: resolvedUrl),
        );
        // Nếu là custom và chưa có trong list mặc định -> không thêm để tránh tràn danh sách
      }

      emit(state.copyWith(
        engines: engines,
        currentEngine: current,
        isLoading: false,
      ));
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  Future<void> getCurrentEngine() async {
    emit(state.copyWith(isLoading: true, error: null));
    try {
      final storedUrl = await storage.loadEngine();
      final resolvedUrl = storedUrl ?? _defaultEngineUrl;

      // Đảm bảo luôn có danh sách engines
      final engines = state.engines.isEmpty ? _buildDefaultEngines() : state.engines;

      final current = engines.firstWhere(
        (e) => e.url == resolvedUrl,
        orElse: () => SearchEngine(name: "Custom", url: resolvedUrl),
      );

      emit(state.copyWith(
        engines: engines,
        currentEngine: current,
        isLoading: false,
      ));
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  Future<void> saveCurrentEngine(String url) async {
    emit(state.copyWith(isLoading: true, error: null));
    try {
      await storage.saveEngine(url);

      // Cập nhật danh sách nếu cần
      List<SearchEngine> engines = state.engines.isEmpty ? _buildDefaultEngines() : state.engines;

      SearchEngine current = engines.firstWhere(
        (e) => e.url == url,
        orElse: () => SearchEngine(name: "Custom", url: url),
      );

      emit(state.copyWith(
        engines: engines,
        currentEngine: current,
        isLoading: false,
      ));
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }
}