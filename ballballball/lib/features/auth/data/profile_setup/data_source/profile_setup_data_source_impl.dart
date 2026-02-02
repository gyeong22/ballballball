import 'package:dio/dio.dart';

import '../dto/api_response_dto.dart';
import '../dto/profile_setup_dto.dart';
import '../dto/team_dto.dart';
import '../dto/baseball_level_dto.dart';
import '../dto/nickname_check_dto.dart';
import 'profile_setup_data_source.dart';

class ProfileSetupDataSourceImpl implements ProfileSetupDataSource {
  final Dio _dio;

  const ProfileSetupDataSourceImpl(this._dio);

  @override
  Future<ApiResponseDto<ProfileSetupDto>> postProfile(
    ProfileSetupRequestDto request,
  ) async {
    final response = await _dio.patch(
      '/api/v1/users/me/profile',
      data: request.toJson(),
    );
    final data = _extractRoot(response.data);
    return ApiResponseDto.fromJson(
      data,
      (payload) => ProfileSetupDto.fromJson(
        payload as Map<String, dynamic>? ?? {},
      ),
    );
  }

  @override
  Future<ApiResponseDto<NicknameCheckDto>> fetchNicknameAvailability(String nickname) async {
    final response = await _dio.get(
      '/api/v1/users/check-nickname',
      queryParameters: {'nickname': nickname},
    );
    final data = _extractRoot(response.data);
    return ApiResponseDto.fromJson(
      data,
      (payload) {
        if (payload is bool) {
          return NicknameCheckDto(available: payload);
        }
        return NicknameCheckDto.fromJson(
          payload as Map<String, dynamic>? ?? {},
        );
      },
    );
  }

  @override
  Future<ApiResponseDto<List<TeamDto>>> fetchTeams() async {
    final response = await _dio.get('/api/v1/users/teams');
    final data = _extractRoot(response.data);
    return ApiResponseDto.fromJson(
      data,
      (payload) => (payload as List<dynamic>? ?? [])
          .map((e) => TeamDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  @override
  Future<ApiResponseDto<List<BaseballLevelDto>>> fetchBaseballLevels() async {
    final response = await _dio.get('/api/v1/users/baseball-level');
    final data = _extractRoot(response.data);
    return ApiResponseDto.fromJson(
      data,
      (payload) => (payload as List<dynamic>? ?? [])
          .map((e) => BaseballLevelDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> _extractRoot(dynamic responseData) {
    if (responseData is Map<String, dynamic>) {
      return responseData;
    }
    throw StateError('Unexpected response format.');
  }
}
