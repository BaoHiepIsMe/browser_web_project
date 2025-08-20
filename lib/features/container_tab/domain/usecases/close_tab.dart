import '../repositories/tab_repository.dart';

class CloseTab {
  final TabRepository repository;
  CloseTab(this.repository);

  void call(int id) {
    repository.closeTab(id);
  }
}
