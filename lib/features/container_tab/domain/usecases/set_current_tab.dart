import 'package:browser_web_project/features/container_tab/domain/repositories/tab_repository.dart';

class SetCurrentTab {
  final TabRepository repository;
  SetCurrentTab(this.repository);

  Future<void> call(int id) async{
    return await repository.setCurrentTab(id);
  }
}