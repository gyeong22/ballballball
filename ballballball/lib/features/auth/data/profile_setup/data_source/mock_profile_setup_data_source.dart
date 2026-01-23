import '../profile_setup_dto.dart';
import 'profile_setup_data_source.dart';
class MockProfileSetupDataSource implements ProfileSetupDataSource {
  @override
  Future<ProfileSetupDto> saveProfile(ProfileSetupDto profile) async {
    return profile;
  }

  @override
  Future<bool> checkNickname(String nickname) async {
    final trimmed = nickname.trim();
    return trimmed.isNotEmpty && trimmed.length >= 2;
  }
}