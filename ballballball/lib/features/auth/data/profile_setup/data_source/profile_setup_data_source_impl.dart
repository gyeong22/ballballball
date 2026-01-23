import '../profile_setup_dto.dart';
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
}
