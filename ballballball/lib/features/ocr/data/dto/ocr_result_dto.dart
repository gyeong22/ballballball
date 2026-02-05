import 'package:json_annotation/json_annotation.dart';
import 'ocr_line_dto.dart';

part 'ocr_result_dto.g.dart';

@JsonSerializable(explicitToJson: true)
class OcrResultDto {
  final String rawText;
  final List<OcrLineDto> lines;

  const OcrResultDto({
    required this.rawText,
    required this.lines,
  });

  factory OcrResultDto.fromJson(Map<String, dynamic> json) => _$OcrResultDtoFromJson(json);
  Map<String, dynamic> toJson() => _$OcrResultDtoToJson(this);
}
