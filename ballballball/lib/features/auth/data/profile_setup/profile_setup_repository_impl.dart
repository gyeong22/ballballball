import '../../domain/profile_setup/profile_setup_entity.dart';
import '../../domain/profile_setup/profile_setup_repository.dart';
import '../../domain/profile_setup/team_entity.dart';
import '../../domain/profile_setup/baseball_level_entity.dart';
import 'data_source/profile_setup_data_source.dart';
import 'profile_setup_mapper.dart';
class ProfileSetupRepositoryImpl implements ProfileSetupRepository {
  final ProfileSetupDataSource _dataSource;

  const ProfileSetupRepositoryImpl(this._dataSource);

  @override
  Future<ProfileSetupEntity> saveProfile(ProfileSetupEntity profile) async {
    final dto = ProfileSetupMapper.toDto(profile);
    final saved = await _dataSource.saveProfile(dto);
    return ProfileSetupMapper.toEntity(saved);
  }

  @override
  Future<bool> checkNickname(String nickname) {
    return _dataSource.checkNickname(nickname);
  }

  @override
  Future<List<TeamEntity>> fetchTeams() async {
    final dtos = await _dataSource.fetchTeams();
    return dtos.map(ProfileSetupMapper.toTeamEntity).toList();
  }

  @override
  Future<List<BaseballLevelEntity>> fetchBaseballLevels() async {
    final dtos = await _dataSource.fetchBaseballLevels();
    return dtos.map(ProfileSetupMapper.toBaseballLevelEntity).toList();
  }
}
