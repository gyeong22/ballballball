class CommunityUserEntity {
  final int id;
  final String nickname;
  final String? profileImageUrl;

  const CommunityUserEntity({
    required this.id,
    required this.nickname,
    this.profileImageUrl,
  });
}
