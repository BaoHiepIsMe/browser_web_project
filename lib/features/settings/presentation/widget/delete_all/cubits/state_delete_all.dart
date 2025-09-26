// delete_all_state.dart
enum DeleteAllStatus { idle, loading, success, failure }

class DeleteAllState {
  final DeleteAllStatus status;
  final String? error;

  const DeleteAllState({
    this.status = DeleteAllStatus.idle,
    this.error,
  });

  DeleteAllState copyWith({
    DeleteAllStatus? status,
    String? error,
  }) {
    return DeleteAllState(
      status: status ?? this.status,
      error: error,
    );
  }
}
