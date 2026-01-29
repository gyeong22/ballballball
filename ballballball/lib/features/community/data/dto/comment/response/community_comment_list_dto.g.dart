// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'community_comment_list_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CommunityCommentListDtoImpl _$$CommunityCommentListDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$CommunityCommentListDtoImpl(
      items: (json['items'] as List<dynamic>?)
              ?.map((e) =>
                  CommunityCommentDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      nextCursor: (json['nextCursor'] as num?)?.toInt(),
      hasNext: json['hasNext'] as bool? ?? false,
    );

Map<String, dynamic> _$$CommunityCommentListDtoImplToJson(
        _$CommunityCommentListDtoImpl instance) =>
    <String, dynamic>{
      'items': instance.items,
      'nextCursor': instance.nextCursor,
      'hasNext': instance.hasNext,
    };
