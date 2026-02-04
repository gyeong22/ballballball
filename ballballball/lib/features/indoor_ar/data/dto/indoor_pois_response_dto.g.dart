// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'indoor_pois_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$IndoorPoisResponseDtoImpl _$$IndoorPoisResponseDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$IndoorPoisResponseDtoImpl(
      mapId: (json['mapId'] as num).toInt(),
      pois: (json['pois'] as List<dynamic>?)
              ?.map((e) => IndoorPoiItemDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$IndoorPoisResponseDtoImplToJson(
        _$IndoorPoisResponseDtoImpl instance) =>
    <String, dynamic>{
      'mapId': instance.mapId,
      'pois': instance.pois,
    };

_$IndoorPoiItemDtoImpl _$$IndoorPoiItemDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$IndoorPoiItemDtoImpl(
      poiId: (json['poiId'] as num).toInt(),
      name: json['name'] as String,
      category: json['category'] as String,
      x: (json['x'] as num).toDouble(),
      y: (json['y'] as num).toDouble(),
    );

Map<String, dynamic> _$$IndoorPoiItemDtoImplToJson(
        _$IndoorPoiItemDtoImpl instance) =>
    <String, dynamic>{
      'poiId': instance.poiId,
      'name': instance.name,
      'category': instance.category,
      'x': instance.x,
      'y': instance.y,
    };
