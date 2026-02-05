// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_edit_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ProfileEditResponseDtoImpl _$$ProfileEditResponseDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$ProfileEditResponseDtoImpl(
      profileImageUrl: json['profileImageUrl'] as String?,
      nickname: json['nickname'] as String?,
      comment: json['comment'] as String?,
    );

Map<String, dynamic> _$$ProfileEditResponseDtoImplToJson(
        _$ProfileEditResponseDtoImpl instance) =>
    <String, dynamic>{
      'profileImageUrl': instance.profileImageUrl,
      'nickname': instance.nickname,
      'comment': instance.comment,
    };
