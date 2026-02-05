import '../../domain/entity/user_entity.dart';
import '../../domain/entity/profile_edit_entity.dart';
import '../../domain/entity/profile_image_entity.dart';
import '../../domain/entity/presigned_url_entity.dart';
import '../dto/user/user_dto.dart';
import '../dto/profile_edit/profile_edit_response_dto.dart';
import '../dto/profile_image/profile_image_response_dto.dart';
import '../dto/presigned_url/presigned_url_response_dto.dart';

/// 사용자 관련 DTO를 Entity로 변환하는 매퍼
class UserMapper {
  /// UserDto → UserEntity
  /// companionTemperature가 null이면 기본값 36.5 사용 (백엔드 미구현)
  static UserEntity toUserEntity(UserDto dto) {
    return UserEntity(
      profileImageUrl: dto.profileImageUrl,
      nickname: dto.nickname,
      email: dto.email,
      comment: dto.comment,
      companionTemperature: dto.companionTemperature ?? 36.5,
      favoriteTeam: dto.favoriteTeam,
      gameCount: dto.gameCount,
      companionCount: dto.companionCount,
      canEdit: dto.canEdit,
    );
  }

  /// ProfileEditResponseDto → ProfileEditEntity
  static ProfileEditEntity toProfileEditEntity(ProfileEditResponseDto dto) {
    return ProfileEditEntity(
      profileImageUrl: dto.profileImageUrl,
      nickname: dto.nickname,
      comment: dto.comment,
    );
  }

  /// ProfileImageResponseDto → ProfileImageEntity
  static ProfileImageEntity toProfileImageEntity(ProfileImageResponseDto dto) {
    return ProfileImageEntity(
      key: dto.key,
      url: dto.url,
    );
  }

  /// PresignedUrlResponseDto → PresignedUrlEntity
  static PresignedUrlEntity toPresignedUrlEntity(PresignedUrlResponseDto dto) {
    return PresignedUrlEntity(
      key: dto.key,
      uploadUrl: dto.uploadUrl,
      expiresInSeconds: dto.expiresInSeconds,
    );
  }
}
