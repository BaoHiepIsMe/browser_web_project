import 'package:browser_web_project/features/settings/presentation/widget/app_icon/data/datasources/app_icon_data_source.dart';
import 'package:browser_web_project/features/settings/presentation/widget/app_icon/domain/entities/app_icon.dart';
import 'package:browser_web_project/features/settings/presentation/widget/app_icon/domain/repositories/app_icon_repository.dart';

class AppIconRepositoryImpl implements AppIconRepository {
  final AppIconDataSource dataSource;

  AppIconRepositoryImpl(this.dataSource);

  @override
  Future<List<AppIcon>> getAvailableIcons() async {
    return const [
      AppIcon(title: "Default",     image: "images/app_icon_default.png",      alias: "IconDefault"),
      AppIcon(title: "Grey",        image: "images/app_icon_grey.png",         alias: "IconGrey"),
      AppIcon(title: "Blue",        image: "images/app_icon_blue.png",         alias: "IconBlue"),
      AppIcon(title: "Green",       image: "images/app_icon_green.png",        alias: "IconGreen"),
      AppIcon(title: "GreenBlue",   image: "images/app_icon_green_blue.png",   alias: "IconGreenBlue"),
      AppIcon(title: "PinkPurple",  image: "images/app_icon_pink.png",         alias: "IconPinkPurple"),
      AppIcon(title: "Red-Orange",  image: "images/app_icon_orange_red.png",   alias: "IconRed"),
      AppIcon(title: "YellowGreen", image: "images/app_icon_green_yellow.png", alias: "IconYellowGreen"),
      AppIcon(title: "YellowWhite", image: "images/app_icon_yellow_white.png", alias: "IconYellowWhite"),
    ];
  }

  @override
  Future<void> changeIcon(String alias) async {
    await dataSource.changeIcon(alias);
  }
}
