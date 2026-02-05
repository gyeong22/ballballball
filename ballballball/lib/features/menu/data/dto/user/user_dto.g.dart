// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserDtoImpl _$$UserDtoImplFromJson(Map<String, dynamic> json) =>
    _$UserDtoImpl(
      profileImageUrl: json['profileImageKey'] as String?,
      nickname: json['nickname'] as String?,
      email: json['email'] as String?,
      comment: json['comment'] as String?,
      companionTemperature: (json['companionTemperature'] as num?)?.toDouble(),
      favoriteTeam: json['favoriteTeam'] as String?,
      gameCount: (json['gameCount'] as num?)?.toInt(),
      companionCount: (json['companionCount'] as num?)?.toInt(),
      canEdit: json['canEdit'] as bool?,
    );

Map<String, dynamic> _$$UserDtoImplToJson(_$UserDtoImpl instance) =>
    <String, dynamic>{
      'profileImageKey': instance.profileImageUrl,
      'nickname': instance.nickname,
      'email': instance.email,
      'comment': instance.comment,
      'companionTemperature': instance.companionTemperature,
      'favoriteTeam': instance.favoriteTeam,
      'gameCount': instance.gameCount,
      'companionCount': instance.companionCount,
      'canEdit': instance.canEdit,
    };
