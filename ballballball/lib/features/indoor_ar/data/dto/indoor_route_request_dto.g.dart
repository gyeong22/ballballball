// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'indoor_route_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$IndoorRouteRequestDtoImpl _$$IndoorRouteRequestDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$IndoorRouteRequestDtoImpl(
      mapId: (json['mapId'] as num).toInt(),
      start: IndoorPointDto.fromJson(json['start'] as Map<String, dynamic>),
      destinationPoiId: (json['destinationPoiId'] as num).toInt(),
      options: json['options'] == null
          ? null
          : IndoorRouteOptionsDto.fromJson(
              json['options'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$IndoorRouteRequestDtoImplToJson(
        _$IndoorRouteRequestDtoImpl instance) =>
    <String, dynamic>{
      'mapId': instance.mapId,
      'start': instance.start,
      'destinationPoiId': instance.destinationPoiId,
      'options': instance.options,
    };

_$IndoorPointDtoImpl _$$IndoorPointDtoImplFromJson(Map<String, dynamic> json) =>
    _$IndoorPointDtoImpl(
      x: (json['x'] as num).toDouble(),
      y: (json['y'] as num).toDouble(),
    );

Map<String, dynamic> _$$IndoorPointDtoImplToJson(
        _$IndoorPointDtoImpl instance) =>
    <String, dynamic>{
      'x': instance.x,
      'y': instance.y,
    };

_$IndoorRouteOptionsDtoImpl _$$IndoorRouteOptionsDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$IndoorRouteOptionsDtoImpl(
      waypointSpacingMeters:
          (json['waypointSpacingMeters'] as num?)?.toDouble() ?? 1.5,
      turnAngleThresholdDeg:
          (json['turnAngleThresholdDeg'] as num?)?.toDouble() ?? 35.0,
    );

Map<String, dynamic> _$$IndoorRouteOptionsDtoImplToJson(
        _$IndoorRouteOptionsDtoImpl instance) =>
    <String, dynamic>{
      'waypointSpacingMeters': instance.waypointSpacingMeters,
      'turnAngleThresholdDeg': instance.turnAngleThresholdDeg,
    };
