import 'package:freezed_annotation/freezed_annotation.dart';

part 'indoor_landmarks_response_dto.freezed.dart';
part 'indoor_landmarks_response_dto.g.dart';

@freezed
class IndoorLandmarksResponseDto with _$IndoorLandmarksResponseDto {
  const factory IndoorLandmarksResponseDto({
    required int mapId,
    @Default([]) List<IndoorLandmarkItemDto> landmarks,
  }) = _IndoorLandmarksResponseDto;

  factory IndoorLandmarksResponseDto.fromJson(Map<String, dynamic> json) =>
      _$IndoorLandmarksResponseDtoFromJson(json);
}

@freezed
class IndoorLandmarkItemDto with _$IndoorLandmarkItemDto {
  const factory IndoorLandmarkItemDto({
    required int landmarkId,
    required String canonicalText,
    @Default([]) List<String> aliases,
    required String type,
    String? imageKey,
    required double x,
    required double y,
    double? yawDeg,
    @Default(0) int priority,
  }) = _IndoorLandmarkItemDto;

  factory IndoorLandmarkItemDto.fromJson(Map<String, dynamic> json) =>
      _$IndoorLandmarkItemDtoFromJson(json);
}
