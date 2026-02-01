/// 프로필 설정 요청 DTO
class ProfileSetupRequestDto {
  final String nickname;
  final int teamId;
  final String level;

  const ProfileSetupRequestDto({
    required this.nickname,
    required this.teamId,
    required this.level,
  });

  Map<String, dynamic> toJson() {
    return {
      'nickname': nickname,
      'teamId': teamId,
      'level': level,
    };
  }
}

/// 프로필 설정 응답 DTO
class ProfileSetupDto {
  final int userId;
  final String nickname;
  final int favoriteTeamId;
  final String baseballLevel;
  final bool signupCompleted;

  const ProfileSetupDto({
    required this.userId,
    required this.nickname,
    required this.favoriteTeamId,
    required this.baseballLevel,
    required this.signupCompleted,
  });

  factory ProfileSetupDto.fromJson(Map<String, dynamic> json) {
    return ProfileSetupDto(
      userId: (json['userId'] as num?)?.toInt() ?? 0,
      nickname: json['nickname'] as String? ?? '',
      favoriteTeamId: (json['favoriteTeamId'] as num?)?.toInt() ?? 0,
      baseballLevel: json['baseballLevel'] as String? ?? '',
      signupCompleted: json['signupCompleted'] as bool? ?? false,
    );
  }
}
