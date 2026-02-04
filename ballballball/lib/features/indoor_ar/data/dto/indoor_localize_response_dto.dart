import 'package:freezed_annotation/freezed_annotation.dart';

part 'indoor_localize_response_dto.freezed.dart';
part 'indoor_localize_response_dto.g.dart';

@freezed
class IndoorLocalizeResponseDto with _$IndoorLocalizeResponseDto {
  const factory IndoorLocalizeResponseDto({
    required String status,
    IndoorLocalizeBestDto? best,
    @Default([]) List<IndoorLocalizeCandidateDto> candidates,
    String? reason,
  }) = _IndoorLocalizeResponseDto;

  factory IndoorLocalizeResponseDto.fromJson(Map<String, dynamic> json) =>
      _$IndoorLocalizeResponseDtoFromJson(json);
}

@freezed
class IndoorLocalizeBestDto with _$IndoorLocalizeBestDto {
  const factory IndoorLocalizeBestDto({
    required int landmarkId,
    String? imageKey,
    required String canonicalText,
    required double x,
    required double y,
    double? yawDeg,
    double? score,
  }) = _IndoorLocalizeBestDto;

  factory IndoorLocalizeBestDto.fromJson(Map<String, dynamic> json) =>
      _$IndoorLocalizeBestDtoFromJson(json);
}

@freezed
class IndoorLocalizeCandidateDto with _$IndoorLocalizeCandidateDto {
  const factory IndoorLocalizeCandidateDto({
    required int landmarkId,
    String? imageKey,
    required String canonicalText,
    required double x,
    required double y,
    double? yawDeg,
    double? score,
  }) = _IndoorLocalizeCandidateDto;

  factory IndoorLocalizeCandidateDto.fromJson(Map<String, dynamic> json) =>
      _$IndoorLocalizeCandidateDtoFromJson(json);
}
