import 'package:freezed_annotation/freezed_annotation.dart';

part 'indoor_route_response_dto.freezed.dart';
part 'indoor_route_response_dto.g.dart';

@freezed
class IndoorRouteResponseDto with _$IndoorRouteResponseDto {
  const factory IndoorRouteResponseDto({
    required String routeId,
    required int mapId,
    required IndoorPointDto start,
    required IndoorDestinationDto destination,
    required double distanceMeters,
    @Default([]) List<IndoorPointDto> polyline,
    @Default([]) List<IndoorWaypointDto> waypoints,
    @Default([]) List<IndoorTurnDto> turns,
  }) = _IndoorRouteResponseDto;

  factory IndoorRouteResponseDto.fromJson(Map<String, dynamic> json) =>
      _$IndoorRouteResponseDtoFromJson(json);
}

@freezed
class IndoorDestinationDto with _$IndoorDestinationDto {
  const factory IndoorDestinationDto({
    required int poiId,
    required String name,
    required double x,
    required double y,
  }) = _IndoorDestinationDto;

  factory IndoorDestinationDto.fromJson(Map<String, dynamic> json) =>
      _$IndoorDestinationDtoFromJson(json);
}

@freezed
class IndoorWaypointDto with _$IndoorWaypointDto {
  const factory IndoorWaypointDto({
    required int idx,
    required double x,
    required double y,
    required String kind,
  }) = _IndoorWaypointDto;

  factory IndoorWaypointDto.fromJson(Map<String, dynamic> json) =>
      _$IndoorWaypointDtoFromJson(json);
}

@freezed
class IndoorTurnDto with _$IndoorTurnDto {
  const factory IndoorTurnDto({
    required int waypointIdx,
    required String type,
    required double angleDeg,
  }) = _IndoorTurnDto;

  factory IndoorTurnDto.fromJson(Map<String, dynamic> json) =>
      _$IndoorTurnDtoFromJson(json);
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
