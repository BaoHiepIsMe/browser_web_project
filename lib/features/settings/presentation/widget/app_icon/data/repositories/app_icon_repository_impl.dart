import 'package:browser_web_project/features/settings/presentation/widget/app_icon/data/datasources/app_icon_data_source.dart';
import 'package:browser_web_project/features/settings/presentation/widget/app_icon/domain/entities/app_icon.dart';
import 'package:browser_web_project/features/settings/presentation/widget/app_icon/domain/repositories/app_icon_repository.dart';

class AppIconRepositoryImpl implements AppIconRepository {
  final AppIconDataSource dataSource;

  AppIconRepositoryImpl(this.dataSource);

  @override
  Future<List<AppIcon>> getAvailableIcons() async {
    return const [
      AppIcon(title: "Default",       image: "images/ic_launcher.png",              alias: "IconDefault"),
      AppIcon(title: "Dark Purple",   image: "images/ic_launcher_dark_purple.png",  alias: "IconDarkPurple"),
      AppIcon(title: "Emerald Green", image: "images/ic_launcher_emerald_green.png",alias: "IconEmeraldGreen"),
      AppIcon(title: "Emerald Pink",  image: "images/ic_launcher_emerald_pink.png", alias: "IconEmeraldPink"),
      AppIcon(title: "Green",         image: "images/ic_launcher_green.png",        alias: "IconGreen"),
      AppIcon(title: "Light Blue",    image: "images/ic_launcher_light_blue.png",   alias: "IconLightBlue"),
      AppIcon(title: "Light Green",   image: "images/ic_launcher_light_green.png",  alias: "IconLightGreen"),
      AppIcon(title: "Orange",        image: "images/ic_laucher_orange.png",        alias: "IconOrange"),
      AppIcon(title: "Pink",          image: "images/ic_launcher_pink.png",         alias: "IconPink"),
      AppIcon(title: "Purple",        image: "images/ic_launcher_purple.png",       alias: "IconPurple"),
      AppIcon(title: "Purple Pink",   image: "images/ic_launcher_purple_pink.png",  alias: "IconPurplePink"),
      AppIcon(title: "Red",           image: "images/ic_laucher_red.png",           alias: "IconRed"),
      AppIcon(title: "Yellow",        image: "images/ic_launcher_yellow.png",       alias: "IconYellow"),
    ];
  }

  @override
  Future<void> changeIcon(String alias) async {
    await dataSource.changeIcon(alias);
  }

  @override
  Future<String> currentIconAlias() {
    return dataSource.currentIconAlias();
  }
}
