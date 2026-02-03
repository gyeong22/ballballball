import 'dutchpay_status.dart';

/// 더치페이 생성 결과 Entity
class DutchpayCreateEntity {
  final int dutchpayId;
  final String status;
  final int totalAmount;
  final String? expiresAt;
  final String createdAt;

  const DutchpayCreateEntity({
    required this.dutchpayId,
    required this.status,
    required this.totalAmount,
    this.expiresAt,
    required this.createdAt,
  });

  /// 더치페이 상태 enum
  DutchpayStatus get dutchpayStatus => DutchpayStatus.fromString(status);
}
