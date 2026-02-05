/// 프로필 수정 결과 엔티티
class ProfileEditEntity {
  final String? profileImageUrl;
  final String? nickname;
  final String? comment;

  const ProfileEditEntity({
    this.profileImageUrl,
    this.nickname,
    this.comment,
  });
}
