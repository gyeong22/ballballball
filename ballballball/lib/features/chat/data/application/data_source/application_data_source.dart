import '../dto/application_detail_dto.dart';
import '../dto/application_list_dto.dart';

/// 가입요청 Data Source 인터페이스
abstract interface class ApplicationDataSource {
  /// 가입요청 목록 조회
  Future<ApplicationListResponseDto> getApplicationList(int companionId);

  /// 가입요청 상세 조회
  Future<ApplicationDetailResponseDto> getApplicationDetail(int applicationId);

  /// 가입요청 승인
  Future<void> approveApplication(int applicationId);

  /// 가입요청 거절
  Future<void> rejectApplication(int applicationId);
}
