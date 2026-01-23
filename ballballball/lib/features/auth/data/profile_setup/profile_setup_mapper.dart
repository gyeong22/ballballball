import '../../domain/profile_setup/profile_setup_entity.dart';
import 'profile_setup_dto.dart';
class ProfileSetupMapper {
  const ProfileSetupMapper._();

  static ProfileSetupEntity toEntity(ProfileSetupDto dto) {
    return ProfileSetupEntity(
      nickname: dto.nickname,
      favoriteTeam: dto.favoriteTeam,
      fandomLevel: dto.fandomLevel,
    );
  }

  static ProfileSetupDto toDto(ProfileSetupEntity entity) {
    return ProfileSetupDto(
      nickname: entity.nickname,
      favoriteTeam: entity.favoriteTeam,
      fandomLevel: entity.fandomLevel,
    );
  }
}