import 'dutchpay_status.dart';

/// 더치페이 취소 결과 Entity
class DutchpayCancelEntity {
  final int dutchpayId;
  final String status;
  final DutchpayRefundSummaryEntity refundSummary;

  const DutchpayCancelEntity({
    required this.dutchpayId,
    required this.status,
    required this.refundSummary,
  });

  /// 취소 상태 enum
  DutchpayStatus get dutchpayStatus => DutchpayStatus.fromString(status);

  /// 환불 실패 건 존재 여부
  bool get hasFailedRefunds => refundSummary.failedCount > 0;
}

/// 환불 요약 Entity
class DutchpayRefundSummaryEntity {
  final int targetCount;
  final int canceledCount;
  final int failedCount;

  const DutchpayRefundSummaryEntity({
    required this.targetCount,
    required this.canceledCount,
    required this.failedCount,
  });

  /// 전체 환불 성공 여부
  bool get isAllRefunded => failedCount == 0;
}
