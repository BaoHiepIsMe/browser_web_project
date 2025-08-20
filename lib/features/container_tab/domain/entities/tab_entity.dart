class TabEntity {
  final int id;
  final String title;
  final bool isLocked;

  TabEntity({
    required this.id,
    required this.title,
    this.isLocked = false,
  });

  TabEntity copyWith({String? title, bool? isLocked}) {
    return TabEntity(
      id: id,
      title: title ?? this.title,
      isLocked: isLocked ?? this.isLocked,
    );
  }
}
