// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'indoor_landmarks_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$IndoorLandmarksResponseDtoImpl _$$IndoorLandmarksResponseDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$IndoorLandmarksResponseDtoImpl(
      mapId: (json['mapId'] as num).toInt(),
      landmarks: (json['landmarks'] as List<dynamic>?)
              ?.map((e) =>
                  IndoorLandmarkItemDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$IndoorLandmarksResponseDtoImplToJson(
        _$IndoorLandmarksResponseDtoImpl instance) =>
    <String, dynamic>{
      'mapId': instance.mapId,
      'landmarks': instance.landmarks,
    };

_$IndoorLandmarkItemDtoImpl _$$IndoorLandmarkItemDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$IndoorLandmarkItemDtoImpl(
      landmarkId: (json['landmarkId'] as num).toInt(),
      canonicalText: json['canonicalText'] as String,
      aliases: (json['aliases'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      type: json['type'] as String,
      imageKey: json['imageKey'] as String?,
      x: (json['x'] as num).toDouble(),
      y: (json['y'] as num).toDouble(),
      yawDeg: (json['yawDeg'] as num?)?.toDouble(),
      priority: (json['priority'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$IndoorLandmarkItemDtoImplToJson(
        _$IndoorLandmarkItemDtoImpl instance) =>
    <String, dynamic>{
      'landmarkId': instance.landmarkId,
      'canonicalText': instance.canonicalText,
      'aliases': instance.aliases,
      'type': instance.type,
      'imageKey': instance.imageKey,
      'x': instance.x,
      'y': instance.y,
      'yawDeg': instance.yawDeg,
      'priority': instance.priority,
    };
