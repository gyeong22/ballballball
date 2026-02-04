// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'community_user_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CommunityUserDtoImpl _$$CommunityUserDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$CommunityUserDtoImpl(
      userId: (json['userId'] as num?)?.toInt() ?? 0,
      nickname: json['nickname'] as String? ?? '',
      profileImageKey: json['profileImageKey'] as String?,
    );

Map<String, dynamic> _$$CommunityUserDtoImplToJson(
        _$CommunityUserDtoImpl instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'nickname': instance.nickname,
      'profileImageKey': instance.profileImageKey,
    };
