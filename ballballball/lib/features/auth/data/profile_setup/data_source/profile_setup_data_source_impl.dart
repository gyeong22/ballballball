import '../profile_setup_dto.dart';
import '../team_dto.dart';
import '../baseball_level_dto.dart';
import 'profile_setup_data_source.dart';

class ProfileSetupDataSourceImpl implements ProfileSetupDataSource {
  const ProfileSetupDataSourceImpl();

  @override
  Future<ProfileSetupDto> saveProfile(ProfileSetupDto profile) async {
    // TODO: Implement profile setup API.
    throw UnimplementedError('Profile setup API not wired yet.');
  }

  @override
  Future<bool> checkNickname(String nickname) async {
    // TODO: Implement nickname duplication check API.
    throw UnimplementedError('Nickname check API not wired yet.');
  }

  @override
  Future<List<TeamDto>> fetchTeams() async {
    // TODO: Implement teams API.
    throw UnimplementedError('Teams API not wired yet.');
  }

  @override
  Future<List<BaseballLevelDto>> fetchBaseballLevels() async {
    // TODO: Implement baseball level API.
    throw UnimplementedError('Baseball level API not wired yet.');
  }
}
