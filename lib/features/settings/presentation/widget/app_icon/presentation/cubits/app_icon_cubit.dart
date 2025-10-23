import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_app_icons.dart';
import '../../domain/usecases/change_app_icon.dart';
import 'app_icon_state.dart';

class AppIconCubit extends Cubit<AppIconState> {
  final GetAppIcons getAppIcons;
  final ChangeAppIcon changeAppIcon;

  AppIconCubit({
    required this.getAppIcons,
    required this.changeAppIcon,
  }) : super(AppIconState.initial());

  Future<void> loadIcons() async {
    emit(state.copyWith(isLoading: true, clearError: true));
    try {
      final icons = await getAppIcons();
      emit(state.copyWith(icons: icons, isLoading: false));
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
