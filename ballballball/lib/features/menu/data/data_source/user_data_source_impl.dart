import 'package:dio/dio.dart';

import '../../../auth/data/profile_setup/dto/api_response_dto.dart';
import '../dto/user/user_dto.dart';
import '../dto/profile_edit/profile_edit_response_dto.dart';
import '../dto/profile_image/profile_image_response_dto.dart';
import '../dto/presigned_url/presigned_url_response_dto.dart';
import 'user_data_source.dart';

class UserDataSourceImpl implements UserDataSource {
  final Dio _dio;

  UserDataSourceImpl(this._dio);

  @override
  Future<ApiResponseDto<UserDto>> fetchMyProfile() async {
    final response = await _dio.get('/api/v1/users/me');
    return ApiResponseDto.fromJson(
      response.data as Map<String, dynamic>,
      (data) => UserDto.fromJson(data as Map<String, dynamic>),
    );
  }

  @override
  Future<ApiResponseDto<UserDto>> fetchUserProfile(int userId) async {
    final response = await _dio.get('/api/v1/users/$userId');
    return ApiResponseDto.fromJson(
      response.data as Map<String, dynamic>,
      (data) => UserDto.fromJson(data as Map<String, dynamic>),
    );
  }

  @override
  Future<ApiResponseDto<ProfileEditResponseDto>> editProfile({
    String? nickname,
    String? comment,
  }) async {
    final response = await _dio.patch(
      '/api/v1/users/me',
      queryParameters: {
        if (nickname != null) 'nickname': nickname,
        if (comment != null) 'comment': comment,
      },
    );
    return ApiResponseDto.fromJson(
      response.data as Map<String, dynamic>,
      (data) => ProfileEditResponseDto.fromJson(data as Map<String, dynamic>? ?? {}),
    );
  }

  @override
  Future<ApiResponseDto<ProfileImageResponseDto>> updateProfileImage({
    required String key,
  }) async {
    final response = await _dio.patch(
      '/api/v1/users/me/profile-image',
      data: {'key': key},
    );
    return ApiResponseDto.fromJson(
      response.data as Map<String, dynamic>,
      (data) => ProfileImageResponseDto.fromJson(data as Map<String, dynamic>),
    );
  }

  @override
  Future<ApiResponseDto<PresignedUrlResponseDto>> getPresignedUrl({
    required String contentType,
    required String folder,
  }) async {
    final response = await _dio.post(
      '/api/v1/files/presign-put',
      data: {
        'contentType': contentType,
        'folder': folder,
      },
    );
    return ApiResponseDto.fromJson(
      response.data as Map<String, dynamic>,
      (data) => PresignedUrlResponseDto.fromJson(data as Map<String, dynamic>),
    );
  }

  @override
  Future<bool> fetchNicknameAvailability(String nickname) async {
    final response = await _dio.get(
      '/api/v1/users/check-nickname',
      queryParameters: {'nickname': nickname},
    );
    final data = response.data as Map<String, dynamic>;
    final payload = data['data'];
    if (payload is bool) return payload;
    if (payload is Map<String, dynamic>) return payload['available'] as bool? ?? false;
    return false;
  }
}
