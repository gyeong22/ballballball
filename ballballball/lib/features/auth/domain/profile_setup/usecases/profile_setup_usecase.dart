import '../profile_setup_entity.dart';
import '../profile_setup_repository.dart';
import '../team_entity.dart';
import '../baseball_level_entity.dart';
class ProfileSetupUseCase {
  final ProfileSetupRepository _repository;

  const ProfileSetupUseCase(this._repository);

  Future<ProfileSetupEntity> saveProfile(ProfileSetupEntity profile) {
    return _repository.saveProfile(profile);
  }

  Future<bool> checkNickname(String nickname) {
    return _repository.checkNickname(nickname);
  }

  Future<List<TeamEntity>> fetchTeams() {
    return _repository.fetchTeams();
  }

  Future<List<BaseballLevelEntity>> fetchBaseballLevels() {
    return _repository.fetchBaseballLevels();
  }
}
