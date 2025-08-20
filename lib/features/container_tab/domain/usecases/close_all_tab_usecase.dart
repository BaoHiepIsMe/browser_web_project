import '../repositories/tab_repository.dart';

class CloseAllTabUsecase {
  final TabRepository repository;
  CloseAllTabUsecase(this.repository);

  void call() {
    repository.closeAll();
  }
}
