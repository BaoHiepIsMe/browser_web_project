import 'package:browser_web_project/features/homepage/domain/entities/home_page_entity.dart';
import 'package:browser_web_project/features/homepage/domain/repositories/set_homepage_repository.dart';

class SetHomepageUsecase {
  SetHomePageRepository repository;

  SetHomepageUsecase(this.repository);

  Future<void> call(HomePageEntity homepage) async {
    return await repository.setHomePage(homepage);
  }
}
