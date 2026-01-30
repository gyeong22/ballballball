// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'community_post_list_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CommunityPostListDtoImpl _$$CommunityPostListDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$CommunityPostListDtoImpl(
      items: (json['items'] as List<dynamic>?)
              ?.map((e) =>
                  CommunityPostListItemDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      nextCursor: (json['nextCursor'] as num?)?.toInt(),
      hasNext: json['hasNext'] as bool? ?? false,
    );

Map<String, dynamic> _$$CommunityPostListDtoImplToJson(
        _$CommunityPostListDtoImpl instance) =>
    <String, dynamic>{
      'items': instance.items,
      'nextCursor': instance.nextCursor,
      'hasNext': instance.hasNext,
    };
