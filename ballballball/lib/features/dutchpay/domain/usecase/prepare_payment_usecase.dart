import '../entity/dutchpay_payment_entity.dart';
import '../repository/dutchpay_repository.dart';

class PreparePaymentUseCase {
  final DutchpayRepository _repository;

  const PreparePaymentUseCase(this._repository);

  Future<DutchpayPrepareEntity> call({
    required int dutchpayId,
  }) {
    return _repository.preparePayment(dutchpayId: dutchpayId);
  }
}
