// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'community_post_create_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CommunityPostCreateRequestDtoImpl
    _$$CommunityPostCreateRequestDtoImplFromJson(Map<String, dynamic> json) =>
        _$CommunityPostCreateRequestDtoImpl(
          categoryId: (json['categoryId'] as num).toInt(),
          title: json['title'] as String,
          content: json['content'] as String,
          images: (json['images'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList(),
        );

Map<String, dynamic> _$$CommunityPostCreateRequestDtoImplToJson(
        _$CommunityPostCreateRequestDtoImpl instance) =>
    <String, dynamic>{
      'categoryId': instance.categoryId,
      'title': instance.title,
      'content': instance.content,
      'images': instance.images,
    };
