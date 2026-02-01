import '../entity/dutchpay_summary_entity.dart';
import '../repository/dutchpay_repository.dart';

class FetchDutchpayListUseCase {
  final DutchpayRepository _repository;

  const FetchDutchpayListUseCase(this._repository);

  Future<List<DutchpaySummaryEntity>> call() {
    return _repository.fetchDutchpayList();
  }
}
