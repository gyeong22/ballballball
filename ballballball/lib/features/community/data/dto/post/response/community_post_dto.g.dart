// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'community_post_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CommunityPostDtoImpl _$$CommunityPostDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$CommunityPostDtoImpl(
      postId: (json['postId'] as num?)?.toInt() ?? 0,
      author: json['author'] == null
          ? const CommunityUserDto()
          : CommunityUserDto.fromJson(json['author'] as Map<String, dynamic>),
      category: json['category'] == null
          ? const CommunityPostCategoryDto()
          : CommunityPostCategoryDto.fromJson(
              json['category'] as Map<String, dynamic>),
      title: json['title'] as String? ?? '',
      content: json['content'] as String? ?? '',
      media: (json['media'] as List<dynamic>?)
              ?.map((e) =>
                  CommunityPostMediaDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      status: json['status'] as String? ?? 'ACTIVE',
      stats: json['stats'] == null
          ? const CommunityPostStatsDto()
          : CommunityPostStatsDto.fromJson(
              json['stats'] as Map<String, dynamic>),
      myReaction: json['myReaction'] as String?,
      createdAt: json['createdAt'] as String? ?? '',
      updatedAt: json['updatedAt'] as String? ?? '',
    );

Map<String, dynamic> _$$CommunityPostDtoImplToJson(
        _$CommunityPostDtoImpl instance) =>
    <String, dynamic>{
      'postId': instance.postId,
      'author': instance.author,
      'category': instance.category,
      'title': instance.title,
      'content': instance.content,
      'media': instance.media.map((e) => e.toJson()).toList(),
      'status': instance.status,
      'stats': instance.stats,
      'myReaction': instance.myReaction,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
    };
