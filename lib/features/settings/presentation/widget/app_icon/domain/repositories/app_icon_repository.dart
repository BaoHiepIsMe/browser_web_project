import '../entities/app_icon.dart';

abstract class AppIconRepository {
  Future<List<AppIcon>> getAvailableIcons();
  Future<void> changeIcon(String alias);
  Future<String> currentIconAlias();
}
