import '../domain/entity/dutchpay_cancel_entity.dart';
import '../domain/entity/dutchpay_create_entity.dart';
import '../domain/entity/dutchpay_detail_entity.dart';
import '../domain/entity/dutchpay_notification_entity.dart';
import '../domain/entity/dutchpay_payment_entity.dart';
import '../domain/entity/dutchpay_summary_entity.dart';
import '../domain/repository/dutchpay_repository.dart';
import 'data_source/dutchpay_data_source.dart';
import 'dto/request/cancel/dutchpay_cancel_request_dto.dart';
import 'dto/request/confirm/dutchpay_confirm_request_dto.dart';
import 'dto/request/create/dutchpay_create_request_dto.dart';
import 'dto/request/notification/dutchpay_notification_request_dto.dart';
import 'dutchpay_mapper.dart';

/// 더치페이 Repository 구현체
class DutchpayRepositoryImpl implements DutchpayRepository {
  final DutchpayDataSource _dataSource;

  const DutchpayRepositoryImpl(this._dataSource);

  @override
  Future<DutchpayCreateEntity> createDutchpay({
    required int companionId,
    required String title,
    required String? expiresAt,
    required List<DutchpaySplitEntity> payments,
  }) async {
    final request = DutchpayCreateRequestDto(
      title: title,
      expiresAt: expiresAt,
      payments: payments
          .map((p) => DutchpayPaymentRequestDto(
                userId: p.userId,
                amount: p.amount,
              ))
          .toList(),
    );
    final response = await _dataSource.createDutchpay(
      companionId: companionId,
      request: request,
    );
    return DutchpayMapper.toCreateEntity(response);
  }

  @override
  Future<List<DutchpaySummaryEntity>> fetchDutchpayList() async {
    final response = await _dataSource.fetchDutchpayList();
    return DutchpayMapper.toSummaryEntityList(response);
  }

  @override
  Future<DutchpayDetailEntity> fetchDutchpayDetail({
    required int dutchpayId,
  }) async {
    final response = await _dataSource.fetchDutchpayDetail(
      dutchpayId: dutchpayId,
    );
    return DutchpayMapper.toDetailEntity(response);
  }

  @override
  Future<DutchpayPrepareEntity> preparePayment({
    required int dutchpayId,
  }) async {
    final response = await _dataSource.preparePayment(
      dutchpayId: dutchpayId,
    );
    return DutchpayMapper.toPrepareEntity(response);
  }

  @override
  Future<DutchpayConfirmEntity> confirmPayment({
    required int dutchpayId,
    required String paymentKey,
    required String orderId,
    required int amount,
  }) async {
    final request = DutchpayConfirmRequestDto(
      paymentKey: paymentKey,
      orderId: orderId,
      amount: amount,
    );
    final response = await _dataSource.confirmPayment(
      dutchpayId: dutchpayId,
      request: request,
    );
    return DutchpayMapper.toConfirmEntity(response);
  }

  @override
  Future<DutchpayCancelEntity> cancelDutchpay({
    required int dutchpayId,
    required String cancelReason,
  }) async {
    final request = DutchpayCancelRequestDto(cancelReason: cancelReason);
    final response = await _dataSource.cancelDutchpay(
      dutchpayId: dutchpayId,
      request: request,
    );
    return DutchpayMapper.toCancelEntity(response);
  }

  @override
  Future<DutchpayRefundSummaryEntity> retryRefund({
    required int dutchpayId,
    required String cancelReason,
  }) async {
    final request = DutchpayCancelRequestDto(cancelReason: cancelReason);
    final response = await _dataSource.retryRefund(
      dutchpayId: dutchpayId,
      request: request,
    );
    return DutchpayMapper.toRefundSummaryEntity(response);
  }

  @override
  Future<DutchpayNotificationEntity> sendNotification({
    required int dutchpayId,
    String? message,
  }) async {
    final request = DutchpayNotificationRequestDto(message: message);
    final response = await _dataSource.sendNotification(
      dutchpayId: dutchpayId,
      request: request,
    );
    return DutchpayMapper.toNotificationEntity(response);
  }
}
