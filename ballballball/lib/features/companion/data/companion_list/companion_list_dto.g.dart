// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'companion_list_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CompanionDtoImpl _$$CompanionDtoImplFromJson(Map<String, dynamic> json) =>
    _$CompanionDtoImpl(
      companionId: (json['companionId'] as num).toInt(),
      title: json['title'] as String,
      content: json['content'] as String,
      tags: (json['tags'] as List<dynamic>)
          .map((e) => TagDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      currentParticipants: (json['currentParticipants'] as num).toInt(),
      maxParticipants: (json['maxParticipants'] as num).toInt(),
      profileImg: json['profileImg'] as String,
      userId: json['userId'] as String,
      username: json['username'] as String,
      ageGroup: json['ageGroup'] as String,
      gender: json['gender'] as String,
      status: json['status'] as String,
    );

Map<String, dynamic> _$$CompanionDtoImplToJson(_$CompanionDtoImpl instance) =>
    <String, dynamic>{
      'companionId': instance.companionId,
      'title': instance.title,
      'content': instance.content,
      'tags': instance.tags,
      'currentParticipants': instance.currentParticipants,
      'maxParticipants': instance.maxParticipants,
      'profileImg': instance.profileImg,
      'userId': instance.userId,
      'username': instance.username,
      'ageGroup': instance.ageGroup,
      'gender': instance.gender,
      'status': instance.status,
    };
