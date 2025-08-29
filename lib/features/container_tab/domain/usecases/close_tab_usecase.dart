import 'package:browser_web_project/features/container_tab/domain/repositories/tab_repository.dart';

class CloseTab {
  final TabRepository repository;
  CloseTab(this.repository);

  void call(int id) async {
    return await repository.closeTab(id);
  }
}
