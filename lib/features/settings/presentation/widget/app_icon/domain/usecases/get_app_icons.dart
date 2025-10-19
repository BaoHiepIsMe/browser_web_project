import '../repositories/app_icon_repository.dart';
import '../entities/app_icon.dart';

class GetAppIcons {
  final AppIconRepository repository;
  GetAppIcons(this.repository);

  Future<List<AppIcon>> call() => repository.getAvailableIcons();
}
