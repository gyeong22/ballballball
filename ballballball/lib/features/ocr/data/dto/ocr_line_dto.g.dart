// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ocr_line_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OcrLineDto _$OcrLineDtoFromJson(Map<String, dynamic> json) => OcrLineDto(
      text: json['text'] as String,
      bbox: BoundingBoxDto.fromJson(json['bbox'] as Map<String, dynamic>),
      confidence: (json['confidence'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$OcrLineDtoToJson(OcrLineDto instance) =>
    <String, dynamic>{
      'text': instance.text,
      'bbox': instance.bbox.toJson(),
      'confidence': instance.confidence,
    };

BoundingBoxDto _$BoundingBoxDtoFromJson(Map<String, dynamic> json) =>
    BoundingBoxDto(
      x: (json['x'] as num).toInt(),
      y: (json['y'] as num).toInt(),
      width: (json['width'] as num).toInt(),
      height: (json['height'] as num).toInt(),
    );

Map<String, dynamic> _$BoundingBoxDtoToJson(BoundingBoxDto instance) =>
    <String, dynamic>{
      'x': instance.x,
      'y': instance.y,
      'width': instance.width,
      'height': instance.height,
    };
