// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'community_post_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CommunityPostDtoImpl _$$CommunityPostDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$CommunityPostDtoImpl(
      id: (json['id'] as num?)?.toInt() ?? 0,
      title: json['title'] as String? ?? '',
      content: json['content'] as String? ?? '',
      category: json['category'] as String? ?? '',
      images: (json['images'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      author: json['author'] == null
          ? const CommunityUserDto()
          : CommunityUserDto.fromJson(json['author'] as Map<String, dynamic>),
      viewCount: (json['viewCount'] as num?)?.toInt() ?? 0,
      commentCount: (json['commentCount'] as num?)?.toInt() ?? 0,
      likeCount: (json['likeCount'] as num?)?.toInt() ?? 0,
      dislikeCount: (json['dislikeCount'] as num?)?.toInt() ?? 0,
      myReaction: json['myReaction'] as String?,
      createdAt: json['createdAt'] as String? ?? '',
      updatedAt: json['updatedAt'] as String? ?? '',
    );

Map<String, dynamic> _$$CommunityPostDtoImplToJson(
        _$CommunityPostDtoImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'content': instance.content,
      'category': instance.category,
      'images': instance.images,
      'author': instance.author,
      'viewCount': instance.viewCount,
      'commentCount': instance.commentCount,
      'likeCount': instance.likeCount,
      'dislikeCount': instance.dislikeCount,
      'myReaction': instance.myReaction,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
    };
