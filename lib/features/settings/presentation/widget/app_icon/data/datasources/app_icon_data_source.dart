import 'package:flutter/services.dart';

abstract class AppIconDataSource {
  Future<void> changeIcon(String alias);
}

class AppIconDataSourceImpl implements AppIconDataSource {
  static const _channel = MethodChannel("app_icon_channel");

    @override
  Future<void> changeIcon(String alias) async {
    try {
      print("[AppIcon] iOS changeIcon request -> alias=$alias");
      final result = await _channel.invokeMethod("changeIcon", {"alias": alias});
      print("[AppIcon] iOS changeIcon success -> alias=$alias, result=$result");
    } on PlatformException catch (e) {
      print("[AppIcon] PlatformException changing icon -> alias=$alias, code=${e.code}, message=${e.message}, details=${e.details}");
      rethrow;
    } catch (e) {
      print("[AppIcon] Unknown error changing icon -> alias=$alias, error=$e");
      rethrow;
    }
  }
}
