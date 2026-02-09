// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'news_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$NewsItemDtoImpl _$$NewsItemDtoImplFromJson(Map<String, dynamic> json) =>
    _$NewsItemDtoImpl(
      newsId: (json['newsId'] as num).toInt(),
      title: json['title'] as String,
      url: json['url'] as String,
      imageUrl: json['imageUrl'] as String?,
      publishedAt: json['publishedAt'] == null
          ? null
          : DateTime.parse(json['publishedAt'] as String),
    );

Map<String, dynamic> _$$NewsItemDtoImplToJson(_$NewsItemDtoImpl instance) =>
    <String, dynamic>{
      'newsId': instance.newsId,
      'title': instance.title,
      'url': instance.url,
      'imageUrl': instance.imageUrl,
      'publishedAt': instance.publishedAt?.toIso8601String(),
    };

_$NewsListResponseDtoImpl _$$NewsListResponseDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$NewsListResponseDtoImpl(
      items: (json['items'] as List<dynamic>)
          .map((e) => NewsItemDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$NewsListResponseDtoImplToJson(
        _$NewsListResponseDtoImpl instance) =>
    <String, dynamic>{
      'items': instance.items,
    };
