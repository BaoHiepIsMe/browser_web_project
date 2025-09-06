import 'package:browser_web_project/features/homepage/domain/entities/home_page_entity.dart';

abstract class SetHomePageRepository{
   Future<void> setHomePage(HomePageEntity url);
   Future<void> deleteHomePage();
   Future<String> getHomePage(); 
}