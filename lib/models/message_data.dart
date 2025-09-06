
import 'package:flutter/foundation.dart';

@immutable
class MessageData {

  dynamic id;
  dynamic authorId;
  dynamic text;
  dynamic type;
  dynamic createdAt;
  dynamic updatedAt;

  MessageData({
    required this.id,
    required this.authorId,
    required this.text,
    required this.type,
    required this.createdAt,
    required this.updatedAt,
  });

  factory MessageData.fromJson(Map<String,dynamic> json) => MessageData(
    id: json['id'] as dynamic,
    authorId: json['authorId'] as dynamic,
    text: json['text'] as dynamic,
    type: json['type'] as dynamic,
    createdAt: json['createdAt'] as dynamic,
    updatedAt: json['updatedAt'] as dynamic,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'authorId': authorId,
    'text': text,
    'type': type,
    'createdAt': createdAt,
    'updatedAt': updatedAt,
  };

}
