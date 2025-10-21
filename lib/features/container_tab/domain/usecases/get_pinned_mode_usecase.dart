import 'package:browser_web_project/features/container_tab/domain/repositories/tab_repository.dart';

class GetPinnedModeUsecase {
  final TabRepository repository;
  GetPinnedModeUsecase(this.repository);

  Future<bool> call() async{
    return await repository.getPinnedMode();
  }
}