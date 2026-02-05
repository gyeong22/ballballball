
import '../../domain/companion_list/companion_list_entity.dart';
import '../../domain/companion_list/companion_status.dart';
import 'companion_list_dto.dart';

/// CompanionDto ↔ CompanionEntity 변환
class CompanionMapper {
  /// DTO → Entity 변환
  static CompanionEntity toEntity(CompanionDto dto) {
    return CompanionEntity(
      id: dto.companionId,
      title: dto.title,
      content: dto.content,
      tagNames: dto.tags.map((tag) => tag.tagName).toList(),
      currentParticipants: dto.currentParticipants,
      maxParticipants: dto.maxParticipants,
      profileImg: dto.user.profileImg ?? '',
      userId: dto.user.userId.toString(),
      nickname: dto.user.nickname ?? '익명',
      ageRange: dto.user.ageRange ?? '미공개',
      gender: dto.user.gender ?? '미공개',
      status: CompanionStatus.fromApiString(dto.status),
    );
  }

  /// DTO List → Entity List 변환
  static List<CompanionEntity> toEntityList(List<CompanionDto> dtos) {
    return dtos.map((dto) => toEntity(dto)).toList();
  }
}