import 'package:flutter/services.dart';

abstract class AppIconDataSource {
  Future<void> changeIcon(String alias);
}

class AppIconDataSourceImpl implements AppIconDataSource {
  static const _channel = MethodChannel("app_icon_channel");

    @override
  Future<void> changeIcon(String alias) async {
    try {
      final result = await _channel.invokeMethod("changeIcon", {"alias": alias});
      print("Icon changed successfully: $result");
    } on PlatformException catch (e) {
      print("Platform Exception: ${e.code} - ${e.message}");
      rethrow;
    } catch (e) {
      print("Error changing icon: $e");
      rethrow;
    }
  }
}
