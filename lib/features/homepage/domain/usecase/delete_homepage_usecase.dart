import 'package:browser_web_project/features/homepage/domain/repositories/set_homepage_repository.dart';

class DeleteHomepageUsecase {
  SetHomePageRepository repository;

  DeleteHomepageUsecase(this.repository);

  Future<void> call() async {
    return await repository.deleteHomePage();
  }
}
