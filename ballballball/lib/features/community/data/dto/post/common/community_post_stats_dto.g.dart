// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'community_post_stats_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CommunityPostStatsDtoImpl _$$CommunityPostStatsDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$CommunityPostStatsDtoImpl(
      viewCount: (json['viewCount'] as num?)?.toInt() ?? 0,
      likeCount: (json['likeCount'] as num?)?.toInt() ?? 0,
      commentCount: (json['commentCount'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$CommunityPostStatsDtoImplToJson(
        _$CommunityPostStatsDtoImpl instance) =>
    <String, dynamic>{
      'viewCount': instance.viewCount,
      'likeCount': instance.likeCount,
      'commentCount': instance.commentCount,
    };
