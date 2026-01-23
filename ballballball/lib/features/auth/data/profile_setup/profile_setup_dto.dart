class ProfileSetupDto {
  final String nickname;
  final String favoriteTeam;
  final String fandomLevel;

  const ProfileSetupDto({
    required this.nickname,
    required this.favoriteTeam,
    required this.fandomLevel,
  });

  factory ProfileSetupDto.fromJson(Map<String, dynamic> json) {
    return ProfileSetupDto(
      nickname: json['nickname'] as String? ?? '',
      favoriteTeam: json['favoriteTeam'] as String? ?? '',
      fandomLevel: json['fandomLevel'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'nickname': nickname,
      'favoriteTeam': favoriteTeam,
      'fandomLevel': fandomLevel,
    };
  }
}
