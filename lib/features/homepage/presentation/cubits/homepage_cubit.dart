import 'package:browser_web_project/features/homepage/domain/entities/home_page_entity.dart';
import 'package:browser_web_project/features/homepage/domain/usecase/delete_homepage_usecase.dart';
import 'package:browser_web_project/features/homepage/domain/usecase/get_homepage_usecase.dart';
import 'package:browser_web_project/features/homepage/domain/usecase/set_homepage_usecase.dart';
import 'package:browser_web_project/features/homepage/presentation/cubits/homepage_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomepageCubit extends Cubit<HomepageState> {
  final SetHomepageUsecase setHomepage;
  final DeleteHomepageUsecase deleteHomepage;
  final GetHomepageUsecase getHomepage;

  HomepageCubit({
    required this.setHomepage,
    required this.deleteHomepage,
    required this.getHomepage,
  }) : super(const HomepageState.initial());

  Future<void> loadHomepage() async {
    emit(const HomepageState.loading());
    try {
      final homepage = await getHomepage(); // luôn là String
      emit(HomepageState.loaded(homepage));
    } catch (e) {
      emit(HomepageState.error(e.toString()));
    }
  }

  Future<void> saveHomepage(HomePageEntity url) async {
    emit(const HomepageState.loading());
    try {
      await deleteHomepage();
      await setHomepage(url);
      emit(HomepageState.loaded(url.url));
    } catch (e) {
      emit(HomepageState.error(e.toString()));
    }
  }

  Future<void> removeHomepage() async {
    emit(const HomepageState.loading());
    try {
      await deleteHomepage();
      emit(const HomepageState.loaded("https://www.google.com"));
    } catch (e) {
      emit(HomepageState.error(e.toString()));
    }
  }
}
