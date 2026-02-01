import '../dto/api_response_dto.dart';
import '../dto/profile_setup_dto.dart';
import '../dto/team_dto.dart';
import '../dto/baseball_level_dto.dart';
import '../dto/nickname_check_dto.dart';

abstract interface class ProfileSetupDataSource {
  Future<ApiResponseDto<ProfileSetupDto>> postProfile(ProfileSetupRequestDto request);
  Future<ApiResponseDto<NicknameCheckDto>> fetchNicknameAvailability(String nickname);
  Future<ApiResponseDto<List<TeamDto>>> fetchTeams();
  Future<ApiResponseDto<List<BaseballLevelDto>>> fetchBaseballLevels();
}
