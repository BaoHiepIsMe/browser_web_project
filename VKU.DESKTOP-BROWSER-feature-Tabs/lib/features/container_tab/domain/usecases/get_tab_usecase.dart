import '../entities/tab_entity.dart';
import '../repositories/tab_repository.dart';

class GetTabs {
  final TabRepository repository;
  GetTabs(this.repository);

  Future<List<TabEntity>> call() async {
    return await repository.getTabs();
  }
}
