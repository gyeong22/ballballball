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
    final dto = ProfileSetupMapper.toRequestDto(profile);
    final response = await _dataSource.postProfile(dto);
    return ProfileSetupMapper.toEntity(response.data);
  }

  @override
  Future<bool> checkNicknameAvailability(String nickname) async {
    final response = await _dataSource.fetchNicknameAvailability(nickname);
    return response.data.available;
  }

  @override
  Future<List<TeamEntity>> getTeams() async {
    final response = await _dataSource.fetchTeams();
    return response.data.map(ProfileSetupMapper.toTeamEntity).toList();
  }

  @override
  Future<List<BaseballLevelEntity>> getBaseballLevels() async {
    final response = await _dataSource.fetchBaseballLevels();
    return response.data.map(ProfileSetupMapper.toBaseballLevelEntity).toList();
  }
}
