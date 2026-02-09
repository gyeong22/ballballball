import '../dto/companion_detail_dto.dart';

abstract interface class CompanionDetailDataSource {
  Future<CompanionDetailDto> fetchCompanionDetail(int companionId);
  Future<void> postJoinRequest(int companionId, String message);
  Future<void> deleteCancelJoin(int companionId);
  Future<void> endCompanion(int companionId);
}