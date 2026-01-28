import '../entity/application_detail_entity.dart';
import '../entity/join_request_entity.dart';

/// 가입요청 Repository 인터페이스
abstract interface class ApplicationRepository {
  /// 가입요청 목록 조회
  Future<List<JoinRequestEntity>> getApplicationList(int companionId);

  /// 가입요청 상세 조회
  Future<ApplicationDetailEntity> getApplicationDetail(int applicationId);

  /// 가입요청 승인
  Future<void> approveApplication(int applicationId);

  /// 가입요청 거절
  Future<void> rejectApplication(int applicationId);
}
