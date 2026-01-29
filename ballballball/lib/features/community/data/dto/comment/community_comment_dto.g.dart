// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'community_comment_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CommunityCommentDtoImpl _$$CommunityCommentDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$CommunityCommentDtoImpl(
      id: (json['id'] as num?)?.toInt() ?? 0,
      postId: (json['postId'] as num?)?.toInt() ?? 0,
      author: json['author'] == null
          ? const CommunityUserDto()
          : CommunityUserDto.fromJson(json['author'] as Map<String, dynamic>),
      content: json['content'] as String? ?? '',
      likeCount: (json['likeCount'] as num?)?.toInt() ?? 0,
      isLiked: json['isLiked'] as bool? ?? false,
      parentCommentId: (json['parentCommentId'] as num?)?.toInt(),
      createdAt: json['createdAt'] as String? ?? '',
      updatedAt: json['updatedAt'] as String? ?? '',
    );

Map<String, dynamic> _$$CommunityCommentDtoImplToJson(
        _$CommunityCommentDtoImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'postId': instance.postId,
      'author': instance.author,
      'content': instance.content,
      'likeCount': instance.likeCount,
      'isLiked': instance.isLiked,
      'parentCommentId': instance.parentCommentId,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
    };
