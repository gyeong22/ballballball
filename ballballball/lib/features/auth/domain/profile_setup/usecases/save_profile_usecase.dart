import '../profile_setup_entity.dart';
import '../profile_setup_repository.dart';

class SaveProfileUseCase {
  final ProfileSetupRepository _repository;

  const SaveProfileUseCase(this._repository);

  Future<ProfileSetupEntity> call(ProfileSetupEntity profile) {
    return _repository.saveProfile(profile);
  }
}
