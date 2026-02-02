/// 개인 결제 상태
enum DutchpayPaymentStatus {
  ready('READY'),
  done('DONE'),
  failed('FAILED'),
  canceled('CANCELED'),
  refunded('REFUNDED'),
  refundRequested('REFUND_REQUESTED');

  final String value;
  const DutchpayPaymentStatus(this.value);

  static DutchpayPaymentStatus fromString(String value) {
    return DutchpayPaymentStatus.values.firstWhere(
      (e) => e.value == value,
      orElse: () => DutchpayPaymentStatus.ready,
    );
  }

  String get displayName => switch (this) {
        DutchpayPaymentStatus.ready => '미정산',
        DutchpayPaymentStatus.done => '정산완료',
        DutchpayPaymentStatus.failed => '결제실패',
        DutchpayPaymentStatus.canceled => '취소됨',
        DutchpayPaymentStatus.refunded => '환불완료',
        DutchpayPaymentStatus.refundRequested => '환불요청중',
      };

  bool get canPay => this == DutchpayPaymentStatus.ready;
  bool get isPaid => this == DutchpayPaymentStatus.done;
  bool get isUnsettled =>
      this == DutchpayPaymentStatus.ready ||
      this == DutchpayPaymentStatus.failed ||
      this == DutchpayPaymentStatus.refunded;
}
