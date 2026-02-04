import 'package:freezed_annotation/freezed_annotation.dart';

part 'indoor_localize_request_dto.freezed.dart';
part 'indoor_localize_request_dto.g.dart';

@freezed
class IndoorLocalizeRequestDto with _$IndoorLocalizeRequestDto {
  const factory IndoorLocalizeRequestDto({
    required int mapId,
    required String imageKey,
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
