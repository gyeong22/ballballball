/// 가입요청 상세 엔티티
class ApplicationDetailEntity {
  final int applicationId;
  final DateTime createdAt;
  final String message;
  final int companionId;
  final String companionTitle;
  final int userId;
  final String nickname;
  final String ageGroup;
  final String? gender;
  final String? profileImage;

  ApplicationDetailEntity({
    required this.applicationId,
    required this.createdAt,
    required this.message,
    required this.companionId,
    required this.companionTitle,
    required this.userId,
    required this.nickname,
    required this.ageGroup,
    this.gender,
    this.profileImage,
  });

  /// 성별 표시
  String get genderDisplay {
    if (gender == null) return '미공개';
    switch (gender!.toUpperCase()) {
      case 'MALE':
        return '남성';
      case 'FEMALE':
        return '여성';
      default:
        return gender!;
    }
  }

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
