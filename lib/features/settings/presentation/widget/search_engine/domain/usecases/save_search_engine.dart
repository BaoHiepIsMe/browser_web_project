import '../repositories/search_engine_repository.dart';

class SaveSearchEngine {
  final SearchEngineRepository repository;
  SaveSearchEngine(this.repository);

  Future<void> call(String url) => repository.saveCurrentEngine(url);
}
