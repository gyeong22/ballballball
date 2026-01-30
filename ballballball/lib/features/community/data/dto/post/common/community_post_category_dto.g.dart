// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'community_post_category_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CommunityPostCategoryDtoImpl _$$CommunityPostCategoryDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$CommunityPostCategoryDtoImpl(
      id: (json['id'] as num?)?.toInt() ?? 0,
      name: json['name'] as String? ?? '',
    );

Map<String, dynamic> _$$CommunityPostCategoryDtoImplToJson(
        _$CommunityPostCategoryDtoImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
    };
