import '../../../companion/domain/companion_list/companion_status.dart';

/// 추천 동행 엔티티 (AI 매칭률 포함)
class RecommendedCompanionEntity {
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
  final String username;

  /// 연령대
  final String ageGroup;

  /// 성별
  final String gender;

  /// 모집 상태
  final CompanionStatus status;

  /// AI 매칭률 (0.0 ~ 1.0, 상세보기에서 사용)
  final double? matchingRate;

  const RecommendedCompanionEntity({
    required this.id,
    required this.title,
    required this.content,
    required this.tagNames,
    required this.currentParticipants,
    required this.maxParticipants,
    required this.profileImg,
    required this.userId,
    required this.username,
    required this.ageGroup,
    required this.gender,
    required this.status,
    this.matchingRate,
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
  String get participantsDisplay => '$currentParticipants/$maxParticipants';

  /// 매칭률 퍼센트 표시 (예: 85%)
  String? get matchingRateDisplay {
    if (matchingRate == null) return null;
    return '${(matchingRate! * 100).toInt()}%';
  }

  // ============= copyWith =============

  RecommendedCompanionEntity copyWith({
    int? id,
    String? title,
    String? content,
    List<String>? tagNames,
    int? currentParticipants,
    int? maxParticipants,
    String? profileImg,
    String? userId,
    String? username,
    String? ageGroup,
    String? gender,
    CompanionStatus? status,
    double? matchingRate,
  }) {
    return RecommendedCompanionEntity(
      id: id ?? this.id,
      title: title ?? this.title,
      content: content ?? this.content,
      tagNames: tagNames ?? this.tagNames,
      currentParticipants: currentParticipants ?? this.currentParticipants,
      maxParticipants: maxParticipants ?? this.maxParticipants,
      profileImg: profileImg ?? this.profileImg,
      userId: userId ?? this.userId,
      username: username ?? this.username,
      ageGroup: ageGroup ?? this.ageGroup,
      gender: gender ?? this.gender,
      status: status ?? this.status,
      matchingRate: matchingRate ?? this.matchingRate,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is RecommendedCompanionEntity &&
        other.id == id &&
        other.title == title &&
        other.matchingRate == matchingRate;
  }

  @override
  int get hashCode => Object.hash(id, title, matchingRate);

  @override
  String toString() {
    return 'RecommendedCompanionEntity(id: $id, title: $title, matchingRate: $matchingRateDisplay)';
  }
}
