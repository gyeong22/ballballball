import '../profile_setup_dto.dart';
import '../team_dto.dart';
import '../baseball_level_dto.dart';
import 'profile_setup_data_source.dart';
class MockProfileSetupDataSource implements ProfileSetupDataSource {
  static const _takenNicknames = [
    '관리자',
    '뽈뽈뽈',
    '게스트',
  ];

  static const _teams = [
    TeamDto(id: 1, name: 'KIA 타이거즈'),
    TeamDto(id: 2, name: '삼성 라이온즈'),
    TeamDto(id: 3, name: 'LG 트윈스'),
    TeamDto(id: 4, name: '두산 베어스'),
    TeamDto(id: 5, name: 'SSG 랜더스'),
    TeamDto(id: 6, name: 'NC 다이노스'),
    TeamDto(id: 7, name: 'KT 위즈'),
    TeamDto(id: 8, name: '한화 이글스'),
    TeamDto(id: 9, name: '롯데 자이언츠'),
    TeamDto(id: 10, name: '키움 히어로즈'),
    TeamDto(id: 11, name: '응원하고 있는 팀이 없어요'),
  ];

  static const _levels = [
    BaseballLevelDto(code: 'NEWBIE', label: '뉴비'),
    BaseballLevelDto(code: 'VETERAN', label: '고인물'),
  ];

  @override
  Future<ProfileSetupDto> saveProfile(ProfileSetupDto profile) async {
    await Future.delayed(const Duration(milliseconds: 250));
    final isValid = await checkNickname(profile.nickname);
    final teamExists = _teams.any((team) => team.id == profile.favoriteTeamId);
    final levelExists =
        _levels.any((level) => level.code == profile.baseballLevel);

    if (!isValid || !teamExists || !levelExists) {
      throw StateError('Invalid profile setup payload.');
    }

    return ProfileSetupDto(
      nickname: profile.nickname,
      favoriteTeamId: profile.favoriteTeamId,
      baseballLevel: profile.baseballLevel,
      userId: 12,
      signupCompleted: true,
    );
  }

  @override
  Future<bool> checkNickname(String nickname) async {
    await Future.delayed(const Duration(milliseconds: 200));
    final trimmed = nickname.trim();
    if (trimmed.isEmpty || trimmed.length < 2) {
      return false;
    }
    return !_takenNicknames
        .any((value) => value.toLowerCase() == trimmed.toLowerCase());
  }

  @override
  Future<List<TeamDto>> fetchTeams() async {
    await Future.delayed(const Duration(milliseconds: 200));
    return List<TeamDto>.from(_teams);
  }

  @override
  Future<List<BaseballLevelDto>> fetchBaseballLevels() async {
    await Future.delayed(const Duration(milliseconds: 200));
    return List<BaseballLevelDto>.from(_levels);
  }
}
