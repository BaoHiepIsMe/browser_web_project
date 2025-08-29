import 'dart:typed_data';

import 'package:browser_web_project/features/container_tab/domain/repositories/tab_repository.dart';

class UpdateTabCurrentUsecase {
  final TabRepository repository;
  UpdateTabCurrentUsecase(this.repository);

  Future<void> call(
    int id, {
    required Uint8List thumbnail,
    required String url,
    required String title,
  }) async {
    return await repository.updateTabCurrent(
      id,
      thumbnail: thumbnail,
      url: url,
      title: title,
    );
  }
}
