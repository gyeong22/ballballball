/// 사용자 프로필 엔티티
class UserEntity {
  final String? profileImageUrl;
  final String? nickname;
  final String? email;
  final String? comment;
  final double? companionTemperature;
  final String? favoriteTeam;
  final int? gameCount;
  final int? companionCount;
  final bool? canEdit;

  const UserEntity({
    this.profileImageUrl,
    this.nickname,
    this.email,
    this.comment,
    this.companionTemperature,
    this.favoriteTeam,
    this.gameCount,
    this.companionCount,
    this.canEdit,
  });

  /// 기본 프로필 이미지 URL
  String get displayProfileImageUrl =>
      profileImageUrl ?? 'https://via.placeholder.com/100x100?text=Profile';

  /// 기본 닉네임
  String get displayNickname => nickname ?? '닉네임 없음';

  /// 기본 동행 온도
  double get displayTemperature => companionTemperature ?? 36.5;

  /// 기본 응원팀
  String get displayFavoriteTeam => favoriteTeam ?? '팀 없음';
}
