import '../entities/search_engine.dart';

abstract class SearchEngineRepository {
  Future<List<SearchEngine>> getEngines();
  Future<SearchEngine> getCurrentEngine();
  Future<void> saveCurrentEngine(String url);
}
