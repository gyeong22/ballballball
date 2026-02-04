import 'package:freezed_annotation/freezed_annotation.dart';

part 'indoor_localize_request_dto.freezed.dart';
part 'indoor_localize_request_dto.g.dart';

@freezed
class IndoorLocalizeRequestDto with _$IndoorLocalizeRequestDto {
  const factory IndoorLocalizeRequestDto({
    required int mapId,
    required OcrResultDto ocrResult,
    IndoorLocalizeHintDto? hint,
    @Default(3) int maxCandidates,
  }) = _IndoorLocalizeRequestDto;

  factory IndoorLocalizeRequestDto.fromJson(Map<String, dynamic> json) =>
      _$IndoorLocalizeRequestDtoFromJson(json);
}

@freezed
class IndoorLocalizeHintDto with _$IndoorLocalizeHintDto {
  const factory IndoorLocalizeHintDto({
    required double x,
    required double y,
    @Default(25.0) double radiusMeters,
  }) = _IndoorLocalizeHintDto;

  factory IndoorLocalizeHintDto.fromJson(Map<String, dynamic> json) =>
      _$IndoorLocalizeHintDtoFromJson(json);
}

@freezed
class OcrResultDto with _$OcrResultDto {
  const factory OcrResultDto({
    required String rawText,
    @Default([]) List<OcrLineDto> lines,
  }) = _OcrResultDto;

  factory OcrResultDto.fromJson(Map<String, dynamic> json) =>
      _$OcrResultDtoFromJson(json);
}

@freezed
class OcrLineDto with _$OcrLineDto {
  const factory OcrLineDto({
    required String text,
    OcrBoundingBoxDto? bbox,
    double? confidence,
  }) = _OcrLineDto;

  factory OcrLineDto.fromJson(Map<String, dynamic> json) =>
      _$OcrLineDtoFromJson(json);
}

@freezed
class OcrBoundingBoxDto with _$OcrBoundingBoxDto {
  const factory OcrBoundingBoxDto({
    required int x,
    required int y,
    required int width,
    required int height,
  }) = _OcrBoundingBoxDto;

  factory OcrBoundingBoxDto.fromJson(Map<String, dynamic> json) =>
      _$OcrBoundingBoxDtoFromJson(json);
}
