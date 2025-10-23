import 'package:browser_web_project/features/settings/presentation/widget/search_engine/data/datasources/search_engine_local_data_source.dart';
import 'package:browser_web_project/features/settings/presentation/widget/search_engine/domain/entities/search_engine.dart';
import 'package:browser_web_project/features/settings/presentation/widget/search_engine/domain/repositories/search_engine_repository.dart';

class SearchEngineRepositoryImpl implements SearchEngineRepository {
  final SearchEngineLocalDataSource localDataSource;
  static const String _defaultEngineUrl = "https://www.google.com/search?q=%s";

  SearchEngineRepositoryImpl(this.localDataSource);

  final List<SearchEngine> _defaultEngines = [
    SearchEngine(name: "Google", url: "https://www.google.com/search?q=%s"),
    SearchEngine(name: "Bing", url: "https://www.bing.com/search?q=%s"),
    SearchEngine(name: "DuckDuckGo", url: "https://duckduckgo.com/?q=%s"),
    SearchEngine(name: "Yahoo", url: "https://search.yahoo.com/search?p=%s"),
    SearchEngine(name: "Baidu", url: "https://www.baidu.com/s?wd=%s"),
    SearchEngine(name: "Ecosia", url: "https://www.ecosia.org/search?q=%s"),
  ];

  @override
  Future<List<SearchEngine>> getEngines() async => _defaultEngines;

  @override
  Future<SearchEngine> getCurrentEngine() async {
    final stored = await localDataSource.loadEngine();
    final resolved = stored ?? _defaultEngineUrl;
    return _defaultEngines.firstWhere(
      (e) => e.url == resolved,
      orElse: () => SearchEngine(name: "Custom", url: resolved),
    );
  }

  @override
  Future<void> saveCurrentEngine(String url) async {
    await localDataSource.saveEngine(url);
  }
}
