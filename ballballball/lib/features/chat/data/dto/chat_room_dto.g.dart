// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_room_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ChatRoomListResponseDtoImpl _$$ChatRoomListResponseDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$ChatRoomListResponseDtoImpl(
      data: ChatRoomListDataDto.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$ChatRoomListResponseDtoImplToJson(
        _$ChatRoomListResponseDtoImpl instance) =>
    <String, dynamic>{
      'data': instance.data,
    };

_$ChatRoomListDataDtoImpl _$$ChatRoomListDataDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$ChatRoomListDataDtoImpl(
      rooms: (json['items'] as List<dynamic>?)
              ?.map((e) =>
                  ChatRoomListItemDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      nextCursor: (json['nextCursor'] as num?)?.toInt(),
      hasNext: json['hasNext'] as bool? ?? false,
    );

Map<String, dynamic> _$$ChatRoomListDataDtoImplToJson(
        _$ChatRoomListDataDtoImpl instance) =>
    <String, dynamic>{
      'items': instance.rooms,
      'nextCursor': instance.nextCursor,
      'hasNext': instance.hasNext,
    };

_$ChatRoomListItemDtoImpl _$$ChatRoomListItemDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$ChatRoomListItemDtoImpl(
      roomId: (json['roomId'] as num).toInt(),
      roomType: json['roomType'] as String,
      title: json['title'] as String? ?? '',
      roomStatus: json['roomStatus'] as String,
      lastMessageId: (json['lastMessageId'] as num?)?.toInt(),
      lastMessageUserId: (json['lastMessageUserId'] as num?)?.toInt(),
      lastMessageType: json['lastMessageType'] as String?,
      lastMessageContent: json['lastMessageContent'] as String?,
      lastMessageCreatedAt: json['lastMessageCreatedAt'] as String?,
      unreadCount: (json['unreadCount'] as num?)?.toInt() ?? 0,
      companionId: (json['companionId'] as num?)?.toInt() ?? 0,
      companionTitle: json['companionTitle'] as String?,
      memberCount: (json['memberCount'] as num?)?.toInt() ?? 0,
      maxParticipants: (json['maxParticipants'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$ChatRoomListItemDtoImplToJson(
        _$ChatRoomListItemDtoImpl instance) =>
    <String, dynamic>{
      'roomId': instance.roomId,
      'roomType': instance.roomType,
      'title': instance.title,
      'roomStatus': instance.roomStatus,
      'lastMessageId': instance.lastMessageId,
      'lastMessageUserId': instance.lastMessageUserId,
      'lastMessageType': instance.lastMessageType,
      'lastMessageContent': instance.lastMessageContent,
      'lastMessageCreatedAt': instance.lastMessageCreatedAt,
      'unreadCount': instance.unreadCount,
      'companionId': instance.companionId,
      'companionTitle': instance.companionTitle,
      'memberCount': instance.memberCount,
      'maxParticipants': instance.maxParticipants,
    };

_$ChatRoomMemberListResponseDtoImpl
    _$$ChatRoomMemberListResponseDtoImplFromJson(Map<String, dynamic> json) =>
        _$ChatRoomMemberListResponseDtoImpl(
          data: ChatRoomMemberListDataDto.fromJson(
              json['data'] as Map<String, dynamic>),
        );

Map<String, dynamic> _$$ChatRoomMemberListResponseDtoImplToJson(
        _$ChatRoomMemberListResponseDtoImpl instance) =>
    <String, dynamic>{
      'data': instance.data,
    };

_$ChatRoomMemberListDataDtoImpl _$$ChatRoomMemberListDataDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$ChatRoomMemberListDataDtoImpl(
      members: (json['items'] as List<dynamic>?)
              ?.map((e) =>
                  ChatRoomMemberItemDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$ChatRoomMemberListDataDtoImplToJson(
        _$ChatRoomMemberListDataDtoImpl instance) =>
    <String, dynamic>{
      'items': instance.members,
    };

_$ChatRoomMemberItemDtoImpl _$$ChatRoomMemberItemDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$ChatRoomMemberItemDtoImpl(
      userId: (json['userId'] as num).toInt(),
      role: json['role'] as String,
      status: json['status'] as String,
      lastReadMessageId: (json['lastReadMessageId'] as num?)?.toInt(),
      nickname: json['nickname'] as String?,
      profileImageUrl: json['profileImageUrl'] as String?,
    );

Map<String, dynamic> _$$ChatRoomMemberItemDtoImplToJson(
        _$ChatRoomMemberItemDtoImpl instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'role': instance.role,
      'status': instance.status,
      'lastReadMessageId': instance.lastReadMessageId,
      'nickname': instance.nickname,
      'profileImageUrl': instance.profileImageUrl,
    };

_$CreateCompanionChatRoomRequestDtoImpl
    _$$CreateCompanionChatRoomRequestDtoImplFromJson(
            Map<String, dynamic> json) =>
        _$CreateCompanionChatRoomRequestDtoImpl(
          companionId: (json['companionId'] as num).toInt(),
        );

Map<String, dynamic> _$$CreateCompanionChatRoomRequestDtoImplToJson(
        _$CreateCompanionChatRoomRequestDtoImpl instance) =>
    <String, dynamic>{
      'companionId': instance.companionId,
    };

_$CreateCompanionChatRoomResponseDtoImpl
    _$$CreateCompanionChatRoomResponseDtoImplFromJson(
            Map<String, dynamic> json) =>
        _$CreateCompanionChatRoomResponseDtoImpl(
          data: CreateCompanionChatRoomDataDto.fromJson(
              json['data'] as Map<String, dynamic>),
        );

Map<String, dynamic> _$$CreateCompanionChatRoomResponseDtoImplToJson(
        _$CreateCompanionChatRoomResponseDtoImpl instance) =>
    <String, dynamic>{
      'data': instance.data,
    };

_$CreateCompanionChatRoomDataDtoImpl
    _$$CreateCompanionChatRoomDataDtoImplFromJson(Map<String, dynamic> json) =>
        _$CreateCompanionChatRoomDataDtoImpl(
          roomId: (json['roomId'] as num).toInt(),
        );

Map<String, dynamic> _$$CreateCompanionChatRoomDataDtoImplToJson(
        _$CreateCompanionChatRoomDataDtoImpl instance) =>
    <String, dynamic>{
      'roomId': instance.roomId,
    };

_$OpenChatRoomDtoImpl _$$OpenChatRoomDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$OpenChatRoomDtoImpl(
      roomId: (json['roomId'] as num).toInt(),
      title: json['title'] as String,
      description: json['description'] as String?,
    );

Map<String, dynamic> _$$OpenChatRoomDtoImplToJson(
        _$OpenChatRoomDtoImpl instance) =>
    <String, dynamic>{
      'roomId': instance.roomId,
      'title': instance.title,
      'description': instance.description,
    };

_$CreateOpenChatRoomRequestDtoImpl _$$CreateOpenChatRoomRequestDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$CreateOpenChatRoomRequestDtoImpl(
      title: json['title'] as String,
      description: json['description'] as String?,
    );

Map<String, dynamic> _$$CreateOpenChatRoomRequestDtoImplToJson(
        _$CreateOpenChatRoomRequestDtoImpl instance) =>
    <String, dynamic>{
      'title': instance.title,
      'description': instance.description,
    };
