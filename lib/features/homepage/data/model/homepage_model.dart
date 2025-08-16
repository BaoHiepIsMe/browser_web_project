
import 'package:browser_web_project/features/homepage/domain/entities/home_page_entity.dart';

class HomePageModel extends HomePageEntity {
  const HomePageModel({
    required super.url,
  });

  factory HomePageModel.fromJson(Map<String, dynamic> json) {
    return HomePageModel(
      url: json['url'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'url': url,
    };
  }

  factory HomePageModel.fromEntity(HomePageEntity entity) {
    return HomePageModel(
      url: entity.url,
    );
  }
} 