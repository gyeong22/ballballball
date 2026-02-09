import 'package:freezed_annotation/freezed_annotation.dart';

part 'indoor_pois_response_dto.freezed.dart';
part 'indoor_pois_response_dto.g.dart';

@freezed
class IndoorPoisResponseDto with _$IndoorPoisResponseDto {
  const factory IndoorPoisResponseDto({
    required int mapId,
    @Default([]) List<IndoorPoiItemDto> pois,
  }) = _IndoorPoisResponseDto;

  factory IndoorPoisResponseDto.fromJson(Map<String, dynamic> json) =>
      _$IndoorPoisResponseDtoFromJson(json);
}

@freezed
class IndoorPoiItemDto with _$IndoorPoiItemDto {
  const factory IndoorPoiItemDto({
    required int poiId,
    required String name,
    required String category,
    required double x,
    required double y,
  }) = _IndoorPoiItemDto;

  factory IndoorPoiItemDto.fromJson(Map<String, dynamic> json) =>
      _$IndoorPoiItemDtoFromJson(json);
}
