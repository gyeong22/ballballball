import '../entity/dutchpay_create_entity.dart';
import '../entity/dutchpay_detail_entity.dart';
import '../repository/dutchpay_repository.dart';

class CreateDutchpayUseCase {
  final DutchpayRepository _repository;

  const CreateDutchpayUseCase(this._repository);

  Future<DutchpayCreateEntity> call({
    required int companionId,
    required String title,
    required String? expiresAt,
    required List<DutchpaySplitEntity> payments,
  }) {
    return _repository.createDutchpay(
      companionId: companionId,
      title: title,
      expiresAt: expiresAt,
      payments: payments,
    );
  }
}
