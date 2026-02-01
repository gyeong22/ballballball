// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'companion_detail_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CompanionDetailDtoImpl _$$CompanionDetailDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$CompanionDetailDtoImpl(
      companionId: (json['companionId'] as num).toInt(),
      title: json['title'] as String,
      content: json['content'] as String,
      tags: (json['tags'] as List<dynamic>)
          .map((e) => TagDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      currentParticipants: (json['currentParticipants'] as num).toInt(),
      maxParticipants: (json['maxParticipants'] as num).toInt(),
      isParticipate: json['isParticipate'] as bool,
      status: json['status'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      user: UserSummaryDto.fromJson(json['user'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$CompanionDetailDtoImplToJson(
        _$CompanionDetailDtoImpl instance) =>
    <String, dynamic>{
      'companionId': instance.companionId,
      'title': instance.title,
      'content': instance.content,
      'tags': instance.tags,
      'currentParticipants': instance.currentParticipants,
      'maxParticipants': instance.maxParticipants,
      'isParticipate': instance.isParticipate,
      'status': instance.status,
      'createdAt': instance.createdAt.toIso8601String(),
      'user': instance.user,
    };
