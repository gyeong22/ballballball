// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tag_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TagDtoImpl _$$TagDtoImplFromJson(Map<String, dynamic> json) => _$TagDtoImpl(
      companionId: (json['companionId'] as num?)?.toInt(),
      tagId: (json['tagId'] as num).toInt(),
      tagName: json['name'] as String,
    );

Map<String, dynamic> _$$TagDtoImplToJson(_$TagDtoImpl instance) =>
    <String, dynamic>{
      'companionId': instance.companionId,
      'tagId': instance.tagId,
      'name': instance.tagName,
    };
