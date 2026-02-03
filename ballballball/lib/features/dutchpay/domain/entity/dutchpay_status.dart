/// 더치페이 상태
enum DutchpayStatus {
  /// 진행 중
  proceeding('PROCEEDING'),

  /// 전원 결제 완료
  paid('PAID'),

  /// 취소됨
  canceled('CANCELED'),

  /// 만료됨
  expired('EXPIRED');

  final String value;
  const DutchpayStatus(this.value);

  /// 서버 응답 문자열 → enum 변환
  static DutchpayStatus fromString(String value) {
    return DutchpayStatus.values.firstWhere(
      (e) => e.value == value,
      orElse: () => DutchpayStatus.proceeding,
    );
  }

  /// 표시명
  String get displayName => switch (this) {
        DutchpayStatus.proceeding => '진행중',
        DutchpayStatus.paid => '정산완료',
        DutchpayStatus.canceled => '취소됨',
        DutchpayStatus.expired => '만료됨',
      };

  /// 진행 중 여부
  bool get isProceeding => this == DutchpayStatus.proceeding;

  /// 완료 여부 (정산완료 or 취소 or 만료)
  bool get isFinished => this != DutchpayStatus.proceeding;
}
