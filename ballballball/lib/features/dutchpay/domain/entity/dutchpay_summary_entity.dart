import 'dutchpay_payment_status.dart';
import 'dutchpay_status.dart';

/// 더치페이 목록 항목 Entity
class DutchpaySummaryEntity {
  final int dutchpayId;
  final String title;
  final int totalAmount;
  final String status;
  final String? expiresAt;
  final String createdAt;
  final int myAmount;
  final String myPaymentStatus;
  final int paidCount;
  final int totalCount;

  const DutchpaySummaryEntity({
    required this.dutchpayId,
    required this.title,
    required this.totalAmount,
    required this.status,
    this.expiresAt,
    required this.createdAt,
    required this.myAmount,
    required this.myPaymentStatus,
    required this.paidCount,
    required this.totalCount,
  });

  /// 더치페이 상태 enum
  DutchpayStatus get dutchpayStatus => DutchpayStatus.fromString(status);

  /// 내 결제 상태 enum
  DutchpayPaymentStatus get myStatus =>
      DutchpayPaymentStatus.fromString(myPaymentStatus);

  /// 진행률 텍스트 (예: "2/3명")
  String get progressText => '$paidCount/$totalCount명';

  /// 내가 결제 가능한지
  bool get canPay => myStatus.canPay && dutchpayStatus.isProceeding;
}
