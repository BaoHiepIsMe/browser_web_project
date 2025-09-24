import 'package:browser_web_project/features/homepage/domain/repositories/set_homepage_repository.dart';

class GetHomepageUsecase {
  SetHomePageRepository repository;
  GetHomepageUsecase(this.repository);
  Future<String> call() async {
    return await repository.getHomePage();
  }
}
