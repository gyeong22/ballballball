import 'profile_setup_entity.dart';
abstract class ProfileSetupRepository {
  Future<ProfileSetupEntity> saveProfile(ProfileSetupEntity profile);
  Future<bool> checkNickname(String nickname);
}