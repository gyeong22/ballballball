import '../entity/dutchpay_cancel_entity.dart';
import '../repository/dutchpay_repository.dart';

class RetryRefundUseCase {
  final DutchpayRepository _repository;

  const RetryRefundUseCase(this._repository);

  Future<DutchpayRefundSummaryEntity> call({
    required int dutchpayId,
    required String cancelReason,
  }) {
    return _repository.retryRefund(
      dutchpayId: dutchpayId,
      cancelReason: cancelReason,
    );
  }
}
