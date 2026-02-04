import '../dto/indoor_localize_request_dto.dart';
import '../dto/indoor_localize_response_dto.dart';
import '../dto/indoor_pois_response_dto.dart';
import '../dto/indoor_route_request_dto.dart';
import '../dto/indoor_route_response_dto.dart';

abstract class IndoorArDataSource {
  Future<IndoorPoisResponseDto> getPois(int mapId, {String? category});
  Future<IndoorLocalizeResponseDto> localize(IndoorLocalizeRequestDto request);
  Future<IndoorRouteResponseDto> createRoute(IndoorRouteRequestDto request);
}
