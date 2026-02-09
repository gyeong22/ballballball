import 'package:dio/dio.dart';
import 'indoor_ar_data_source.dart';
import '../dto/indoor_landmarks_response_dto.dart';
import '../dto/indoor_localize_request_dto.dart';
import '../dto/indoor_localize_response_dto.dart';
import '../dto/indoor_pois_response_dto.dart';
import '../dto/indoor_route_request_dto.dart';
import '../dto/indoor_route_response_dto.dart';

class IndoorArDataSourceImpl implements IndoorArDataSource {
  IndoorArDataSourceImpl(this._dio);

  final Dio _dio;

  @override
  Future<IndoorPoisResponseDto> getPois(int mapId,
      {String? category}) async {
    final res = await _dio.get(
      '/api/v1/indoor/maps/$mapId/pois',
      queryParameters: category == null ? null : {'category': category},
    );
    return IndoorPoisResponseDto.fromJson(
        res.data['data'] as Map<String, dynamic>);
  }

  @override
  Future<IndoorLandmarksResponseDto> getLandmarks(
    int mapId, {
    String? type,
    String? q,
    int? limit,
    int? offset,
  }) async {
    final params = <String, dynamic>{};
    if (type != null) params['type'] = type;
    if (q != null) params['q'] = q;
    if (limit != null) params['limit'] = limit;
    if (offset != null) params['offset'] = offset;

    final res = await _dio.get(
      '/api/v1/indoor/maps/$mapId/landmarks',
      queryParameters: params.isEmpty ? null : params,
    );
    return IndoorLandmarksResponseDto.fromJson(
        res.data['data'] as Map<String, dynamic>);
  }

  @override
  Future<IndoorLocalizeResponseDto> localize(IndoorLocalizeRequestDto request) async {
    final res = await _dio.post(
      '/api/v1/indoor/localize',
      data: request.toJson(),
    );
    return IndoorLocalizeResponseDto.fromJson(
        res.data['data'] as Map<String, dynamic>);
  }

  @override
  Future<IndoorRouteResponseDto> createRoute(IndoorRouteRequestDto request) async {
    final res = await _dio.post(
      '/api/v1/indoor/routes',
      data: request.toJson(),
    );
    return IndoorRouteResponseDto.fromJson(
        res.data['data'] as Map<String, dynamic>);
  }
}
