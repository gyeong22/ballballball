import '../entity/dutchpay_detail_entity.dart';
import '../repository/dutchpay_repository.dart';

class FetchDutchpayDetailUseCase {
  final DutchpayRepository _repository;

  const FetchDutchpayDetailUseCase(this._repository);

  Future<DutchpayDetailEntity> call({
    required int dutchpayId,
  }) {
    return _repository.fetchDutchpayDetail(dutchpayId: dutchpayId);
  }
}
