import '../entity/dutchpay_cancel_entity.dart';
import '../entity/dutchpay_create_entity.dart';
import '../entity/dutchpay_detail_entity.dart';
import '../entity/dutchpay_notification_entity.dart';
import '../entity/dutchpay_payment_entity.dart';
import '../entity/dutchpay_summary_entity.dart';

/// 더치페이 Repository 인터페이스
abstract interface class DutchpayRepository {
  /// 더치페이 생성
  Future<DutchpayCreateEntity> createDutchpay({
    required int companionId,
    required String title,
    required String? expiresAt,
    required List<DutchpaySplitEntity> payments,
  });

  /// 더치페이 모두 조회
  Future<List<DutchpaySummaryEntity>> fetchDutchpayList();

  /// 더치페이 상세 조회
  Future<DutchpayDetailEntity> fetchDutchpayDetail({
    required int dutchpayId,
  });

  /// 결제 준비 (orderId 발급)
  Future<DutchpayPrepareEntity> preparePayment({
    required int dutchpayId,
  });

  /// 결제 승인
  Future<DutchpayConfirmEntity> confirmPayment({
    required int dutchpayId,
    required String paymentKey,
    required String orderId,
    required int amount,
  });

  /// 더치페이 취소
  Future<DutchpayCancelEntity> cancelDutchpay({
    required int dutchpayId,
    required String cancelReason,
  });

  /// 환불 실패 재시도
  Future<DutchpayRefundSummaryEntity> retryRefund({
    required int dutchpayId,
    required String cancelReason,
  });

  /// 결제 알림 전송
  Future<DutchpayNotificationEntity> sendNotification({
    required int dutchpayId,
    String? message,
  });
}
