import 'package:browser_web_project/features/container_tab/domain/entities/tab_entity.dart';

import '../repositories/tab_repository.dart';

class AddTab {
  final TabRepository repository;
  AddTab(this.repository);

  void call(TabEntity tab) {
    repository.addTab(tab);
  }
}
