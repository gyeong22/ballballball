class ProfileSetupDto {
  final String nickname;
  final int favoriteTeamId;
  final String baseballLevel;
  final int? userId;
  final bool? signupCompleted;

  const ProfileSetupDto({
    required this.nickname,
    required this.favoriteTeamId,
    required this.baseballLevel,
    this.userId,
    this.signupCompleted,
  });

  factory ProfileSetupDto.fromJson(Map<String, dynamic> json) {
    return ProfileSetupDto(
      nickname: json['nickname'] as String? ?? '',
      favoriteTeamId: (json['favoriteTeamId'] as num?)?.toInt() ?? 0,
      baseballLevel: json['baseballLevel'] as String? ?? '',
      userId: (json['userId'] as num?)?.toInt(),
      signupCompleted: json['signupCompleted'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{
      'nickname': nickname,
      'favoriteTeamId': favoriteTeamId,
      'baseballLevel': baseballLevel,
    };
    if (userId != null) {
      json['userId'] = userId;
    }
    if (signupCompleted != null) {
      json['signupCompleted'] = signupCompleted;
    }
    return json;
  }
}
