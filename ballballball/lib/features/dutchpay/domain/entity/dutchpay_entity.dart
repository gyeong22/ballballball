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
}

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
}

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

  const DutchpayPaymentEntity({
    required this.userId,
    required this.status,
  });
}

/// 로그인 유저 결제 정보 Entity
class DutchpayMeEntity {
  final int amount;
  final String status;

  const DutchpayMeEntity({
    required this.amount,
    required this.status,
  });
}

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
}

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
}
