/// 가입요청 상세 엔티티
class ApplicationDetailEntity {
  final int applicationId;
  final DateTime createdAt;
  final String message;
  final int companionId;
  final String companionTitle;
  final int userId;
  final String nickname;
  final int age;
  final String gender;
  final String? profileImage;

  ApplicationDetailEntity({
    required this.applicationId,
    required this.createdAt,
    required this.message,
    required this.companionId,
    required this.companionTitle,
    required this.userId,
    required this.nickname,
    required this.age,
    required this.gender,
    this.profileImage,
  });

  /// 나이대 표시 (예: 20대)
  String get ageGroup {
    final decade = (age ~/ 10) * 10;
    return '${decade}대';
  }

  /// 성별 표시
  String get genderDisplay {
    switch (gender.toUpperCase()) {
      case 'MALE':
        return '남성';
      case 'FEMALE':
        return '여성';
      default:
        return gender;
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
