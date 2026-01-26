class ProfileSetupEntity {
  final String nickname;
  final int favoriteTeamId;
  final String baseballLevel;
  final int? userId;
  final bool? signupCompleted;

  const ProfileSetupEntity({
    required this.nickname,
    required this.favoriteTeamId,
    required this.baseballLevel,
    this.userId,
    this.signupCompleted,
  });
}
