import 'dart:typed_data';
import 'dart:convert';
import '../../domain/entities/tab_entity.dart';

class TabModel extends TabEntity {
  TabModel({
    required int id,
    required Uint8List thumbnail,
    required String title,
    required String url,
    bool isLocked = false,
  }) : super(
          id: id,
          thumbnail: thumbnail,
          title: title,
          url: url,
          isLocked: isLocked,
        );
  
  factory TabModel.fromJson(Map<String, dynamic> json) {
    return TabModel(
      id: json['id'] as int,
      thumbnail: base64Decode(json['thumbnail'] as String),
      title: json['title'] as String,
      url: json['url'] as String? ??"",
      isLocked: json['isLocked'] as bool? ?? false,
    );
  }


  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'thumbnail': base64Encode(thumbnail),
      'title': title,
      'url': url,
      'isLocked': isLocked,
    };
  }

}
