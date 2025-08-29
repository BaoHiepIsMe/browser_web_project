import 'package:browser_web_project/features/container_tab/domain/entities/tab_entity.dart';
import 'package:browser_web_project/features/container_tab/domain/repositories/tab_repository.dart';


class AddTab {
  final TabRepository repository;
  AddTab(this.repository);

  void call(TabEntity tab)async {
    return await repository.addTab(tab);
  }
}
