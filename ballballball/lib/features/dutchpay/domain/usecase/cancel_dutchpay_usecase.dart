import '../entity/dutchpay_cancel_entity.dart';
import '../repository/dutchpay_repository.dart';

class CancelDutchpayUseCase {
  final DutchpayRepository _repository;

  const CancelDutchpayUseCase(this._repository);

  Future<DutchpayCancelEntity> call({
    required int dutchpayId,
    required String cancelReason,
  }) {
    return _repository.cancelDutchpay(
      dutchpayId: dutchpayId,
      cancelReason: cancelReason,
    );
  }
}
