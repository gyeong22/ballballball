import 'package:dio/dio.dart';
import 'indoor_ar_data_source.dart';
import '../dto/indoor_localize_request_dto.dart';
import '../dto/indoor_localize_response_dto.dart';
import '../dto/indoor_route_request_dto.dart';
import '../dto/indoor_route_response_dto.dart';

class IndoorArDataSourceImpl implements IndoorArDataSource {
  IndoorArDataSourceImpl(this._dio);

  final Dio _dio;

  @override
  Future<IndoorLocalizeResponseDto> localize(IndoorLocalizeRequestDto request) async {
    final res = await _dio.post(
      '/api/v1/indoor/localize',
      data: request.toJson(),
    );
    return IndoorLocalizeResponseDto.fromJson(res.data as Map<String, dynamic>);
  }

  @override
  Future<IndoorRouteResponseDto> createRoute(IndoorRouteRequestDto request) async {
    final res = await _dio.post(
      '/api/v1/indoor/routes',
      data: request.toJson(),
    );
    return IndoorRouteResponseDto.fromJson(res.data as Map<String, dynamic>);
  }
}
