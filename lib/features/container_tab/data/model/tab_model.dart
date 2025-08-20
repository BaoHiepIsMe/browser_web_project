import '../../domain/entities/tab_entity.dart';

class TabModel extends TabEntity {
  TabModel({
    required int id, 
    required String title, 
    bool isLocked = false})
      : super(
        id: id, 
        title: title, 
        isLocked: isLocked);

  factory TabModel.fromEntity(TabEntity entity) {
    return TabModel(
      id: entity.id, 
      title: entity.title, 
      isLocked: entity.isLocked);
  }
}
