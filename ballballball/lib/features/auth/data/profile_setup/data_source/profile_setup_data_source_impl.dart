import '../dto/api_response_dto.dart';
import '../dto/profile_setup_dto.dart';
import '../dto/team_dto.dart';
import '../dto/baseball_level_dto.dart';
import 'profile_setup_data_source.dart';

class ProfileSetupDataSourceImpl implements ProfileSetupDataSource {
  const ProfileSetupDataSourceImpl();

  @override
  Future<ApiResponseDto<ProfileSetupDto>> postProfile(
    ProfileSetupDto profile,
  ) async {
    // TODO: Implement profile setup API.
    throw UnimplementedError('Profile setup API not wired yet.');
  }

  @override
  Future<ApiResponseDto<bool>> fetchNicknameAvailability(String nickname) async {
    // TODO: Implement nickname duplication check API.
    throw UnimplementedError('Nickname check API not wired yet.');
  }

  @override
  Future<ApiResponseDto<List<TeamDto>>> fetchTeams() async {
    // TODO: Implement teams API.
    throw UnimplementedError('Teams API not wired yet.');
  }

  @override
  Future<ApiResponseDto<List<BaseballLevelDto>>> fetchBaseballLevels() async {
    // TODO: Implement baseball level API.
    throw UnimplementedError('Baseball level API not wired yet.');
  }
}
