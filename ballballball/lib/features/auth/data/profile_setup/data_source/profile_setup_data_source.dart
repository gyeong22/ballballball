import '../api_response_dto.dart';
import '../profile_setup_dto.dart';
import '../team_dto.dart';
import '../baseball_level_dto.dart';
abstract class ProfileSetupDataSource {
  Future<ApiResponseDto<ProfileSetupDto>> saveProfile(ProfileSetupDto profile);
  Future<ApiResponseDto<bool>> checkNickname(String nickname);
  Future<ApiResponseDto<List<TeamDto>>> fetchTeams();
  Future<ApiResponseDto<List<BaseballLevelDto>>> fetchBaseballLevels();
}
