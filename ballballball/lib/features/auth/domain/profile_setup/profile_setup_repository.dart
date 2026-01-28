import 'profile_setup_entity.dart';
import 'team_entity.dart';
import 'baseball_level_entity.dart';

abstract interface class ProfileSetupRepository {
  Future<ProfileSetupEntity> saveProfile(ProfileSetupEntity profile);
  Future<bool> checkNicknameAvailability(String nickname);
  Future<List<TeamEntity>> getTeams();
  Future<List<BaseballLevelEntity>> getBaseballLevels();
}
