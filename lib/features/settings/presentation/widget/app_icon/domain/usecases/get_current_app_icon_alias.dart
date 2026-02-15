import '../repositories/app_icon_repository.dart';

class GetCurrentAppIconAlias {
  final AppIconRepository repository;
  GetCurrentAppIconAlias(this.repository);

  Future<String> call() => repository.currentIconAlias();
}
