// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dutchpay_notification_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DutchpayNotificationResponseDtoImpl
    _$$DutchpayNotificationResponseDtoImplFromJson(Map<String, dynamic> json) =>
        _$DutchpayNotificationResponseDtoImpl(
          chatMessageId: (json['chatMessageId'] as num).toInt(),
          companionId: (json['companionId'] as num).toInt(),
          content: json['content'] as String,
          sentAt: json['sentAt'] as String,
        );

Map<String, dynamic> _$$DutchpayNotificationResponseDtoImplToJson(
        _$DutchpayNotificationResponseDtoImpl instance) =>
    <String, dynamic>{
      'chatMessageId': instance.chatMessageId,
      'companionId': instance.companionId,
      'content': instance.content,
      'sentAt': instance.sentAt,
    };
