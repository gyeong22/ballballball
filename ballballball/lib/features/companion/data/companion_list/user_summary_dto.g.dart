// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_summary_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserSummaryDtoImpl _$$UserSummaryDtoImplFromJson(Map<String, dynamic> json) =>
    _$UserSummaryDtoImpl(
      userId: (json['userId'] as num?)?.toInt(),
      profileImg: json['profileImg'] as String?,
      nickname: json['nickname'] as String?,
      ageRange: json['ageRange'] as String?,
      gender: json['gender'] as String?,
    );

Map<String, dynamic> _$$UserSummaryDtoImplToJson(
        _$UserSummaryDtoImpl instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'profileImg': instance.profileImg,
      'nickname': instance.nickname,
      'ageRange': instance.ageRange,
      'gender': instance.gender,
    };
