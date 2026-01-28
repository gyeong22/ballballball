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
      profileImg: json['profileImg'] as String,
      userId: json['userId'] as String,
      username: json['username'] as String,
      ageGroup: json['ageGroup'] as String,
      gender: json['gender'] as String,
      status: json['status'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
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
      'profileImg': instance.profileImg,
      'userId': instance.userId,
      'username': instance.username,
      'ageGroup': instance.ageGroup,
      'gender': instance.gender,
      'status': instance.status,
      'createdAt': instance.createdAt.toIso8601String(),
    };
