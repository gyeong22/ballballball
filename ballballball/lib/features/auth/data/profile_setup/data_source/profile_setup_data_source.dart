import '../profile_setup_dto.dart';
abstract class ProfileSetupDataSource {
  Future<ProfileSetupDto> saveProfile(ProfileSetupDto profile);
  Future<bool> checkNickname(String nickname);
}