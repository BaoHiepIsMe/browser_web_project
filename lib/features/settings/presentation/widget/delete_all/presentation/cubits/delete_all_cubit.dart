import 'package:browser_web_project/features/settings/presentation/widget/delete_all/domain/usecases/delete_all_data_usecase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'delete_all_state.dart';

class DeleteAllCubit extends Cubit<DeleteAllState> {
  final DeleteAllDataUseCase deleteAllDataUseCase;

  DeleteAllCubit(this.deleteAllDataUseCase)
      : super(const DeleteAllState());

  Future<void> deleteAll() async {
    emit(state.copyWith(status: DeleteAllStatus.loading));

    try {
      await deleteAllDataUseCase();
      emit(state.copyWith(status: DeleteAllStatus.success));
    } catch (e) {
      emit(state.copyWith(
        status: DeleteAllStatus.failure,
        error: e.toString(),
      ));
    }
  }
}
