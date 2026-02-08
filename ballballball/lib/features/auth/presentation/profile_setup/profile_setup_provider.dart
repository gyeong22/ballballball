import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/auth/auth_provider.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/providers/dio_provider.dart';
import '../../data/profile_setup/data_source/profile_setup_data_source.dart';
import '../../data/profile_setup/data_source/profile_setup_data_source_impl.dart';
import '../../data/profile_setup/profile_setup_repository_impl.dart';
import '../../domain/profile_setup/baseball_level_entity.dart';
import '../../domain/profile_setup/profile_setup_entity.dart';
import '../../domain/profile_setup/profile_setup_repository.dart';
import '../../domain/profile_setup/team_entity.dart';
import '../../domain/profile_setup/usecases/check_nickname_usecase.dart';
import '../../domain/profile_setup/usecases/get_baseball_levels_usecase.dart';
import '../../domain/profile_setup/usecases/get_teams_usecase.dart';
import '../../domain/profile_setup/usecases/save_profile_usecase.dart';
import 'profile_setup_state.dart';

part 'profile_setup_provider.g.dart';

// DataSource Provider
@riverpod
ProfileSetupDataSource profileSetupDataSource(ProfileSetupDataSourceRef ref) {
  return ProfileSetupDataSourceImpl(ref.watch(dioProvider));
}

// Repository Provider
@riverpod
ProfileSetupRepository profileSetupRepository(ProfileSetupRepositoryRef ref) {
  return ProfileSetupRepositoryImpl(ref.watch(profileSetupDataSourceProvider));
}

// UseCase Providers
@riverpod
GetTeamsUseCase getTeamsUseCase(GetTeamsUseCaseRef ref) {
  return GetTeamsUseCase(ref.watch(profileSetupRepositoryProvider));
}

@riverpod
GetBaseballLevelsUseCase getBaseballLevelsUseCase(GetBaseballLevelsUseCaseRef ref) {
  return GetBaseballLevelsUseCase(ref.watch(profileSetupRepositoryProvider));
}

@riverpod
CheckNicknameUseCase checkNicknameUseCase(CheckNicknameUseCaseRef ref) {
  return CheckNicknameUseCase(ref.watch(profileSetupRepositoryProvider));
}

@riverpod
SaveProfileUseCase saveProfileUseCase(SaveProfileUseCaseRef ref) {
  return SaveProfileUseCase(ref.watch(profileSetupRepositoryProvider));
}

// Data Providers
@riverpod
Future<List<TeamEntity>> profileSetupTeams(ProfileSetupTeamsRef ref) async {
  return ref.watch(getTeamsUseCaseProvider)();
}

@riverpod
Future<List<BaseballLevelEntity>> profileSetupLevels(ProfileSetupLevelsRef ref) async {
  return ref.watch(getBaseballLevelsUseCaseProvider)();
}

// Notifier Provider
@riverpod
class ProfileSetupNotifier extends _$ProfileSetupNotifier {
  @override
  ProfileSetupState build() {
    return const ProfileSetupState();
  }

  void setNickname(String value) {
    final trimmed = value.trim();
    String? error;
    if (trimmed.isNotEmpty && (trimmed.length < 2 || trimmed.length > 12)) {
      error = '닉네임은 2-12자로 입력해 주세요.';
    }
    state = state.copyWith(
      nickname: value,
      isNicknameChecked: false,
      errorMessage: error,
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

    if (nickname.length < 2 || nickname.length > 12) {
      state = state.copyWith(
        isNicknameChecked: false,
        errorMessage: '닉네임은 2~12자로 입력해주세요.',
      );
      return;
    }

    state = state.copyWith(isLoading: true, errorMessage: null);
    try {
      final result = await ref.read(checkNicknameUseCaseProvider)(nickname);
      state = state.copyWith(
        isLoading: false,
        isNicknameChecked: result,
        errorMessage: result ? null : '이미 사용중인 닉네임입니다.',
      );
    } on DioException catch (e) {
      final error = e.error;
      final message = (error is BusinessException || error is ValidationException)
          ? '이미 사용중인 닉네임입니다.'
          : '닉네임 확인에 실패했습니다.';
      state = state.copyWith(
        isLoading: false,
        isNicknameChecked: false,
        errorMessage: message,
      );
    } catch (_) {
      state = state.copyWith(
        isLoading: false,
        isNicknameChecked: false,
        errorMessage: '닉네임 확인에 실패했습니다.',
      );
    }
  }

  Future<bool> saveProfile() async {
    final nickname = state.nickname.trim();
    final team = state.favoriteTeam;
    final level = state.baseballLevel;

    if (nickname.isEmpty || team == null || level == null) {
      state = state.copyWith(
        errorMessage: '필수 항목을 모두 선택해주세요.',
      );
      return false;
    }

    if (!state.isNicknameChecked) {
      state = state.copyWith(
        errorMessage: '닉네임 중복 확인을 해주세요.',
      );
      return false;
    }

    state = state.copyWith(isLoading: true, errorMessage: null);
    try {
      await ref.read(saveProfileUseCaseProvider)(
        ProfileSetupEntity(
          nickname: nickname,
          favoriteTeamId: team.teamId,
          baseballLevel: level.code,
        ),
      );
      await ref.read(authNotifierProvider.notifier).markSignupCompleted();
      state = state.copyWith(isLoading: false);
      return true;
    } catch (_) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'Failed to save profile.',
      );
      return false;
    }
  }
}
