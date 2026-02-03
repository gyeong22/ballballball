import 'dutchpay_payment_status.dart';
import 'dutchpay_status.dart';

/// 더치페이 상세 조회 Entity
class DutchpayDetailEntity {
  final int dutchpayId;
  final int companionId;
  final int createdBy;
  final String title;
  final int totalAmount;
  final String status;
  final String? expiresAt;
  final String createdAt;
  final DutchpayProgressEntity progress;
  final List<DutchpaySplitEntity> splits;
  final List<DutchpayPaymentEntity> payments;
  final DutchpayMeEntity me;

  const DutchpayDetailEntity({
    required this.dutchpayId,
    required this.companionId,
    required this.createdBy,
    required this.title,
    required this.totalAmount,
    required this.status,
    this.expiresAt,
    required this.createdAt,
    required this.progress,
    required this.splits,
    required this.payments,
    required this.me,
  });

  /// 더치페이 상태 enum
  DutchpayStatus get dutchpayStatus => DutchpayStatus.fromString(status);

  /// 내가 결제 가능한지
  bool get canPay => me.paymentStatus.canPay && dutchpayStatus.isProceeding;

  /// 미정산 인원 목록
  List<DutchpayPaymentEntity> get unsettledPayments =>
      payments.where((p) => p.paymentStatus.isUnsettled).toList();

  /// 정산완료 인원 목록
  List<DutchpayPaymentEntity> get settledPayments =>
      payments.where((p) => p.paymentStatus.isPaid).toList();
}

/// 진행 현황 Entity
class DutchpayProgressEntity {
  final int paidCount;
  final int totalCount;
  final int paidAmount;

  const DutchpayProgressEntity({
    required this.paidCount,
    required this.totalCount,
    required this.paidAmount,
  });

  /// 진행률 텍스트 (예: "2/3명")
  String get progressText => '$paidCount/$totalCount명';
}

/// 유저별 분배 Entity
class DutchpaySplitEntity {
  final int userId;
  final int amount;

  const DutchpaySplitEntity({
    required this.userId,
    required this.amount,
  });
}

/// 유저별 결제 상태 Entity
class DutchpayPaymentEntity {
  final int userId;
  final String status;
  final String? paidAt;

  const DutchpayPaymentEntity({
    required this.userId,
    required this.status,
    this.paidAt,
  });

  /// 결제 상태 enum
  DutchpayPaymentStatus get paymentStatus =>
      DutchpayPaymentStatus.fromString(status);
}

/// 로그인 유저 결제 정보 Entity
class DutchpayMeEntity {
  final int userId;
  final int amount;
  final String status;

  const DutchpayMeEntity({
    required this.userId,
    required this.amount,
    required this.status,
  });

  /// 결제 상태 enum
  DutchpayPaymentStatus get paymentStatus =>
      DutchpayPaymentStatus.fromString(status);
}
