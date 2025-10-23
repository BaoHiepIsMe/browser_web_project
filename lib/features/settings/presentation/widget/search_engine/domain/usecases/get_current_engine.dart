
import 'package:browser_web_project/features/settings/presentation/widget/search_engine/domain/entities/search_engine.dart';
import 'package:browser_web_project/features/settings/presentation/widget/search_engine/domain/repositories/search_engine_repository.dart';

class GetCurrentEngine {
  final SearchEngineRepository repository;
  GetCurrentEngine(this.repository);

  Future<SearchEngine> call() => repository.getCurrentEngine();
}
