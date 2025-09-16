import '../repositories/tab_repository.dart';

class CloseAllTabs {
  final TabRepository repository;
  CloseAllTabs(this.repository);

  Future<void> call() async {
    return await repository.closeAllTabs();
  }
}
