import '../repositories/tab_repository.dart';

class GetGridLayout {
  final TabRepository repository;
  GetGridLayout(this.repository);

  int call() => repository.getGridCount();
}
