// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'community_post_list_item_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CommunityPostListItemDtoImpl _$$CommunityPostListItemDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$CommunityPostListItemDtoImpl(
      postId: (json['postId'] as num?)?.toInt() ?? 0,
      category: json['category'] == null
          ? const CommunityPostCategoryDto()
          : CommunityPostCategoryDto.fromJson(
              json['category'] as Map<String, dynamic>),
      title: json['title'] as String? ?? '',
      preview: json['preview'] as String? ?? '',
      author: json['author'] == null
          ? const CommunityUserDto()
          : CommunityUserDto.fromJson(json['author'] as Map<String, dynamic>),
      thumbnailUrl: json['thumbnailUrl'] as String?,
      stats: json['stats'] == null
          ? const CommunityPostStatsDto()
          : CommunityPostStatsDto.fromJson(
              json['stats'] as Map<String, dynamic>),
      myReaction: json['myReaction'] as String?,
      createdAt: json['createdAt'] as String? ?? '',
      updatedAt: json['updatedAt'] as String? ?? '',
    );

Map<String, dynamic> _$$CommunityPostListItemDtoImplToJson(
        _$CommunityPostListItemDtoImpl instance) =>
    <String, dynamic>{
      'postId': instance.postId,
      'category': instance.category,
      'title': instance.title,
      'preview': instance.preview,
      'author': instance.author,
      'thumbnailUrl': instance.thumbnailUrl,
      'stats': instance.stats,
      'myReaction': instance.myReaction,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
    };
