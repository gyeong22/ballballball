import '../dto/indoor_localize_request_dto.dart';
import '../dto/indoor_localize_response_dto.dart';
import '../dto/indoor_route_request_dto.dart';
import '../dto/indoor_route_response_dto.dart';

abstract class IndoorArDataSource {
  Future<IndoorLocalizeResponseDto> localize(IndoorLocalizeRequestDto request);
  Future<IndoorRouteResponseDto> createRoute(IndoorRouteRequestDto request);
}
