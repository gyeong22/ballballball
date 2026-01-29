// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_message_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ChatMessageListResponseDtoImpl _$$ChatMessageListResponseDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$ChatMessageListResponseDtoImpl(
      data:
          ChatMessageListDataDto.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$ChatMessageListResponseDtoImplToJson(
        _$ChatMessageListResponseDtoImpl instance) =>
    <String, dynamic>{
      'data': instance.data,
    };

_$ChatMessageListDataDtoImpl _$$ChatMessageListDataDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$ChatMessageListDataDtoImpl(
      messages: (json['messages'] as List<dynamic>?)
              ?.map(
                  (e) => ChatMessageItemDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      nextCursor: (json['nextCursor'] as num?)?.toInt(),
      hasNext: json['hasNext'] as bool? ?? false,
    );

Map<String, dynamic> _$$ChatMessageListDataDtoImplToJson(
        _$ChatMessageListDataDtoImpl instance) =>
    <String, dynamic>{
      'messages': instance.messages,
      'nextCursor': instance.nextCursor,
      'hasNext': instance.hasNext,
    };

_$ChatMessageItemDtoImpl _$$ChatMessageItemDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$ChatMessageItemDtoImpl(
      messageId: (json['messageId'] as num).toInt(),
      senderId: (json['senderId'] as num).toInt(),
      content: json['content'] as String,
      type: json['type'] as String,
      createdAt: json['createdAt'] as String,
      senderNickname: json['senderNickname'] as String?,
      senderProfileImage: json['senderProfileImage'] as String?,
    );

Map<String, dynamic> _$$ChatMessageItemDtoImplToJson(
        _$ChatMessageItemDtoImpl instance) =>
    <String, dynamic>{
      'messageId': instance.messageId,
      'senderId': instance.senderId,
      'content': instance.content,
      'type': instance.type,
      'createdAt': instance.createdAt,
      'senderNickname': instance.senderNickname,
      'senderProfileImage': instance.senderProfileImage,
    };

_$ChatMessageBroadcastDtoImpl _$$ChatMessageBroadcastDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$ChatMessageBroadcastDtoImpl(
      messageId: (json['messageId'] as num).toInt(),
      roomId: (json['roomId'] as num).toInt(),
      userId: (json['userId'] as num).toInt(),
      type: json['type'] as String,
      content: json['content'] as String,
      createdAt: json['createdAt'] as String,
    );

Map<String, dynamic> _$$ChatMessageBroadcastDtoImplToJson(
        _$ChatMessageBroadcastDtoImpl instance) =>
    <String, dynamic>{
      'messageId': instance.messageId,
      'roomId': instance.roomId,
      'userId': instance.userId,
      'type': instance.type,
      'content': instance.content,
      'createdAt': instance.createdAt,
    };

_$ChatSendRequestDtoImpl _$$ChatSendRequestDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$ChatSendRequestDtoImpl(
      content: json['content'] as String,
      senderId: (json['senderId'] as num).toInt(),
    );

Map<String, dynamic> _$$ChatSendRequestDtoImplToJson(
        _$ChatSendRequestDtoImpl instance) =>
    <String, dynamic>{
      'content': instance.content,
      'senderId': instance.senderId,
    };
