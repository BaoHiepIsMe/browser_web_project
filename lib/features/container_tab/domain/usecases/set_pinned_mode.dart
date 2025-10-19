import 'package:browser_web_project/features/container_tab/domain/repositories/tab_repository.dart';

class SetPinnedMode {
  final TabRepository repository;
  SetPinnedMode(this.repository);

  Future<void> call(bool isPinned) async {
    return await repository.setPinnedMode(isPinned);
  }
}