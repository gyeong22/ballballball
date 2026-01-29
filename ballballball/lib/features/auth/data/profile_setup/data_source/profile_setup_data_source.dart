import '../dto/api_response_dto.dart';
import '../dto/profile_setup_dto.dart';
import '../dto/team_dto.dart';
import '../dto/baseball_level_dto.dart';

abstract interface class ProfileSetupDataSource {
  Future<ApiResponseDto<ProfileSetupDto>> postProfile(ProfileSetupDto profile);
  Future<ApiResponseDto<bool>> fetchNicknameAvailability(String nickname);
  Future<ApiResponseDto<List<TeamDto>>> fetchTeams();
  Future<ApiResponseDto<List<BaseballLevelDto>>> fetchBaseballLevels();
}
