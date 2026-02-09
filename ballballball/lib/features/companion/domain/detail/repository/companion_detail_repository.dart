import '../entity/companion_detail_entity.dart';

abstract interface class CompanionDetailRepository {
  Future<CompanionDetailEntity> getCompanionDetail(int companionId);
  Future<void> joinCompanion(int companionId, String message);
  Future<void> cancelJoin(int companionId);
  Future<void> endCompanion(int companionId);
}