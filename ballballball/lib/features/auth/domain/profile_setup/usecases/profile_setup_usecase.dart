import '../profile_setup_entity.dart';
import '../profile_setup_repository.dart';
class ProfileSetupUseCase {
  final ProfileSetupRepository _repository;

  const ProfileSetupUseCase(this._repository);

  Future<ProfileSetupEntity> saveProfile(ProfileSetupEntity profile) {
    return _repository.saveProfile(profile);
  }

  Future<bool> checkNickname(String nickname) {
    return _repository.checkNickname(nickname);
  }
}