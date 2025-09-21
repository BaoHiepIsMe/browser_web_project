import 'dart:typed_data';

class TabEntity {
  final int id;
  final Uint8List thumbnail;
  final String title;
  final String url;
  final bool isLocked;

  TabEntity({
    required this.id,
    required this.thumbnail,
    required this.title,
    required this.url,
    this.isLocked = false,
  });

  TabEntity copyWith({
    int? id,
    Uint8List? thumbnail,
    String? title,
    String? url,
    bool? isLocked,
  }) {
    return TabEntity(
      id: id ?? this.id,
      thumbnail: thumbnail ?? this.thumbnail,
      title: title ?? this.title,
      url: url ?? this.url,
      isLocked: isLocked ?? this.isLocked,
    );
  }
}
