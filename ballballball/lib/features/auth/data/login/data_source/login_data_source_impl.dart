import 'package:dio/dio.dart';

import '../../profile_setup/dto/api_response_dto.dart';
import '../dto/kakao_authorize_url_dto.dart';
import '../dto/naver_authorize_url_dto.dart';
import 'login_data_source.dart';
import '../dto/login_dto.dart';

class LoginDataSourceImpl implements LoginDataSource {
  final Dio _dio;

  const LoginDataSourceImpl(this._dio);

  @override
  Future<ApiResponseDto<NaverAuthorizeUrlDto>> fetchNaverAuthorizeUrl() async {
    final response = await _dio.get('/api/v1/auth/naver/authorize-url');
    final data = _extractRoot(response.data);
    return ApiResponseDto.fromJson(
      data,
      (payload) => NaverAuthorizeUrlDto.fromJson(
        payload as Map<String, dynamic>? ?? {},
      ),
    );
  }

  @override
  Future<ApiResponseDto<LoginDto>> loginWithNaver({
    required String code,
    required String state,
  }) async {
    final response = await _dio.get(
      '/api/v1/auth/naver/callback',
      queryParameters: {
        'code': code,
        'state': state,
      },
    );
    final data = _extractRoot(response.data);
    return ApiResponseDto.fromJson(
      data,
      (payload) => LoginDto.fromJson(
        payload as Map<String, dynamic>? ?? {},
      ),
    );
  }

  @override
  Future<ApiResponseDto<KakaoAuthorizeUrlDto>> fetchKakaoAuthorizeUrl() async {
    final response = await _dio.get('/api/v1/auth/kakao/authorize-url');
    final data = _extractRoot(response.data);
    return ApiResponseDto.fromJson(
      data,
      (payload) => KakaoAuthorizeUrlDto.fromJson(
        payload as Map<String, dynamic>? ?? {},
      ),
    );
  }

  @override
  Future<ApiResponseDto<LoginDto>> loginWithKakao({
    required String code,
    required String state,
  }) async {
    final response = await _dio.get(
      '/api/v1/auth/kakao/callback',
      queryParameters: {
        'code': code,
        'state': state,
      },
    );
    final data = _extractRoot(response.data);
    return ApiResponseDto.fromJson(
      data,
      (payload) => LoginDto.fromJson(
        payload as Map<String, dynamic>? ?? {},
      ),
    );
  }

  Map<String, dynamic> _extractRoot(dynamic responseData) {
    if (responseData is Map<String, dynamic>) {
      return responseData;
    }
    throw StateError('Unexpected response format.');
  }
}
