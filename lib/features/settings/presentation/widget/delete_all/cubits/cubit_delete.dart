// delete_all_cubit.dart
import 'package:browser_web_project/features/settings/presentation/widget/delete_all/cubits/state_delete_all.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DeleteAllCubit extends Cubit<DeleteAllState> {
  DeleteAllCubit() : super(const DeleteAllState());

  Future<void> deleteAll() async {
    emit(state.copyWith(status: DeleteAllStatus.loading));
    try {
      final sp = await SharedPreferences.getInstance();
      await sp.clear();
      try{
         await CookieManager.instance().deleteAllCookies();
        await WebStorageManager.instance().deleteAllData();
      }catch(e){
          print("Lỗi khi xóa dữ liệu: $e");
      }
      emit(state.copyWith(status: DeleteAllStatus.success));
    } catch (e) {
      emit(state.copyWith(
        status: DeleteAllStatus.failure,
        error: e.toString(),
      ));
    }
  }
}
