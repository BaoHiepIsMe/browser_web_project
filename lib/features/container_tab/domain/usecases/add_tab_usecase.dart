import '../entities/tab_entity.dart';
import '../repositories/tab_repository.dart';

class AddTab {
  final TabRepository repository;
  AddTab(this.repository);

  Future<void> call(TabEntity tab) async {
    return await repository.addTab(tab);
  }
}
