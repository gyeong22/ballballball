// lib/features/companion/domain/companion_list/companion_entity.dart

import 'companion_category.dart';
import 'companion_status.dart';

/// 동행 엔티티 (비즈니스 로직 포함)
class CompanionEntity {
  /// 동행 ID
  final int id;

  /// 작성자 ID
  final String hostUserId;

  /// 카테고리 (같이가요/같이사요/같이봐요)
  final CompanionCategory category;

  /// 제목
  final String title;

  /// 내용
  final String content;

  /// 최대 참여 인원
  final int maxParticipants;

  /// 모집 상태
  final CompanionStatus status;

  /// 생성 일시
  final DateTime createdAt;

  CompanionEntity({
    required this.id,
    required this.hostUserId,
    required this.category,
    required this.title,
    required this.content,
    required this.maxParticipants,
    required this.status,
    required this.createdAt,
  });

  // ============= 계산된 필드 (Computed Properties) =============

  /// 모집중 여부
  bool get isOpen => status == CompanionStatus.open;

  /// 인원 마감 여부
  bool get isFull => status == CompanionStatus.full;

  /// 마감 여부 (관리자 마감)
  bool get isClosed => status == CompanionStatus.closed;

  /// 참여 가능 여부 (모집중일 때만)
  bool get canJoin => status == CompanionStatus.open;

  /// 참여 불가 여부 (인원마감 또는 마감)
  bool get cannotJoin => status == CompanionStatus.full || status == CompanionStatus.closed;

  /// 카테고리 표시명
  String get categoryDisplayName => category.displayName;

  /// 상태 표시명
  String get statusDisplayName => status.displayName;

  /// 생성 시간 포맷 (예: "2시간 전", "1일 전")
  String get timeAgo {
    final now = DateTime.now();
    final difference = now.difference(createdAt);

    if (difference.inMinutes < 1) {
      return '방금 전';
    } else if (difference.inHours < 1) {
      return '${difference.inMinutes}분 전';
    } else if (difference.inDays < 1) {
      return '${difference.inHours}시간 전';
    } else if (difference.inDays < 30) {
      return '${difference.inDays}일 전';
    } else {
      return '${createdAt.month}월 ${createdAt.day}일';
    }
  }

  /// 내용 미리보기 (최대 50자)
  String get contentPreview {
    if (content.length <= 50) {
      return content;
    }
    return '${content.substring(0, 50)}...';
  }

  // ============= copyWith (불변 객체 업데이트용) =============

  CompanionEntity copyWith({
    int? id,
    String? hostUserId,
    CompanionCategory? category,
    String? title,
    String? content,
    int? maxParticipants,
    CompanionStatus? status,
    DateTime? createdAt,
  }) {
    return CompanionEntity(
      id: id ?? this.id,
      hostUserId: hostUserId ?? this.hostUserId,
      category: category ?? this.category,
      title: title ?? this.title,
      content: content ?? this.content,
      maxParticipants: maxParticipants ?? this.maxParticipants,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  // ============= Equality (테스트용) =============

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is CompanionEntity &&
        other.id == id &&
        other.hostUserId == hostUserId &&
        other.category == category &&
        other.title == title &&
        other.content == content &&
        other.maxParticipants == maxParticipants &&
        other.status == status &&
        other.createdAt == createdAt;
  }

  @override
  int get hashCode {
    return Object.hash(
      id,
      hostUserId,
      category,
      title,
      content,
      maxParticipants,
      status,
      createdAt,
    );
  }

  @override
  String toString() {
    return 'CompanionEntity(id: $id, hostUserId: $hostUserId, '
        'category: $category, title: $title, status: $status)';
  }
}