import '../baseball_level_entity.dart';
import '../profile_setup_repository.dart';

class GetBaseballLevelsUseCase {
  final ProfileSetupRepository _repository;

  const GetBaseballLevelsUseCase(this._repository);

  Future<List<BaseballLevelEntity>> call() {
    return _repository.getBaseballLevels();
  }
}
