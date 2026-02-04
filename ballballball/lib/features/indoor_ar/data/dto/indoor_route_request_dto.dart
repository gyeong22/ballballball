import 'package:freezed_annotation/freezed_annotation.dart';

part 'indoor_route_request_dto.freezed.dart';
part 'indoor_route_request_dto.g.dart';

@freezed
class IndoorRouteRequestDto with _$IndoorRouteRequestDto {
  const factory IndoorRouteRequestDto({
    required int mapId,
    required IndoorPointDto start,
    required int destinationPoiId,
    IndoorRouteOptionsDto? options,
  }) = _IndoorRouteRequestDto;

  factory IndoorRouteRequestDto.fromJson(Map<String, dynamic> json) =>
      _$IndoorRouteRequestDtoFromJson(json);
}

@freezed
class IndoorPointDto with _$IndoorPointDto {
  const factory IndoorPointDto({
    required double x,
    required double y,
  }) = _IndoorPointDto;

  factory IndoorPointDto.fromJson(Map<String, dynamic> json) =>
      _$IndoorPointDtoFromJson(json);
}

@freezed
class IndoorRouteOptionsDto with _$IndoorRouteOptionsDto {
  const factory IndoorRouteOptionsDto({
    @Default(1.5) double waypointSpacingMeters,
    @Default(35.0) double turnAngleThresholdDeg,
  }) = _IndoorRouteOptionsDto;

  factory IndoorRouteOptionsDto.fromJson(Map<String, dynamic> json) =>
      _$IndoorRouteOptionsDtoFromJson(json);
}
