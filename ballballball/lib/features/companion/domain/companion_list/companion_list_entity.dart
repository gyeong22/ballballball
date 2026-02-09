// lib/features/companion/domain/companion_list/companion_entity.dart

import 'companion_status.dart';

/// 동행 엔티티 (비즈니스 로직 포함)
class CompanionEntity {
  /// 동행 ID
  final int id;

  /// 제목
  final String title;

  /// 내용
  final String content;

  /// 태그 목록
  final List<String> tagNames;

  /// 현재 참여 인원
  final int currentParticipants;

  /// 최대 참여 인원
  final int maxParticipants;

  /// 프로필 이미지 URL
  final String profileImg;

  /// 작성자 ID
  final String userId;

  /// 작성자 이름
  final String nickname;

  /// 연령대
  final String ageRange;

  /// 성별
  final String gender;

  /// 모집 상태
  final CompanionStatus status;

  /// 생성일시
  final DateTime? createdAt;

  CompanionEntity({
    required this.id,
    required this.title,
    required this.content,
    required this.tagNames,
    required this.currentParticipants,
    required this.maxParticipants,
    required this.profileImg,
    required this.userId,
    required this.nickname,
    required this.ageRange,
    required this.gender,
    required this.status,
    this.createdAt,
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

  /// 상태 표시명
  String get statusDisplayName => status.displayName;

  /// 내용 미리보기 (최대 50자)
  String get contentPreview {
    if (content.length <= 50) {
      return content;
    }
    return '${content.substring(0, 50)}...';
  }

  /// 참여 인원 표시 (현재/최대)
  String get participantsDisplay => '$currentParticipants/$maxParticipants명';

  // ============= copyWith (불변 객체 업데이트용) =============

  CompanionEntity copyWith({
    int? id,
    String? title,
    String? content,
    List<String>? tagNames,
    int? currentParticipants,
    int? maxParticipants,
    String? profileImg,
    String? userId,
    String? nickname,
    String? ageRange,
    String? gender,
    CompanionStatus? status,
    DateTime? createdAt,
  }) {
    return CompanionEntity(
      id: id ?? this.id,
      title: title ?? this.title,
      content: content ?? this.content,
      tagNames: tagNames ?? this.tagNames,
      currentParticipants: currentParticipants ?? this.currentParticipants,
      maxParticipants: maxParticipants ?? this.maxParticipants,
      profileImg: profileImg ?? this.profileImg,
      userId: userId ?? this.userId,
      nickname: nickname ?? this.nickname,
      ageRange: ageRange ?? this.ageRange,
      gender: gender ?? this.gender,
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
        other.title == title &&
        other.content == content &&
        other.currentParticipants == currentParticipants &&
        other.maxParticipants == maxParticipants &&
        other.userId == userId &&
        other.status == status;
  }

  @override
  int get hashCode {
    return Object.hash(
      id,
      title,
      content,
      currentParticipants,
      maxParticipants,
      userId,
      status,
    );
  }

  @override
  String toString() {
    return 'CompanionEntity(id: $id, userId: $userId, '
        'title: $title, status: $status)';
  }
}