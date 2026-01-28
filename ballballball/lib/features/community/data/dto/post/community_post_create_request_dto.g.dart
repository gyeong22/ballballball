// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'community_post_create_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CommunityPostCreateRequestDtoImpl
    _$$CommunityPostCreateRequestDtoImplFromJson(Map<String, dynamic> json) =>
        _$CommunityPostCreateRequestDtoImpl(
          title: json['title'] as String,
          content: json['content'] as String,
          category: json['category'] as String,
          images: (json['images'] as List<dynamic>?)
                  ?.map((e) => e as String)
                  .toList() ??
              const [],
        );

Map<String, dynamic> _$$CommunityPostCreateRequestDtoImplToJson(
        _$CommunityPostCreateRequestDtoImpl instance) =>
    <String, dynamic>{
      'title': instance.title,
      'content': instance.content,
      'category': instance.category,
      'images': instance.images,
    };
