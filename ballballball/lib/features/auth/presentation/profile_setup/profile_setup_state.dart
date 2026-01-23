class ProfileSetupState {
  final bool isLoading;
  final String nickname;
  final String? favoriteTeam;
  final String? fandomLevel;
  final bool isNicknameChecked;
  final String? errorMessage;

  const ProfileSetupState({
    this.isLoading = false,
    this.nickname = '',
    this.favoriteTeam,
    this.fandomLevel,
    this.isNicknameChecked = false,
    this.errorMessage,
  });

  ProfileSetupState copyWith({
    bool? isLoading,
    String? nickname,
    String? favoriteTeam,
    String? fandomLevel,
    bool? isNicknameChecked,
    String? errorMessage,
  }) {
    return ProfileSetupState(
      isLoading: isLoading ?? this.isLoading,
      nickname: nickname ?? this.nickname,
      favoriteTeam: favoriteTeam ?? this.favoriteTeam,
      fandomLevel: fandomLevel ?? this.fandomLevel,
      isNicknameChecked: isNicknameChecked ?? this.isNicknameChecked,
      errorMessage: errorMessage,
    );
  }
}
