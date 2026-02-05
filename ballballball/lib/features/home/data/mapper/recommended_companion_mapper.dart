import '../../../companion/domain/companion_list/companion_status.dart';
import '../../domain/entity/recommended_companion_entity.dart';
import '../dto/recommended_companion_dto.dart';

/// RecommendedCompanionItemDto ↔ RecommendedCompanionEntity 변환
class RecommendedCompanionMapper {
  /// DTO → Entity 변환
  static RecommendedCompanionEntity toEntity(RecommendedCompanionItemDto dto) {
    return RecommendedCompanionEntity(
      id: dto.companionId,
      title: dto.title,
      content: dto.content,
      tagNames: dto.tags.map((tag) => tag.tagName).toList(),
      currentParticipants: dto.currentParticipants,
      maxParticipants: dto.maxParticipants,
      profileImg: dto.user.profileImg ?? '',
      userId: dto.user.userId.toString(),
      username: dto.user.nickname ?? '익명',
      ageGroup: dto.user.ageRange ?? '미공개',
      gender: dto.user.gender ?? '미공개',
      status: CompanionStatus.fromApiString(dto.status),
      matchingRate: dto.matchingRate,
    );
  }

  /// DTO List → Entity List 변환
  static List<RecommendedCompanionEntity> toEntityList(
    List<RecommendedCompanionItemDto> dtos,
  ) {
    return dtos.map((dto) => toEntity(dto)).toList();
  }
}
