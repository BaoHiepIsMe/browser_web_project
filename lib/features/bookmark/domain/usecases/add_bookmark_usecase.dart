import '../entities/bookmark_entity.dart';
import '../repositories/bookmark_repository.dart';

class AddBookmarkUseCase {
  final BookmarkRepository repository;

  AddBookmarkUseCase(this.repository);

  Future<void> call(BookmarkEntity bookmark) {
    return repository.addBookmark(bookmark);
  }
}
