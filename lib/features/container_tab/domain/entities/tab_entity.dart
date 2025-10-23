import 'dart:typed_data';

class TabEntity {
  final int id;
  final Uint8List thumbnail;
  final String title;
  final String url;
  final bool isLocked;
  final bool isPinned;

  TabEntity({
    required this.id,
    required this.thumbnail,
    required this.title,
    required this.url,
    this.isLocked = false,
    this.isPinned = false,
  });

  TabEntity copyWith({
    int? id,
    Uint8List? thumbnail,
    String? title,
    String? url,
    bool? isLocked,
    bool? isPinned,
  }) {
    return TabEntity(
      id: id ?? this.id,
      thumbnail: thumbnail ?? this.thumbnail,
      title: title ?? this.title,
      url: url ?? this.url,
      isLocked: isLocked ?? this.isLocked,
      isPinned: isPinned ?? this.isPinned,
    );
  }
}
