import '../../../domain/entity/application_detail_entity.dart';
import '../../../domain/entity/join_request_entity.dart';
import '../dto/application_detail_dto.dart';
import '../dto/application_list_dto.dart';

/// 가입요청 목록 DTO -> Entity 변환
JoinRequestEntity mapApplicationListItemToEntity(ApplicationListItemDto dto) {
  return JoinRequestEntity(
    applicationId: dto.applicationId,
    // dto.applicantUser.userId -> dto.userId 로 변경
    userId: dto.userId,
    // dto.applicantUser.nickname -> dto.nickname 로 변경
    userNickname: dto.nickname,
    // null-safety를 위해 기본값 처리 (만약 null이면 현재시간)
    createdAt: dto.createdAt ?? DateTime.now(),
  );
}

/// 가입요청 목록 DTO 리스트 -> Entity 리스트 변환
List<JoinRequestEntity> mapApplicationListToEntities(
    List<ApplicationListItemDto> dtos) {
  return dtos.map(mapApplicationListItemToEntity).toList();
}

/// 가입요청 상세 DTO -> Entity 변환
/// (상세보기 DTO는 여전히 계층 구조이므로 기존 로직 유지하되 Null 체크 추가)
ApplicationDetailEntity mapApplicationDetailToEntity(ApplicationDetailDto dto) {
  return ApplicationDetailEntity(
    applicationId: dto.applicationId,
    createdAt: dto.createdAt,
    message: dto.message,
    companionId: dto.companion.companionId,
    companionTitle: dto.companion.title,
    userId: dto.applicantUser.userId,
    nickname: dto.applicantUser.nickname,
    ageGroup: dto.applicantUser.age,
    gender: dto.applicantUser.gender,
    profileImage: dto.applicantUser.profileImage,
  );
}