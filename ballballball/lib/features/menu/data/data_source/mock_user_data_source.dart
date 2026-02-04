import '../../../auth/data/profile_setup/dto/api_response_dto.dart';
import '../dto/user/user_dto.dart';
import '../dto/profile_edit/profile_edit_response_dto.dart';
import '../dto/profile_image/profile_image_response_dto.dart';
import '../dto/presigned_url/presigned_url_response_dto.dart';
import 'user_data_source.dart';

/// Mock UserDataSource (개발/테스트용)
class MockUserDataSource implements UserDataSource {
  @override
  Future<ApiResponseDto<UserDto>> fetchMyProfile() async {
    // 네트워크 지연 시뮬레이션
    await Future.delayed(const Duration(milliseconds: 500));

    return ApiResponseDto(
      success: true,
      code: 'SUCCESS',
      message: '',
      data: const UserDto(
        profileImageUrl: null,
        nickname: '집가고싶은싸피생',
        email: 'ssafy123@email.com',
        comment: '안녕하세요 집가고 싶은 싸피생입니다. 기아타이거즈를 응원하고 있어요',
        companionTemperature: 37.5,
        favoriteTeam: 'KIA TIGERS',
        gameCount: 10,
        companionCount: 10,
      ),
    );
  }

  @override
  Future<ApiResponseDto<ProfileEditResponseDto>> editProfile({
    String? nickname,
    String? comment,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));

    return ApiResponseDto(
      success: true,
      code: 'SUCCESS',
      message: '프로필이 수정되었습니다.',
      data: ProfileEditResponseDto(
        profileImageUrl: null,
        nickname: nickname ?? '집가고싶은싸피생',
        comment: comment ?? '안녕하세요 집가고 싶은 싸피생입니다.',
      ),
    );
  }

  @override
  Future<ApiResponseDto<ProfileImageResponseDto>> updateProfileImage({
    required String key,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));

    return ApiResponseDto(
      success: true,
      code: 'SUCCESS',
      message: '',
      data: ProfileImageResponseDto(
        key: key,
        url: 'https://ballball3-s3-bucket.s3.ap-northeast-2.amazonaws.com/$key',
      ),
    );
  }

  @override
  Future<ApiResponseDto<PresignedUrlResponseDto>> getPresignedUrl({
    required String contentType,
    required String folder,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));

    return ApiResponseDto(
      success: true,
      code: 'SUCCESS',
      message: '',
      data: PresignedUrlResponseDto(
        key: 'ball3/$folder/mock-uuid',
        uploadUrl: 'https://ballball3-s3-bucket.s3.ap-northeast-2.amazonaws.com/mock-presigned-url',
        expiresInSeconds: 600,
      ),
    );
  }
}
