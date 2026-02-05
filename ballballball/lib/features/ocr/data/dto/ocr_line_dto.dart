import 'package:json_annotation/json_annotation.dart';

part 'ocr_line_dto.g.dart';

@JsonSerializable(explicitToJson: true)
class OcrLineDto {
  final String text;
  final BoundingBoxDto bbox;
  final double? confidence;

  const OcrLineDto({
    required this.text,
    required this.bbox,
    this.confidence,
  });

  factory OcrLineDto.fromJson(Map<String, dynamic> json) => _$OcrLineDtoFromJson(json);
  Map<String, dynamic> toJson() => _$OcrLineDtoToJson(this);
}

@JsonSerializable()
class BoundingBoxDto {
  final int x;
  final int y;
  final int width;
  final int height;

  const BoundingBoxDto({
    required this.x,
    required this.y,
    required this.width,
    required this.height,
  });

  factory BoundingBoxDto.fromJson(Map<String, dynamic> json) => _$BoundingBoxDtoFromJson(json);
  Map<String, dynamic> toJson() => _$BoundingBoxDtoToJson(this);
}
