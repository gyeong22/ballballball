import '../dto/api_response_dto.dart';
import '../dto/profile_setup_dto.dart';
import '../dto/team_dto.dart';
import '../dto/baseball_level_dto.dart';
import 'profile_setup_data_source.dart';

class MockProfileSetupDataSource implements ProfileSetupDataSource {
  static const _takenNicknames = [
    '관리자',
    '볼볼볼',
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
    TeamDto(id: 11, name: '응원하고 있는 팀이 없어요.'),
  ];

  static const _levels = [
    BaseballLevelDto(code: 'NEWBIE', label: '뉴비 입니다.'),
    BaseballLevelDto(code: 'VETERAN', label: '고인물 입니다.'),
  ];

  @override
  Future<ApiResponseDto<ProfileSetupDto>> postProfile(
    ProfileSetupDto profile,
  ) async {
    await Future.delayed(const Duration(milliseconds: 250));
    final isValid = await fetchNicknameAvailability(profile.nickname);
    final isAvailable = isValid.data;
    final teamExists = _teams.any((team) => team.id == profile.favoriteTeamId);
    final levelExists =
        _levels.any((level) => level.code == profile.baseballLevel);

    if (!isAvailable || !teamExists || !levelExists) {
      throw StateError('Invalid profile setup payload.');
    }

    return ApiResponseDto(
      success: true,
      code: 'SUCCESS',
      message: 'PROFILE_UPDATED',
      data: ProfileSetupDto(
        nickname: profile.nickname,
        favoriteTeamId: profile.favoriteTeamId,
        baseballLevel: profile.baseballLevel,
        userId: 12,
        signupCompleted: true,
      ),
    );
  }

  @override
  Future<ApiResponseDto<bool>> fetchNicknameAvailability(String nickname) async {
    await Future.delayed(const Duration(milliseconds: 200));
    final trimmed = nickname.trim();
    final available = trimmed.isNotEmpty &&
        trimmed.length >= 2 &&
        !_takenNicknames
            .any((value) => value.toLowerCase() == trimmed.toLowerCase());
    return ApiResponseDto(
      success: true,
      code: 'SUCCESS',
      message: available ? 'NICKNAME_AVAILABLE' : 'NICKNAME_TAKEN',
      data: available,
    );
  }

  @override
  Future<ApiResponseDto<List<TeamDto>>> fetchTeams() async {
    await Future.delayed(const Duration(milliseconds: 200));
    return ApiResponseDto(
      success: true,
      code: 'SUCCESS',
      message: 'TEAMS_FETCHED',
      data: List<TeamDto>.from(_teams),
    );
  }

  @override
  Future<ApiResponseDto<List<BaseballLevelDto>>> fetchBaseballLevels() async {
    await Future.delayed(const Duration(milliseconds: 200));
    return ApiResponseDto(
      success: true,
      code: 'SUCCESS',
      message: 'BASEBALL_LEVELS_FETCHED',
      data: List<BaseballLevelDto>.from(_levels),
    );
  }
}
