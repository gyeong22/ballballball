import '../domain/entity/dutchpay_cancel_entity.dart';
import '../domain/entity/dutchpay_create_entity.dart';
import '../domain/entity/dutchpay_detail_entity.dart';
import '../domain/entity/dutchpay_notification_entity.dart';
import '../domain/entity/dutchpay_payment_entity.dart';
import '../domain/entity/dutchpay_summary_entity.dart';
import 'dto/response/cancel/dutchpay_cancel_response_dto.dart';
import 'dto/response/confirm/dutchpay_confirm_response_dto.dart';
import 'dto/response/create/dutchpay_create_response_dto.dart';
import 'dto/response/detail/dutchpay_detail_response_dto.dart';
import 'dto/response/notification/dutchpay_notification_response_dto.dart';
import 'dto/response/prepare/dutchpay_prepare_response_dto.dart';
import 'dto/response/summary/dutchpay_summary_response_dto.dart';

/// 더치페이 DTO → Entity 변환 매퍼
class DutchpayMapper {
  const DutchpayMapper._();

  /// 생성 응답 → Entity
  static DutchpayCreateEntity toCreateEntity(DutchpayCreateResponseDto dto) {
    return DutchpayCreateEntity(
      dutchpayId: dto.dutchpayId,
      status: dto.status,
      totalAmount: dto.totalAmount,
      expiresAt: dto.expiresAt,
      createdAt: dto.createdAt,
    );
  }

  /// 목록 조회 응답 → Entity 리스트
  static List<DutchpaySummaryEntity> toSummaryEntityList(
    List<DutchpaySummaryResponseDto> dtoList,
  ) {
    return dtoList.map(toSummaryEntity).toList();
  }

  /// 목록 개별 항목 → Entity
  static DutchpaySummaryEntity toSummaryEntity(
    DutchpaySummaryResponseDto dto,
  ) {
    return DutchpaySummaryEntity(
      dutchpayId: dto.dutchpayId,
      title: dto.title,
      totalAmount: dto.totalAmount,
      status: dto.status,
      expiresAt: dto.expiresAt,
      createdAt: dto.createdAt,
      myAmount: dto.myAmount,
      myPaymentStatus: dto.myPaymentStatus,
      paidCount: dto.paidCount,
      totalCount: dto.totalCount,
    );
  }

  /// 상세 조회 응답 → Entity
  static DutchpayDetailEntity toDetailEntity(DutchpayDetailResponseDto dto) {
    return DutchpayDetailEntity(
      dutchpayId: dto.dutchpayId,
      companionId: dto.companionId,
      createdBy: dto.createdBy,
      title: dto.title,
      totalAmount: dto.totalAmount,
      status: dto.status,
      expiresAt: dto.expiresAt,
      createdAt: dto.createdAt,
      progress: DutchpayProgressEntity(
        paidCount: dto.progress.paidCount,
        totalCount: dto.progress.totalCount,
        paidAmount: dto.progress.paidAmount,
      ),
      splits: dto.splits
          .map((s) => DutchpaySplitEntity(
                userId: s.userId,
                amount: s.amount,
              ))
          .toList(),
      payments: dto.payments
          .map((p) => DutchpayPaymentEntity(
                userId: p.userId,
                status: p.status,
                paidAt: p.paidAt,
              ))
          .toList(),
      me: DutchpayMeEntity(
        userId: dto.me.userId,
        amount: dto.me.amount,
        status: dto.me.status,
      ),
    );
  }

  /// 결제 준비 응답 → Entity
  static DutchpayPrepareEntity toPrepareEntity(
    DutchpayPrepareResponseDto dto,
  ) {
    return DutchpayPrepareEntity(
      orderId: dto.orderId,
      amount: dto.amount,
    );
  }

  /// 결제 승인 응답 → Entity
  static DutchpayConfirmEntity toConfirmEntity(
    DutchpayConfirmResponseDto dto,
  ) {
    return DutchpayConfirmEntity(
      paymentStatus: dto.paymentStatus,
      dutchpayStatus: dto.dutchpayStatus,
      approvedAt: dto.approvedAt,
    );
  }

  /// 취소 응답 → Entity
  static DutchpayCancelEntity toCancelEntity(DutchpayCancelResponseDto dto) {
    return DutchpayCancelEntity(
      dutchpayId: dto.dutchpayId,
      status: dto.status,
      refundSummary: DutchpayRefundSummaryEntity(
        targetCount: dto.refundSummary.targetCount,
        canceledCount: dto.refundSummary.canceledCount,
        failedCount: dto.refundSummary.failedCount,
      ),
    );
  }

  /// 환불 재시도 응답 → Entity
  static DutchpayRefundSummaryEntity toRefundSummaryEntity(
    DutchpayRefundSummaryDto dto,
  ) {
    return DutchpayRefundSummaryEntity(
      targetCount: dto.targetCount,
      canceledCount: dto.canceledCount,
      failedCount: dto.failedCount,
    );
  }

  /// 알림 전송 응답 → Entity
  static DutchpayNotificationEntity toNotificationEntity(
    DutchpayNotificationResponseDto dto,
  ) {
    return DutchpayNotificationEntity(
      chatMessageId: dto.chatMessageId,
      companionId: dto.companionId,
      content: dto.content,
      sentAt: dto.sentAt,
    );
  }
}
