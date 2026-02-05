import 'notification_type.dart';

/// 알림 엔티티 (비즈니스 로직 포함)
class NotificationEntity {
  /// 알림 ID
  final int id;

  /// 발신자 ID (없을 수 있음)
  final int? senderId;

  /// 알림 타입
  final NotificationType type;

  /// 참조 ID (동행 ID, 게시글 ID 등)
  final int? referenceId;

  /// 알림 메시지
  final String message;

  /// 읽음 여부
  final bool isRead;

  /// 생성 시간
  final DateTime createdAt;

  NotificationEntity({
    required this.id,
    this.senderId,
    required this.type,
    this.referenceId,
    required this.message,
    required this.isRead,
    required this.createdAt,
  });

  // ============= 계산된 필드 (Computed Properties) =============

  /// 읽지 않음 여부
  bool get isUnread => !isRead;

  /// 타입 표시명
  String get typeDisplayName => type.displayName;

  /// 상대 시간 표시 (예: "방금 전", "1시간 전")
  String get relativeTime {
    final now = DateTime.now();
    final difference = now.difference(createdAt);

    if (difference.inMinutes < 1) {
      return '방금 전';
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes}분 전';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}시간 전';
    } else if (difference.inDays < 7) {
      return '${difference.inDays}일 전';
    } else if (difference.inDays < 30) {
      return '${(difference.inDays / 7).floor()}주 전';
    } else {
      return '${createdAt.month}월 ${createdAt.day}일';
    }
  }

  // ============= copyWith (불변 객체 업데이트용) =============

  NotificationEntity copyWith({
    int? id,
    int? senderId,
    NotificationType? type,
    int? referenceId,
    String? message,
    bool? isRead,
    DateTime? createdAt,
  }) {
    return NotificationEntity(
      id: id ?? this.id,
      senderId: senderId ?? this.senderId,
      type: type ?? this.type,
      referenceId: referenceId ?? this.referenceId,
      message: message ?? this.message,
      isRead: isRead ?? this.isRead,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  // ============= Equality =============

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is NotificationEntity &&
        other.id == id &&
        other.type == type &&
        other.isRead == isRead;
  }

  @override
  int get hashCode => Object.hash(id, type, isRead);

  @override
  String toString() {
    return 'NotificationEntity(id: $id, type: $type, isRead: $isRead, message: $message)';
  }
}
