import '../repositories/app_icon_repository.dart';

class ChangeAppIcon {
  final AppIconRepository repository;
  ChangeAppIcon(this.repository);

  Future<void> call(String alias) => repository.changeIcon(alias);
}
