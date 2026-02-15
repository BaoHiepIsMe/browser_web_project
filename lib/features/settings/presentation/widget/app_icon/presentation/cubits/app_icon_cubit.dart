import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_app_icons.dart';
import '../../domain/usecases/change_app_icon.dart';
import '../../domain/usecases/get_current_app_icon_alias.dart';
import 'app_icon_state.dart';

class AppIconCubit extends Cubit<AppIconState> {
  final GetAppIcons getAppIcons;
  final ChangeAppIcon changeAppIcon;
  final GetCurrentAppIconAlias getCurrentAppIconAlias;

  AppIconCubit({
    required this.getAppIcons,
    required this.changeAppIcon,
    required this.getCurrentAppIconAlias,
  }) : super(AppIconState.initial());

  Future<void> loadIcons() async {
    emit(state.copyWith(isLoading: true, clearError: true));
    try {
      final iconsFuture = getAppIcons();
      final aliasFuture = getCurrentAppIconAlias();

      final icons = await iconsFuture;
      final currentAlias = await aliasFuture;

      emit(state.copyWith(
        icons: icons,
        currentAlias: currentAlias,
        isLoading: false,
      ));
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  Future<void> selectIcon(String alias) async {
    if (alias == state.currentAlias) return;
    emit(state.copyWith(isLoading: true, clearError: true));
    try {
      await changeAppIcon(alias);
      emit(state.copyWith(currentAlias: alias, isLoading: false));
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }
}
