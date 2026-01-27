import '../../../domain/entity/application_detail_entity.dart';
import '../../../domain/entity/join_request_entity.dart';
import '../dto/application_detail_dto.dart';
import '../dto/application_list_dto.dart';

/// 가입요청 목록 DTO -> Entity 변환
JoinRequestEntity mapApplicationListItemToEntity(ApplicationListItemDto dto) {
  return JoinRequestEntity(
    applicationId: dto.applicationId,
    userId: dto.applicantUser.userId,
    userNickname: dto.applicantUser.nickname,
    createdAt: dto.createdAt,
  );
}

/// 가입요청 목록 DTO 리스트 -> Entity 리스트 변환
List<JoinRequestEntity> mapApplicationListToEntities(
    List<ApplicationListItemDto> dtos) {
  return dtos.map(mapApplicationListItemToEntity).toList();
}

/// 가입요청 상세 DTO -> Entity 변환
ApplicationDetailEntity mapApplicationDetailToEntity(ApplicationDetailDto dto) {
  return ApplicationDetailEntity(
    applicationId: dto.applicationId,
    createdAt: dto.createdAt,
    message: dto.message,
    companionId: dto.companion.companionId,
    companionTitle: dto.companion.title,
    userId: dto.applicantUser.userId,
    nickname: dto.applicantUser.nickname,
    age: dto.applicantUser.age,
    gender: dto.applicantUser.gender,
    profileImage: dto.applicantUser.profileImage,
  );
}
