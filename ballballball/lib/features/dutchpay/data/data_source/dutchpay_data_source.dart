import '../dto/request/cancel/dutchpay_cancel_request_dto.dart';
import '../dto/request/confirm/dutchpay_confirm_request_dto.dart';
import '../dto/request/create/dutchpay_create_request_dto.dart';
import '../dto/request/notification/dutchpay_notification_request_dto.dart';
import '../dto/response/cancel/dutchpay_cancel_response_dto.dart';
import '../dto/response/confirm/dutchpay_confirm_response_dto.dart';
import '../dto/response/create/dutchpay_create_response_dto.dart';
import '../dto/response/detail/dutchpay_detail_response_dto.dart';
import '../dto/response/notification/dutchpay_notification_response_dto.dart';
import '../dto/response/prepare/dutchpay_prepare_response_dto.dart';
import '../dto/response/summary/dutchpay_summary_response_dto.dart';

/// 더치페이 DataSource 인터페이스
abstract interface class DutchpayDataSource {
  /// 더치페이 생성
  /// POST /api/v1/companions/{companionId}/dutchpays
  Future<DutchpayCreateResponseDto> createDutchpay({
    required int companionId,
    required DutchpayCreateRequestDto request,
  });

  /// 더치페이 모두 조회
  /// GET /api/v1/dutchpays
  Future<List<DutchpaySummaryResponseDto>> fetchDutchpayList();

  /// 더치페이 상세 조회
  /// GET /api/v1/dutchpays/{dutchpayId}
  Future<DutchpayDetailResponseDto> fetchDutchpayDetail({
    required int dutchpayId,
  });

  /// 결제 준비 (orderId 발급)
  /// POST /api/v1/dutchpays/{dutchpayId}/payments/prepare
  Future<DutchpayPrepareResponseDto> preparePayment({
    required int dutchpayId,
  });

  /// 결제 승인
  /// POST /api/v1/dutchpays/{dutchpayId}/payments/confirm
  Future<DutchpayConfirmResponseDto> confirmPayment({
    required int dutchpayId,
    required DutchpayConfirmRequestDto request,
  });

  /// 더치페이 취소
  /// POST /api/v1/dutchpays/{dutchpayId}/cancel
  Future<DutchpayCancelResponseDto> cancelDutchpay({
    required int dutchpayId,
    required DutchpayCancelRequestDto request,
  });

  /// 환불 실패 재시도
  /// POST /api/v1/dutchpays/{dutchpayId}/refunds/retry
  Future<DutchpayRefundSummaryDto> retryRefund({
    required int dutchpayId,
    required DutchpayCancelRequestDto request,
  });

  /// 결제 알림 전송
  /// POST /api/v1/dutchpays/{dutchpayId}/notification
  Future<DutchpayNotificationResponseDto> sendNotification({
    required int dutchpayId,
    required DutchpayNotificationRequestDto request,
  });
}
