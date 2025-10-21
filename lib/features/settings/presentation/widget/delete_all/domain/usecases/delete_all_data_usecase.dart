import '../repositories/delete_repository.dart';

class DeleteAllDataUseCase {
  final DeleteRepository repository;

  DeleteAllDataUseCase(this.repository);

  Future<void> call() async {
    await repository.deleteAllData();
  }
}
