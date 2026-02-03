import 'dutchpay_status.dart';

/// 결제 준비 결과 Entity
class DutchpayPrepareEntity {
  final String orderId;
  final int amount;

  const DutchpayPrepareEntity({
    required this.orderId,
    required this.amount,
  });
}

/// 결제 승인 결과 Entity
class DutchpayConfirmEntity {
  final String paymentStatus;
  final String dutchpayStatus;
  final String? approvedAt;

  const DutchpayConfirmEntity({
    required this.paymentStatus,
    required this.dutchpayStatus,
    this.approvedAt,
  });

  /// 결제 성공 여부
  bool get isPaymentDone => paymentStatus == 'DONE';

  /// 더치페이 전체 완료 여부
  bool get isDutchpayCompleted =>
      DutchpayStatus.fromString(dutchpayStatus) == DutchpayStatus.paid;
}
