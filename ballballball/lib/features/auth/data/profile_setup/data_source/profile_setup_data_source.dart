import '../profile_setup_dto.dart';
import '../team_dto.dart';
import '../baseball_level_dto.dart';
abstract class ProfileSetupDataSource {
  Future<ProfileSetupDto> saveProfile(ProfileSetupDto profile);
  Future<bool> checkNickname(String nickname);
  Future<List<TeamDto>> fetchTeams();
  Future<List<BaseballLevelDto>> fetchBaseballLevels();
}
