import '../profile_setup_repository.dart';
import '../team_entity.dart';

class GetTeamsUseCase {
  final ProfileSetupRepository _repository;

  const GetTeamsUseCase(this._repository);

  Future<List<TeamEntity>> call() {
    return _repository.getTeams();
  }
}
