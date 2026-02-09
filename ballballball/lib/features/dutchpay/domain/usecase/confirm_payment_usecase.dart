import '../entity/dutchpay_payment_entity.dart';
import '../repository/dutchpay_repository.dart';

class ConfirmPaymentUseCase {
  final DutchpayRepository _repository;

  const ConfirmPaymentUseCase(this._repository);

  Future<DutchpayConfirmEntity> call({
    required int dutchpayId,
    required String paymentKey,
    required String orderId,
    required int amount,
  }) {
    return _repository.confirmPayment(
      dutchpayId: dutchpayId,
      paymentKey: paymentKey,
      orderId: orderId,
      amount: amount,
    );
  }
}
