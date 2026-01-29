// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'community_user_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CommunityUserDtoImpl _$$CommunityUserDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$CommunityUserDtoImpl(
      id: (json['id'] as num?)?.toInt() ?? 0,
      nickname: json['nickname'] as String? ?? '',
      profileImageUrl: json['profileImageUrl'] as String?,
    );

Map<String, dynamic> _$$CommunityUserDtoImplToJson(
        _$CommunityUserDtoImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'nickname': instance.nickname,
      'profileImageUrl': instance.profileImageUrl,
    };
