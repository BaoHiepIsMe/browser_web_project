import 'package:browser_web_project/features/homepage/data/datasource/homepage_data_source.dart';
import 'package:browser_web_project/features/homepage/domain/entities/home_page_entity.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomepageDataSourceImpl implements HomepageDataSource {
  @override
  Future<void> addHomePage(HomePageEntity url) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("url_HomePage", url.url);
  }

  @override
  Future<void> deleteHomePage() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove("url_HomePage");
  }

  @override
  Future<String> getHomePage() async {
    final prefs = await SharedPreferences.getInstance();
    final url = prefs.getString("url_HomePage");
    return url ?? "https://www.google.com";
  }
}
