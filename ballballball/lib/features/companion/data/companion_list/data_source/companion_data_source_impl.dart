import 'package:dio/dio.dart';
import '../companion_list_dto.dart';
import '../companion_response_dto.dart';
import '../dto/companion_recommendation_dto.dart';
import 'companion_data_source.dart';

/// 동행 DataSource 실제 API 구현
class CompanionDataSourceImpl implements CompanionDataSource {
  final Dio _dio;

  CompanionDataSourceImpl(this._dio);

  @override
  Future<CompanionResponseDto> fetchCompanions({
    required int page,
    int size = 20,
    String? category,
    String? search,
  }) async {
    // API 호출 (예외는 그대로 throw)
    final response = await _dio.get(
      '/api/v1/companions',
      queryParameters: {
        'page': page,
        'size': size,
        if (category != null) 'category': category,
        if (search != null) 'search': search,
      },
    );

    // API 응답 구조:
    // {
    //   "success": true,
    //   "code": "SUCCESS",
    //   "message": null,
    //   "data": {
    //     "companions": [...],
    //     "page": 0,
    //     "totalPages": 5
    //   }
    // }

    final data = response.data['data'] as Map<String, dynamic>;
    return CompanionResponseDto.fromJson(data);
  }

  @override
  Future<CompanionDto> fetchCompanionById(int id) async {
    final response = await _dio.get('/api/v1/companions/$id');

    final data = response.data['data'] as Map<String, dynamic>;
    return CompanionDto.fromJson(data);
  }

  @override
  Future<int> postCompanion(Map<String, dynamic> data) async {
    final response = await _dio.post(
      '/api/v1/companions',
      data: data,
    );

    final responseData = response.data['data'] as Map<String, dynamic>;
    return responseData['companionId'] as int;
  }

  @override
  Future<void> deleteCompanion(int id) async {
    await _dio.delete('/api/v1/companions/$id');
  }

  @override
  Future<void> updateCompanion(int id, Map<String, dynamic> data) async {
    await _dio.patch(
      '/api/v1/companions/$id',
      data: data,
    );
  }

  @override
  Future<CompanionRecommendationDto> fetchRecommendations({
    required String sessionId,
    int size = 3,
  }) async {
    final response = await _dio.get(
      '/api/v1/companions/recommendations',
      queryParameters: {
        'size': size,
      },
      options: Options(
        headers: {
          'X-Session-Id': sessionId,
        },
      ),
    );

    final data = response.data['data'] as Map<String, dynamic>;
    return CompanionRecommendationDto.fromJson(data);
  }

  @override
  Future<void> postRecommendationClick({
    required String requestId,
    required String sessionId,
    required int companionId,
  }) async {
    await _dio.post(
      '/api/v1/companions/recommendations/click',
      data: {
        'request_id': requestId,
        'session_id': sessionId,
        'companion_id': companionId,
      },
    );
  }
}