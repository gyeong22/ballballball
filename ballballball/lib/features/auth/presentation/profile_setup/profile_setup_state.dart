import '../../domain/profile_setup/baseball_level_entity.dart';
import '../../domain/profile_setup/team_entity.dart';

class ProfileSetupState {
  final bool isLoading;
  final String nickname;
  final TeamEntity? favoriteTeam;
  final BaseballLevelEntity? baseballLevel;
  final bool isNicknameChecked;
  final String? errorMessage;

  const ProfileSetupState({
    this.isLoading = false,
    this.nickname = '',
    this.favoriteTeam,
    this.baseballLevel,
    this.isNicknameChecked = false,
    this.errorMessage,
  });

  ProfileSetupState copyWith({
    bool? isLoading,
    String? nickname,
    TeamEntity? favoriteTeam,
    BaseballLevelEntity? baseballLevel,
    bool? isNicknameChecked,
    String? errorMessage,
  }) {
    return ProfileSetupState(
      isLoading: isLoading ?? this.isLoading,
      nickname: nickname ?? this.nickname,
      favoriteTeam: favoriteTeam ?? this.favoriteTeam,
      baseballLevel: baseballLevel ?? this.baseballLevel,
      isNicknameChecked: isNicknameChecked ?? this.isNicknameChecked,
      errorMessage: errorMessage,
    );
  }
}
