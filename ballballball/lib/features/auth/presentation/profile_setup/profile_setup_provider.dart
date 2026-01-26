import 'package:riverpod/riverpod.dart';

import '../../data/profile_setup/data_source/mock_profile_setup_data_source.dart';
import '../../data/profile_setup/data_source/profile_setup_data_source.dart';
import '../../data/profile_setup/profile_setup_repository_impl.dart';
import '../../domain/profile_setup/baseball_level_entity.dart';
import '../../domain/profile_setup/profile_setup_entity.dart';
import '../../domain/profile_setup/profile_setup_repository.dart';
import '../../domain/profile_setup/team_entity.dart';
import '../../domain/profile_setup/usecases/profile_setup_usecase.dart';
import 'profile_setup_state.dart';

final profileSetupDataSourceProvider = Provider<ProfileSetupDataSource>((ref) {
  return MockProfileSetupDataSource();
});

final profileSetupRepositoryProvider = Provider<ProfileSetupRepository>((ref) {
  return ProfileSetupRepositoryImpl(ref.watch(profileSetupDataSourceProvider));
});

final profileSetupUseCaseProvider = Provider<ProfileSetupUseCase>((ref) {
  return ProfileSetupUseCase(ref.watch(profileSetupRepositoryProvider));
});

final profileSetupTeamsProvider = FutureProvider<List<TeamEntity>>((ref) async {
  return ref.watch(profileSetupUseCaseProvider).fetchTeams();
});

final profileSetupLevelsProvider =
    FutureProvider<List<BaseballLevelEntity>>((ref) async {
  return ref.watch(profileSetupUseCaseProvider).fetchBaseballLevels();
});

final profileSetupNotifierProvider =
    NotifierProvider<ProfileSetupNotifier, ProfileSetupState>(
  ProfileSetupNotifier.new,
);

class ProfileSetupNotifier extends Notifier<ProfileSetupState> {
  @override
  ProfileSetupState build() {
    return const ProfileSetupState();
  }

  void setNickname(String value) {
    state = state.copyWith(
      nickname: value,
      isNicknameChecked: false,
      errorMessage: null,
    );
  }

  void setFavoriteTeam(TeamEntity? value) {
    state = state.copyWith(favoriteTeam: value, errorMessage: null);
  }

  void setBaseballLevel(BaseballLevelEntity? value) {
    state = state.copyWith(baseballLevel: value, errorMessage: null);
  }

  Future<void> checkNickname() async {
    final nickname = state.nickname.trim();
    if (nickname.isEmpty) {
      state = state.copyWith(
        isNicknameChecked: false,
        errorMessage: '닉네임을 입력해주세요.',
      );
      return;
    }

    state = state.copyWith(isLoading: true, errorMessage: null);
    final result =
        await ref.read(profileSetupUseCaseProvider).checkNickname(nickname);
    state = state.copyWith(
      isLoading: false,
      isNicknameChecked: result,
      errorMessage: result ? null : '\uC774\uBBF8 \uC0AC\uC6A9\uC911\uC778 \uB2C9\uB124\uC784\uC785\uB2C8\uB2E4.',
    );
  }

  Future<void> saveProfile() async {
    final nickname = state.nickname.trim();
    final team = state.favoriteTeam;
    final level = state.baseballLevel;

    if (nickname.isEmpty || team == null || level == null) {
      state = state.copyWith(
        errorMessage: '모든 항목을 입력해주세요.',
      );
      return;
    }

    if (!state.isNicknameChecked) {
      state = state.copyWith(
        errorMessage: '닉네임 중복 확인을 해주세요.',
      );
      return;
    }

    state = state.copyWith(isLoading: true, errorMessage: null);
    await ref.read(profileSetupUseCaseProvider).saveProfile(
      ProfileSetupEntity(
        nickname: nickname,
        favoriteTeamId: team.id,
        baseballLevel: level.code,
      ),
    );
    state = state.copyWith(isLoading: false);
  }
}
