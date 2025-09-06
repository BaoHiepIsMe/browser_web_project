import 'package:browser_web_project/features/homepage/data/datasource/homepage_data_source.dart';
import 'package:browser_web_project/features/homepage/data/model/homepage_model.dart';
import 'package:browser_web_project/features/homepage/domain/entities/home_page_entity.dart';
import 'package:browser_web_project/features/homepage/domain/repositories/set_homepage_repository.dart';

class SetHomepageRepositoryImpl implements SetHomePageRepository{
  final HomepageDataSource localDataSource;

  SetHomepageRepositoryImpl(this.localDataSource);

  
  @override
  Future<void> setHomePage(HomePageEntity url) async{
    final homepageModel = HomePageModel.fromEntity(url);
    await localDataSource.addHomePage(homepageModel);
  }

  @override
  Future<void> deleteHomePage() async{
    await localDataSource.deleteHomePage();
    }
  
  @override
  Future<String> getHomePage() async {
    return await localDataSource.getHomePage();
  }
  

}