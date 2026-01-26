import 'profile_setup_entity.dart';
import 'team_entity.dart';
import 'baseball_level_entity.dart';
abstract class ProfileSetupRepository {
  Future<ProfileSetupEntity> saveProfile(ProfileSetupEntity profile);
  Future<bool> checkNickname(String nickname);
  Future<List<TeamEntity>> fetchTeams();
  Future<List<BaseballLevelEntity>> fetchBaseballLevels();
}
