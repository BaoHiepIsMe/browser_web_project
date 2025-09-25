import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'app_icon_state.dart';

class AppIconCubit extends Cubit<AppIconState> {
  AppIconCubit() : super(AppIconState.initial());

  static const _channel = MethodChannel("app_icon_channel");

  void loadAppIcons() {
    emit(state.copyWith(isLoading: true, clearError: true));
    try {
      final list = <AppIcon>[
        AppIcon(title: "Default",     image: "images/app_icon_default.png",      alias: "IconDefault"),
        AppIcon(title: "Grey",        image: "images/app_icon_grey.png",         alias: "IconGrey"),
        AppIcon(title: "Blue",        image: "images/app_icon_blue.png",         alias: "IconBlue"),
        AppIcon(title: "Green",       image: "images/app_icon_green.png",        alias: "IconGreen"),
        AppIcon(title: "GreenBlue",   image: "images/app_icon_green_blue.png",   alias: "IconGreenBlue"),
        AppIcon(title: "PinkPurple",  image: "images/app_icon_pink.png",         alias: "IconPinkPurple"),
        AppIcon(title: "Red-Orange",  image: "images/app_icon_orange_red.png",   alias: "IconRed"),
        AppIcon(title: "YellowGreen", image: "images/app_icon_green_yellow.png", alias: "IconYellowGreen"),
        AppIcon(title: "YellowWhite", image: "images/app_icon_yellow_white.png", alias: "IconYellowWhite"),
      ];

      emit(state.copyWith(icons: list, isLoading: false));
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  Future<void> changeIcon(String alias) async {
    if (alias == state.currentAlias) return;
    emit(state.copyWith(isLoading: true, clearError: true));
    try {
      await _channel.invokeMethod("changeIcon", {"alias": alias});
      emit(state.copyWith(currentAlias: alias, isLoading: false));
    } on PlatformException catch (e) {
      emit(state.copyWith(isLoading: false, error: e.message ?? e.code));
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }
}