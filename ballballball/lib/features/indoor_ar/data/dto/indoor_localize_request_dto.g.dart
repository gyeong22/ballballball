// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'indoor_localize_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$IndoorLocalizeRequestDtoImpl _$$IndoorLocalizeRequestDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$IndoorLocalizeRequestDtoImpl(
      mapId: (json['mapId'] as num).toInt(),
      ocrResult:
          OcrResultDto.fromJson(json['ocrResult'] as Map<String, dynamic>),
      hint: json['hint'] == null
          ? null
          : IndoorLocalizeHintDto.fromJson(
              json['hint'] as Map<String, dynamic>),
      maxCandidates: (json['maxCandidates'] as num?)?.toInt() ?? 3,
    );

Map<String, dynamic> _$$IndoorLocalizeRequestDtoImplToJson(
        _$IndoorLocalizeRequestDtoImpl instance) =>
    <String, dynamic>{
      'mapId': instance.mapId,
      'ocrResult': instance.ocrResult,
      'hint': instance.hint,
      'maxCandidates': instance.maxCandidates,
    };

_$IndoorLocalizeHintDtoImpl _$$IndoorLocalizeHintDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$IndoorLocalizeHintDtoImpl(
      x: (json['x'] as num).toDouble(),
      y: (json['y'] as num).toDouble(),
      radiusMeters: (json['radiusMeters'] as num?)?.toDouble() ?? 25.0,
    );

Map<String, dynamic> _$$IndoorLocalizeHintDtoImplToJson(
        _$IndoorLocalizeHintDtoImpl instance) =>
    <String, dynamic>{
      'x': instance.x,
      'y': instance.y,
      'radiusMeters': instance.radiusMeters,
    };

_$OcrResultDtoImpl _$$OcrResultDtoImplFromJson(Map<String, dynamic> json) =>
    _$OcrResultDtoImpl(
      rawText: json['rawText'] as String,
      lines: (json['lines'] as List<dynamic>?)
              ?.map((e) => OcrLineDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$OcrResultDtoImplToJson(_$OcrResultDtoImpl instance) =>
    <String, dynamic>{
      'rawText': instance.rawText,
      'lines': instance.lines,
    };

_$OcrLineDtoImpl _$$OcrLineDtoImplFromJson(Map<String, dynamic> json) =>
    _$OcrLineDtoImpl(
      text: json['text'] as String,
      bbox: json['bbox'] == null
          ? null
          : OcrBoundingBoxDto.fromJson(json['bbox'] as Map<String, dynamic>),
      confidence: (json['confidence'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$$OcrLineDtoImplToJson(_$OcrLineDtoImpl instance) =>
    <String, dynamic>{
      'text': instance.text,
      'bbox': instance.bbox,
      'confidence': instance.confidence,
    };

_$OcrBoundingBoxDtoImpl _$$OcrBoundingBoxDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$OcrBoundingBoxDtoImpl(
      x: (json['x'] as num).toInt(),
      y: (json['y'] as num).toInt(),
      width: (json['width'] as num).toInt(),
      height: (json['height'] as num).toInt(),
    );

Map<String, dynamic> _$$OcrBoundingBoxDtoImplToJson(
        _$OcrBoundingBoxDtoImpl instance) =>
    <String, dynamic>{
      'x': instance.x,
      'y': instance.y,
      'width': instance.width,
      'height': instance.height,
    };
