// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ocr_result_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OcrResultDto _$OcrResultDtoFromJson(Map<String, dynamic> json) => OcrResultDto(
      rawText: json['rawText'] as String,
      lines: (json['lines'] as List<dynamic>)
          .map((e) => OcrLineDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$OcrResultDtoToJson(OcrResultDto instance) =>
    <String, dynamic>{
      'rawText': instance.rawText,
      'lines': instance.lines.map((e) => e.toJson()).toList(),
    };
