import '../../domain/entity/community_user_entity.dart';
import '../dto/user/community_user_dto.dart';

class CommunityUserMapper {
  const CommunityUserMapper._();

  static CommunityUserEntity toEntity(CommunityUserDto dto) {
    return CommunityUserEntity(
      id: dto.userId,
      nickname: dto.nickname,
      profileImageUrl: dto.profileImageUrl,
    );
  }

  static CommunityUserDto toDto(CommunityUserEntity entity) {
    return CommunityUserDto(
      userId: entity.id,
      nickname: entity.nickname,
      profileImageUrl: entity.profileImageUrl,
    );
  }
}
