import 'package:browser_web_project/features/container_tab/domain/repositories/tab_repository.dart';

class ToggleLock {
  final TabRepository repository;
  ToggleLock(this.repository);

  void call(int id) async{
   return await repository.toggleLock(id);
  }
}
