import 'dart:convert';
import '../../domain/entities/tab_entity.dart';

class TabModel extends TabEntity {
  TabModel({
    required super.id,
    required super.thumbnail,
    required super.title,
    required super.url,
    super.isLocked,
    super.isPinned,
  });

  factory TabModel.fromJson(Map<String, dynamic> json) {
    return TabModel(
      id: json['id'] as int,
      thumbnail: base64Decode(json['thumbnail'] as String),
      title: json['title'] as String,
      url: json['url'] as String? ?? "",
      isLocked: json['isLocked'] as bool? ?? false,
      isPinned: json['isPinned'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'thumbnail': base64Encode(thumbnail),
      'title': title,
      'url': url,
      'isLocked': isLocked,
      'isPinned': isPinned,
    };
  }
}
