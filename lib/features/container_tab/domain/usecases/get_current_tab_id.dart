import 'package:browser_web_project/features/container_tab/domain/repositories/tab_repository.dart';

class GetCurrentTabId {
  final TabRepository repository;
  GetCurrentTabId(this.repository);
  Future<int?> call() async {
    return await repository.getCurrentTabId();
  }
}