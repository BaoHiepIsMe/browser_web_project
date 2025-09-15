import '../repositories/tab_repository.dart';

class CloseTab {
  final TabRepository repository;
  CloseTab(this.repository);

  Future<void> call(int id) async {
    return await repository.closeTab(id);
  }
}
