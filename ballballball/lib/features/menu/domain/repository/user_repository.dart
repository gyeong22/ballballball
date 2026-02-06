import '../entity/user_entity.dart';
import '../entity/profile_edit_entity.dart';
import '../entity/profile_image_entity.dart';
import '../entity/presigned_url_entity.dart';

/// 사용자 Repository 인터페이스
abstract interface class UserRepository {
  /// 내 정보 조회
  Future<UserEntity> fetchMyProfile();

  /// 다른 유저 프로필 조회
  Future<UserEntity> fetchUserProfile(int userId);

  /// 프로필 수정
  Future<ProfileEditEntity> editProfile({
    String? nickname,
    String? comment,
  });

  /// 프로필 사진 수정
  Future<ProfileImageEntity> updateProfileImage({
    required String key,
  });

  /// Presigned URL 요청 (미디어 업로드용)
  Future<PresignedUrlEntity> getPresignedUrl({
    required String contentType,
    required String folder,
  });

  /// 닉네임 사용 가능 여부 확인
  Future<bool> checkNicknameAvailability(String nickname);
}
