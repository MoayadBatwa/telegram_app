// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ChatModel _$ChatModelFromJson(Map<String, dynamic> json) => _ChatModel(
  id: json['id'] as String,
  name: json['name'] as String,
  lastMessage: json['lastMessage'] as String,
  time: json['time'] as String,
  avatarUrl: json['avatarUrl'] as String,
  unreadCount: (json['unreadCount'] as num?)?.toInt() ?? 0,
  isRead: json['isRead'] as bool? ?? true,
);

Map<String, dynamic> _$ChatModelToJson(_ChatModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'lastMessage': instance.lastMessage,
      'time': instance.time,
      'avatarUrl': instance.avatarUrl,
      'unreadCount': instance.unreadCount,
      'isRead': instance.isRead,
    };
