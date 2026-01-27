import '../../domain/profile_setup/profile_setup_entity.dart';
import '../../domain/profile_setup/team_entity.dart';
import '../../domain/profile_setup/baseball_level_entity.dart';
import 'dto/team_dto.dart';
import 'dto/baseball_level_dto.dart';
import 'dto/profile_setup_dto.dart';
class ProfileSetupMapper {
  const ProfileSetupMapper._();

  static ProfileSetupEntity toEntity(ProfileSetupDto dto) {
    return ProfileSetupEntity(
      nickname: dto.nickname,
      favoriteTeamId: dto.favoriteTeamId,
      baseballLevel: dto.baseballLevel,
      userId: dto.userId,
      signupCompleted: dto.signupCompleted,
    );
  }

  static ProfileSetupDto toDto(ProfileSetupEntity entity) {
    return ProfileSetupDto(
      nickname: entity.nickname,
      favoriteTeamId: entity.favoriteTeamId,
      baseballLevel: entity.baseballLevel,
      userId: entity.userId,
      signupCompleted: entity.signupCompleted,
    );
  }

  static TeamEntity toTeamEntity(TeamDto dto) {
    return TeamEntity(
      id: dto.id,
      name: dto.name,
    );
  }

  static TeamDto toTeamDto(TeamEntity entity) {
    return TeamDto(
      id: entity.id,
      name: entity.name,
    );
  }

  static BaseballLevelEntity toBaseballLevelEntity(BaseballLevelDto dto) {
    return BaseballLevelEntity(
      code: dto.code,
      label: dto.label,
    );
  }

  static BaseballLevelDto toBaseballLevelDto(BaseballLevelEntity entity) {
    return BaseballLevelDto(
      code: entity.code,
      label: entity.label,
    );
  }
}
