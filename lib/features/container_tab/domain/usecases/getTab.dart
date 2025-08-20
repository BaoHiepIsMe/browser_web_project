import '../entities/tab_entity.dart';
import '../repositories/tab_repository.dart';

class GetTabs {
  final TabRepository repository;
  GetTabs(this.repository);

  List<TabEntity> call() => repository.getTabs();
}
