// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'community_post_update_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CommunityPostUpdateRequestDtoImpl
    _$$CommunityPostUpdateRequestDtoImplFromJson(Map<String, dynamic> json) =>
        _$CommunityPostUpdateRequestDtoImpl(
          categoryId: (json['categoryId'] as num?)?.toInt(),
          title: json['title'] as String?,
          content: json['content'] as String?,
          images: (json['images'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList(),
        );

Map<String, dynamic> _$$CommunityPostUpdateRequestDtoImplToJson(
        _$CommunityPostUpdateRequestDtoImpl instance) =>
    <String, dynamic>{
      'categoryId': instance.categoryId,
      'title': instance.title,
      'content': instance.content,
      'images': instance.images,
    };
