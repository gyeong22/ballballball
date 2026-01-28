import '../../companion_list/tag_entity.dart';

class CompanionDetailEntity {
  final int companionId;
  final String title;
  final String content;
  final List<TagEntity> tags;
  final int currentParticipants;
  final int maxParticipants;
  final bool isParticipate;
  final String profileImg;
  final String userId;
  final String username;
  final String ageGroup;
  final String gender;
  final String status;
  final DateTime createdAt;

  CompanionDetailEntity({
    required this.companionId,
    required this.title,
    required this.content,
    required this.tags,
    required this.currentParticipants,
    required this.maxParticipants,
    required this.isParticipate,
    required this.profileImg,
    required this.userId,
    required this.username,
    required this.ageGroup,
    required this.gender,
    required this.status,
    required this.createdAt,
  });

  // 비즈니스 로직
  bool get isOpen => status == 'OPEN';
  bool get isFull => status == 'FULL';
  bool get isClosed => status == 'CLOSED';

  bool isHost(String currentUserId) => userId == currentUserId;

  /// 참여 인원 표시 (현재/최대)
  String get participantsDisplay => '$currentParticipants/$maxParticipants명';

  /// 작성 시간 표시 (상대 시간: 3시간 전, 1일 전 등)
  String get timeAgoDisplay {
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
    } else if (diff.inDays < 30) {
      return '${(diff.inDays / 7).floor()}주 전';
    } else if (diff.inDays < 365) {
      return '${(diff.inDays / 30).floor()}개월 전';
    } else {
      return '${(diff.inDays / 365).floor()}년 전';
    }
  }

  /// 작성 날짜 표시 (yyyy.MM.dd)
  String get dateDisplay {
    return '${createdAt.year}.${createdAt.month.toString().padLeft(2, '0')}.${createdAt.day.toString().padLeft(2, '0')}';
  }

  /// 작성 날짜+시간 표시 (yyyy.MM.dd HH:mm)
  String get dateTimeDisplay {
    return '$dateDisplay ${createdAt.hour.toString().padLeft(2, '0')}:${createdAt.minute.toString().padLeft(2, '0')}';
  }
}