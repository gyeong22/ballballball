// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'community_reaction_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CommunityReactionDtoImpl _$$CommunityReactionDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$CommunityReactionDtoImpl(
      postId: (json['postId'] as num?)?.toInt() ?? 0,
      myReaction: json['myReaction'] as String?,
      stats: json['stats'] == null
          ? const CommunityPostStatsDto()
          : CommunityPostStatsDto.fromJson(
              json['stats'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$CommunityReactionDtoImplToJson(
        _$CommunityReactionDtoImpl instance) =>
    <String, dynamic>{
      'postId': instance.postId,
      'myReaction': instance.myReaction,
      'stats': instance.stats,
    };
