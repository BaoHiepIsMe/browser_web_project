import '../repositories/bookmark_repository.dart';

class RemoveBookmarkUseCase {
  final BookmarkRepository repository;

  RemoveBookmarkUseCase(this.repository);

  Future<void> call(String url) {
    return repository.removeBookmark(url);
  }
}
