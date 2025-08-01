import '../entities/bookmark_entity.dart';
import '../repositories/bookmark_repository.dart';

class GetBookmarksUseCase {
  final BookmarkRepository repository;

  GetBookmarksUseCase(this.repository);

  Future<List<BookmarkEntity>> call() {
    return repository.getBookmarks();
  }
}
