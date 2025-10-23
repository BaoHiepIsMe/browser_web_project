import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../domain/repositories/delete_repository.dart';

class DeleteRepositoryImpl implements DeleteRepository {
  @override
  Future<void> deleteAllData() async {
    final sp = await SharedPreferences.getInstance();
    await sp.clear();

    try {
      await CookieManager.instance().deleteAllCookies();
      await WebStorageManager.instance().deleteAllData();
    } catch (e) {
      print("Lỗi khi xóa dữ liệu: $e");
      rethrow;
    }
  }
}
