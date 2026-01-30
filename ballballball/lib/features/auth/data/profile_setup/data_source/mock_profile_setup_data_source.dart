import '../dto/api_response_dto.dart';
import '../dto/profile_setup_dto.dart';
import '../dto/team_dto.dart';
import '../dto/baseball_level_dto.dart';
import '../dto/nickname_check_dto.dart';
import 'profile_setup_data_source.dart';

class MockProfileSetupDataSource implements ProfileSetupDataSource {
  static const _takenNicknames = [
    '관리자',
    '볼볼볼',
    '게스트',
  ];

  static const _teams = [
    TeamDto(teamId: 1, name: '응원하는 팀 없음', code: 'NONE'),
    TeamDto(teamId: 2, name: 'KIA 타이거즈', code: 'KIA'),
    TeamDto(teamId: 3, name: '삼성 라이온즈', code: 'SAMSUNG'),
    TeamDto(teamId: 4, name: 'LG 트윈스', code: 'LG'),
    TeamDto(teamId: 5, name: '두산 베어스', code: 'DOOSAN'),
    TeamDto(teamId: 6, name: 'KT 위즈', code: 'KT'),
    TeamDto(teamId: 7, name: 'SSG 랜더스', code: 'SSG'),
    TeamDto(teamId: 8, name: '롯데 자이언츠', code: 'LOTTE'),
    TeamDto(teamId: 9, name: '한화 이글스', code: 'HANWHA'),
    TeamDto(teamId: 10, name: 'NC 다이노스', code: 'NC'),
    TeamDto(teamId: 11, name: '키움 히어로즈', code: 'KIWOOM'),
  ];

  static const _levels = [
    BaseballLevelDto(code: 'NEWBIE', label: '뉴비'),
    BaseballLevelDto(code: 'VETERAN', label: '고인물'),
  ];

  @override
  Future<ApiResponseDto<ProfileSetupDto>> postProfile(
    ProfileSetupRequestDto request,
  ) async {
    await Future.delayed(const Duration(milliseconds: 250));
    final isValid = await fetchNicknameAvailability(request.nickname);
    final isAvailable = isValid.data.available;
    final teamExists = _teams.any((team) => team.teamId == request.teamId);
    final levelExists = _levels.any((level) => level.code == request.level);

    if (!isAvailable || !teamExists || !levelExists) {
      throw StateError('Invalid profile setup payload.');
    }

    return ApiResponseDto(
      success: true,
      code: 'SUCCESS',
      message: 'PROFILE_UPDATED',
      data: ProfileSetupDto(
        userId: 12,
        nickname: request.nickname,
        favoriteTeamId: request.teamId,
        baseballLevel: request.level,
        signupCompleted: true,
      ),
    );
  }

  @override
  Future<ApiResponseDto<NicknameCheckDto>> fetchNicknameAvailability(String nickname) async {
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
      data: NicknameCheckDto(available: available),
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
