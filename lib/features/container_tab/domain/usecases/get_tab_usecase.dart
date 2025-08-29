import 'package:browser_web_project/features/container_tab/domain/entities/tab_entity.dart';
import 'package:browser_web_project/features/container_tab/domain/repositories/tab_repository.dart';

class GetTabs {
  final TabRepository repository;
  GetTabs(this.repository);

  Future<List<TabEntity>> call() async {
    return await repository.getTabs();
  }
}

