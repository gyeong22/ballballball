// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'indoor_route_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$IndoorRouteResponseDtoImpl _$$IndoorRouteResponseDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$IndoorRouteResponseDtoImpl(
      routeId: json['routeId'] as String,
      mapId: (json['mapId'] as num).toInt(),
      start: IndoorPointDto.fromJson(json['start'] as Map<String, dynamic>),
      destination: IndoorDestinationDto.fromJson(
          json['destination'] as Map<String, dynamic>),
      distanceMeters: (json['distanceMeters'] as num).toDouble(),
      polyline: (json['polyline'] as List<dynamic>?)
              ?.map((e) => IndoorPointDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      waypoints: (json['waypoints'] as List<dynamic>?)
              ?.map(
                  (e) => IndoorWaypointDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      turns: (json['turns'] as List<dynamic>?)
              ?.map((e) => IndoorTurnDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$IndoorRouteResponseDtoImplToJson(
        _$IndoorRouteResponseDtoImpl instance) =>
    <String, dynamic>{
      'routeId': instance.routeId,
      'mapId': instance.mapId,
      'start': instance.start,
      'destination': instance.destination,
      'distanceMeters': instance.distanceMeters,
      'polyline': instance.polyline,
      'waypoints': instance.waypoints,
      'turns': instance.turns,
    };

_$IndoorDestinationDtoImpl _$$IndoorDestinationDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$IndoorDestinationDtoImpl(
      poiId: (json['poiId'] as num).toInt(),
      name: json['name'] as String,
      x: (json['x'] as num).toDouble(),
      y: (json['y'] as num).toDouble(),
    );

Map<String, dynamic> _$$IndoorDestinationDtoImplToJson(
        _$IndoorDestinationDtoImpl instance) =>
    <String, dynamic>{
      'poiId': instance.poiId,
      'name': instance.name,
      'x': instance.x,
      'y': instance.y,
    };

_$IndoorWaypointDtoImpl _$$IndoorWaypointDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$IndoorWaypointDtoImpl(
      idx: (json['idx'] as num).toInt(),
      x: (json['x'] as num).toDouble(),
      y: (json['y'] as num).toDouble(),
      kind: json['kind'] as String,
    );

Map<String, dynamic> _$$IndoorWaypointDtoImplToJson(
        _$IndoorWaypointDtoImpl instance) =>
    <String, dynamic>{
      'idx': instance.idx,
      'x': instance.x,
      'y': instance.y,
      'kind': instance.kind,
    };

_$IndoorTurnDtoImpl _$$IndoorTurnDtoImplFromJson(Map<String, dynamic> json) =>
    _$IndoorTurnDtoImpl(
      waypointIdx: (json['waypointIdx'] as num).toInt(),
      type: json['type'] as String,
      angleDeg: (json['angleDeg'] as num).toDouble(),
    );

Map<String, dynamic> _$$IndoorTurnDtoImplToJson(_$IndoorTurnDtoImpl instance) =>
    <String, dynamic>{
      'waypointIdx': instance.waypointIdx,
      'type': instance.type,
      'angleDeg': instance.angleDeg,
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
