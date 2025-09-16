import '../repositories/tab_repository.dart';

class ToggleLock {
  final TabRepository repository;
  ToggleLock(this.repository);

  Future<void> call(int id) async {
    return await repository.toggleLock(id);
  }
}
