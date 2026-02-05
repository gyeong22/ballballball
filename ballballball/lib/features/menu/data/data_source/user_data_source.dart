import '../../../auth/data/profile_setup/dto/api_response_dto.dart';
import '../dto/user/user_dto.dart';
import '../dto/profile_edit/profile_edit_response_dto.dart';
import '../dto/profile_image/profile_image_response_dto.dart';
import '../dto/presigned_url/presigned_url_response_dto.dart';

abstract interface class UserDataSource {
  /// 내 정보 조회
  /// GET /api/v1/users/me
  Future<ApiResponseDto<UserDto>> fetchMyProfile();

  /// 다른 유저 프로필 조회
  /// GET /api/v1/users/{userId}
  Future<ApiResponseDto<UserDto>> fetchUserProfile(int userId);

  /// 프로필 수정
  /// PATCH /api/v1/users/me-edit
  Future<ApiResponseDto<ProfileEditResponseDto>> editProfile({
    String? nickname,
    String? comment,
  });

  /// 프로필 사진 수정
  /// PATCH /api/v1/users/me/profile-image
  Future<ApiResponseDto<ProfileImageResponseDto>> updateProfileImage({
    required String key,
  });

  /// 미디어 업로드용 Presigned URL 요청
  /// POST /api/v1/files/presign-put
  Future<ApiResponseDto<PresignedUrlResponseDto>> getPresignedUrl({
    required String contentType,
    required String folder,
  });

  /// 닉네임 사용 가능 여부 확인
  /// GET /api/v1/users/check-nickname
  Future<bool> fetchNicknameAvailability(String nickname);
}
