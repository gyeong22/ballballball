// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'indoor_localize_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$IndoorLocalizeResponseDtoImpl _$$IndoorLocalizeResponseDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$IndoorLocalizeResponseDtoImpl(
      status: json['status'] as String,
      best: json['best'] == null
          ? null
          : IndoorLocalizeBestDto.fromJson(
              json['best'] as Map<String, dynamic>),
      candidates: (json['candidates'] as List<dynamic>?)
              ?.map((e) => IndoorLocalizeCandidateDto.fromJson(
                  e as Map<String, dynamic>))
              .toList() ??
          const [],
      reason: json['reason'] as String?,
    );

Map<String, dynamic> _$$IndoorLocalizeResponseDtoImplToJson(
        _$IndoorLocalizeResponseDtoImpl instance) =>
    <String, dynamic>{
      'status': instance.status,
      'best': instance.best,
      'candidates': instance.candidates,
      'reason': instance.reason,
    };

_$IndoorLocalizeBestDtoImpl _$$IndoorLocalizeBestDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$IndoorLocalizeBestDtoImpl(
      landmarkId: (json['landmarkId'] as num).toInt(),
      imageKey: json['imageKey'] as String?,
      canonicalText: json['canonicalText'] as String,
      x: (json['x'] as num).toDouble(),
      y: (json['y'] as num).toDouble(),
      yawDeg: (json['yawDeg'] as num?)?.toDouble(),
      score: (json['score'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$$IndoorLocalizeBestDtoImplToJson(
        _$IndoorLocalizeBestDtoImpl instance) =>
    <String, dynamic>{
      'landmarkId': instance.landmarkId,
      'imageKey': instance.imageKey,
      'canonicalText': instance.canonicalText,
      'x': instance.x,
      'y': instance.y,
      'yawDeg': instance.yawDeg,
      'score': instance.score,
    };

_$IndoorLocalizeCandidateDtoImpl _$$IndoorLocalizeCandidateDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$IndoorLocalizeCandidateDtoImpl(
      landmarkId: (json['landmarkId'] as num).toInt(),
      imageKey: json['imageKey'] as String?,
      canonicalText: json['canonicalText'] as String,
      x: (json['x'] as num).toDouble(),
      y: (json['y'] as num).toDouble(),
      yawDeg: (json['yawDeg'] as num?)?.toDouble(),
      score: (json['score'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$$IndoorLocalizeCandidateDtoImplToJson(
        _$IndoorLocalizeCandidateDtoImpl instance) =>
    <String, dynamic>{
      'landmarkId': instance.landmarkId,
      'imageKey': instance.imageKey,
      'canonicalText': instance.canonicalText,
      'x': instance.x,
      'y': instance.y,
      'yawDeg': instance.yawDeg,
      'score': instance.score,
    };
