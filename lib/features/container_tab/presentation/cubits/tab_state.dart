
import 'package:browser_web_project/features/container_tab/domain/entities/tab_entity.dart';

abstract class TabState {}

class TabInitial extends TabState {}

class TabLoaded extends TabState {
  final List<TabEntity> tabs;
  final int gridCount;

  TabLoaded({required this.tabs, required this.gridCount});

  TabLoaded copyWith({
    List<TabEntity>? tabs,
    int? gridCount,
  }) {
    return TabLoaded(
      tabs: tabs ?? this.tabs,
      gridCount: gridCount ?? this.gridCount,
    );
  }
}
