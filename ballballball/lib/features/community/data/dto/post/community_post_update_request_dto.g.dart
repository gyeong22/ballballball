// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'community_post_update_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CommunityPostUpdateRequestDtoImpl
    _$$CommunityPostUpdateRequestDtoImplFromJson(Map<String, dynamic> json) =>
        _$CommunityPostUpdateRequestDtoImpl(
          title: json['title'] as String?,
          content: json['content'] as String?,
          category: json['category'] as String?,
          images: (json['images'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList(),
        );

Map<String, dynamic> _$$CommunityPostUpdateRequestDtoImplToJson(
        _$CommunityPostUpdateRequestDtoImpl instance) =>
    <String, dynamic>{
      'title': instance.title,
      'content': instance.content,
      'category': instance.category,
      'images': instance.images,
    };
