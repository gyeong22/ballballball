class CommunityUserEntity {
  final int id;
  final String nickname;
  final String? profileImageKey;

  const CommunityUserEntity({
    required this.id,
    required this.nickname,
    this.profileImageKey,
  });
}
