// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'community_comment_create_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CommunityCommentCreateRequestDtoImpl
    _$$CommunityCommentCreateRequestDtoImplFromJson(
            Map<String, dynamic> json) =>
        _$CommunityCommentCreateRequestDtoImpl(
          content: json['content'] as String,
          parentCommentId: (json['parentCommentId'] as num?)?.toInt(),
        );

Map<String, dynamic> _$$CommunityCommentCreateRequestDtoImplToJson(
        _$CommunityCommentCreateRequestDtoImpl instance) =>
    <String, dynamic>{
      'content': instance.content,
      'parentCommentId': instance.parentCommentId,
    };
