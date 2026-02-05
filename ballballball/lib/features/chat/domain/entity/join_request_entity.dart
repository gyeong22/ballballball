/// 가입 요청 목록 아이템 엔티티
class JoinRequestEntity {
  final int applicationId;
  final int userId;
  final String? userNickname;
  final String? profileImageKey;
  final DateTime createdAt;

  JoinRequestEntity({
    required this.applicationId,
    required this.userId,
    this.userNickname,
    this.profileImageKey,
    required this.createdAt,
  });

  /// 요청 시간 표시
  String get timeDisplay {
    final now = DateTime.now();
    final diff = now.difference(createdAt);

    if (diff.inMinutes < 1) {
      return '방금 전';
    } else if (diff.inHours < 1) {
      return '${diff.inMinutes}분 전';
    } else if (diff.inDays < 1) {
      return '${diff.inHours}시간 전';
    } else if (diff.inDays < 7) {
      return '${diff.inDays}일 전';
    } else {
      return '${createdAt.month}월 ${createdAt.day}일';
    }
  }
}
