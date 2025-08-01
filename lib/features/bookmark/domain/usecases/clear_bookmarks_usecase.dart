import '../repositories/bookmark_repository.dart';

class ClearBookmarksUseCase {
  final BookmarkRepository repository;

  ClearBookmarksUseCase(this.repository);

  Future<void> call() {
    return repository.clearAll();
  }
}
