// lib/features/companion/domain/companion_list/companion_status.dart

/// 동행 모집 상태
enum CompanionStatus {
  /// 모집중
  open,

  /// 모집 인원 마감
  full,

  /// 마감
  closed;

  /// API 문자열로 변환
  String toApiString() {
    return name.toUpperCase();
  }

  /// API 문자열에서 파싱
  static CompanionStatus fromApiString(String value) {
    switch (value.toUpperCase()) {
      case 'OPEN':
        return CompanionStatus.open;
      case 'FULL':
        return CompanionStatus.full;
      case 'CLOSED':
      case 'CLOSE':
        return CompanionStatus.closed;
      default:
        throw ArgumentError('Unknown CompanionStatus: $value');
    }
  }

  /// UI 표시용 이름
  String get displayName {
    switch (this) {
      case CompanionStatus.open:
        return '모집중';
      case CompanionStatus.full:
        return '인원마감';
      case CompanionStatus.closed:
        return '마감';
    }
  }

  /// 상태 색상 (추후 사용)
  String get colorName {
    switch (this) {
      case CompanionStatus.open:
        return 'primary';
      case CompanionStatus.full:
        return 'orange';
      case CompanionStatus.closed:
        return 'gray';
    }
  }
}