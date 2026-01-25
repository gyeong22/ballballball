import 'package:dio/dio.dart';

import 'login_data_source.dart';
import '../login_dto.dart';

class LoginDataSourceImpl implements LoginDataSource {
  final Dio _dio;

  const LoginDataSourceImpl(this._dio);

  @override
  Future<LoginDto> loginWithKakao() async {
    // TODO: Implement Kakao login SDK/REST flow.
    throw UnimplementedError('Kakao login not wired yet.');
  }

  @override
  Future<String> fetchNaverAuthorizeUrl() async {
    final response = await _dio.get('/api/v1/auth/naver/authorize-url');
    final data = _extractData(response.data);
    final url = data['authorizeUrl'] as String?;
    if (url == null || url.isEmpty) {
      throw StateError('Naver authorizeUrl is missing.');
    }
    return url;
  }

  @override
  Future<LoginDto> loginWithNaver({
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
    final data = _extractData(response.data);
    return LoginDto.fromJson(data);
  }

  Map<String, dynamic> _extractData(dynamic responseData) {
    if (responseData is Map<String, dynamic>) {
      final data = responseData['data'];
      if (data is Map<String, dynamic>) {
        return data;
      }
      return responseData;
    }
    throw StateError('Unexpected response format.');
  }
}
