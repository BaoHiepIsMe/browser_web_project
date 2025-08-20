import '../repositories/tab_repository.dart';

class SetGridLayout {
  final TabRepository repository;
  SetGridLayout(this.repository);

  void call(int count) {
    repository.setGridCount(count);
  }
}
