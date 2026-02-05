// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$NotificationDtoImpl _$$NotificationDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$NotificationDtoImpl(
      notificationId: (json['notificationId'] as num).toInt(),
      senderId: (json['senderId'] as num?)?.toInt(),
      type: json['type'] as String,
      referenceId: (json['referenceId'] as num?)?.toInt(),
      message: json['message'] as String,
      isRead: json['read'] as bool,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$$NotificationDtoImplToJson(
        _$NotificationDtoImpl instance) =>
    <String, dynamic>{
      'notificationId': instance.notificationId,
      'senderId': instance.senderId,
      'type': instance.type,
      'referenceId': instance.referenceId,
      'message': instance.message,
      'read': instance.isRead,
      'createdAt': instance.createdAt.toIso8601String(),
    };

_$NotificationListResponseDtoImpl _$$NotificationListResponseDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$NotificationListResponseDtoImpl(
      notifications: (json['notifications'] as List<dynamic>)
          .map((e) => NotificationDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextCursor: (json['nextCursor'] as num?)?.toInt(),
      hasNext: json['hasNext'] as bool,
    );

Map<String, dynamic> _$$NotificationListResponseDtoImplToJson(
        _$NotificationListResponseDtoImpl instance) =>
    <String, dynamic>{
      'notifications': instance.notifications,
      'nextCursor': instance.nextCursor,
      'hasNext': instance.hasNext,
    };
