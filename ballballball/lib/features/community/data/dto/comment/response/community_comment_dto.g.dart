// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'community_comment_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CommunityCommentDtoImpl _$$CommunityCommentDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$CommunityCommentDtoImpl(
      commentId: (json['commentId'] as num?)?.toInt() ?? 0,
      postId: (json['postId'] as num?)?.toInt() ?? 0,
      author: json['author'] == null
          ? const CommunityUserDto()
          : CommunityUserDto.fromJson(json['author'] as Map<String, dynamic>),
      content: json['content'] as String? ?? '',
      status: json['status'] as String? ?? 'ACTIVE',
      likeCount: (json['likeCount'] as num?)?.toInt() ?? 0,
      isLiked: json['likedByMe'] as bool? ?? false,
      createdAt: json['createdAt'] as String? ?? '',
      updatedAt: json['updatedAt'] as String? ?? '',
      editedAt: json['editedAt'] as String?,
      edited: json['edited'] as bool? ?? false,
    );

Map<String, dynamic> _$$CommunityCommentDtoImplToJson(
        _$CommunityCommentDtoImpl instance) =>
    <String, dynamic>{
      'commentId': instance.commentId,
      'postId': instance.postId,
      'author': instance.author,
      'content': instance.content,
      'status': instance.status,
      'likeCount': instance.likeCount,
      'likedByMe': instance.isLiked,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
      'editedAt': instance.editedAt,
      'edited': instance.edited,
    };
