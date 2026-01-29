// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'community_reaction_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CommunityReactionDtoImpl _$$CommunityReactionDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$CommunityReactionDtoImpl(
      reacted: json['reacted'] as bool? ?? false,
      reactionType: json['reactionType'] as String?,
      likeCount: (json['likeCount'] as num?)?.toInt() ?? 0,
      dislikeCount: (json['dislikeCount'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$CommunityReactionDtoImplToJson(
        _$CommunityReactionDtoImpl instance) =>
    <String, dynamic>{
      'reacted': instance.reacted,
      'reactionType': instance.reactionType,
      'likeCount': instance.likeCount,
      'dislikeCount': instance.dislikeCount,
    };
