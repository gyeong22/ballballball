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

  static ProfileSetupRequestDto toRequestDto(ProfileSetupEntity entity) {
    return ProfileSetupRequestDto(
      nickname: entity.nickname,
      teamId: entity.favoriteTeamId,
      level: entity.baseballLevel,
    );
  }

  static TeamEntity toTeamEntity(TeamDto dto) {
    return TeamEntity(
      teamId: dto.teamId,
      name: dto.name,
      code: dto.code,
    );
  }

  static TeamDto toTeamDto(TeamEntity entity) {
    return TeamDto(
      teamId: entity.teamId,
      name: entity.name,
      code: entity.code,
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
